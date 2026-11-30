.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static decodeBytes([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 5

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget v0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 6
    .line 7
    if-ltz v0, :cond_20

    .line 8
    .line 9
    array-length v1, p0

    .line 10
    sub-int/2addr v1, p1

    .line 11
    if-gt v0, v1, :cond_1b

    .line 12
    .line 13
    if-nez v0, :cond_13

    .line 14
    .line 15
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 16
    .line 17
    iput-object p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 18
    .line 19
    return p1

    .line 20
    :cond_13
    invoke-static {p0, p1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    iput-object p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 25
    .line 26
    add-int/2addr p1, v0

    .line 27
    return p1

    .line 28
    :cond_1b
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    throw p0

    .line 33
    :cond_20
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    throw p0
.end method

.method public static decodeFixed32([BI)I
    .registers 4

    .line 1
    aget-byte v0, p0, p1

    .line 2
    .line 3
    and-int/lit16 v0, v0, 0xff

    .line 4
    .line 5
    add-int/lit8 v1, p1, 0x1

    .line 6
    .line 7
    aget-byte v1, p0, v1

    .line 8
    .line 9
    and-int/lit16 v1, v1, 0xff

    .line 10
    .line 11
    shl-int/lit8 v1, v1, 0x8

    .line 12
    .line 13
    or-int/2addr v0, v1

    .line 14
    add-int/lit8 v1, p1, 0x2

    .line 15
    .line 16
    aget-byte v1, p0, v1

    .line 17
    .line 18
    and-int/lit16 v1, v1, 0xff

    .line 19
    .line 20
    shl-int/lit8 v1, v1, 0x10

    .line 21
    .line 22
    or-int/2addr v0, v1

    .line 23
    add-int/lit8 p1, p1, 0x3

    .line 24
    .line 25
    aget-byte p0, p0, p1

    .line 26
    .line 27
    and-int/lit16 p0, p0, 0xff

    .line 28
    .line 29
    shl-int/lit8 p0, p0, 0x18

    .line 30
    .line 31
    or-int/2addr p0, v0

    .line 32
    return p0
.end method

.method public static decodeFixed64([BI)J
    .registers 9

    .line 1
    aget-byte v0, p0, p1

    .line 2
    .line 3
    int-to-long v0, v0

    .line 4
    const-wide/16 v2, 0xff

    .line 5
    .line 6
    and-long/2addr v0, v2

    .line 7
    add-int/lit8 v4, p1, 0x1

    .line 8
    .line 9
    aget-byte v4, p0, v4

    .line 10
    .line 11
    int-to-long v4, v4

    .line 12
    and-long/2addr v4, v2

    .line 13
    const/16 v6, 0x8

    .line 14
    .line 15
    shl-long/2addr v4, v6

    .line 16
    or-long/2addr v0, v4

    .line 17
    add-int/lit8 v4, p1, 0x2

    .line 18
    .line 19
    aget-byte v4, p0, v4

    .line 20
    .line 21
    int-to-long v4, v4

    .line 22
    and-long/2addr v4, v2

    .line 23
    const/16 v6, 0x10

    .line 24
    .line 25
    shl-long/2addr v4, v6

    .line 26
    or-long/2addr v0, v4

    .line 27
    add-int/lit8 v4, p1, 0x3

    .line 28
    .line 29
    aget-byte v4, p0, v4

    .line 30
    .line 31
    int-to-long v4, v4

    .line 32
    and-long/2addr v4, v2

    .line 33
    const/16 v6, 0x18

    .line 34
    .line 35
    shl-long/2addr v4, v6

    .line 36
    or-long/2addr v0, v4

    .line 37
    add-int/lit8 v4, p1, 0x4

    .line 38
    .line 39
    aget-byte v4, p0, v4

    .line 40
    .line 41
    int-to-long v4, v4

    .line 42
    and-long/2addr v4, v2

    .line 43
    const/16 v6, 0x20

    .line 44
    .line 45
    shl-long/2addr v4, v6

    .line 46
    or-long/2addr v0, v4

    .line 47
    add-int/lit8 v4, p1, 0x5

    .line 48
    .line 49
    aget-byte v4, p0, v4

    .line 50
    .line 51
    int-to-long v4, v4

    .line 52
    and-long/2addr v4, v2

    .line 53
    const/16 v6, 0x28

    .line 54
    .line 55
    shl-long/2addr v4, v6

    .line 56
    or-long/2addr v0, v4

    .line 57
    add-int/lit8 v4, p1, 0x6

    .line 58
    .line 59
    aget-byte v4, p0, v4

    .line 60
    .line 61
    int-to-long v4, v4

    .line 62
    and-long/2addr v4, v2

    .line 63
    const/16 v6, 0x30

    .line 64
    .line 65
    shl-long/2addr v4, v6

    .line 66
    or-long/2addr v0, v4

    .line 67
    add-int/lit8 p1, p1, 0x7

    .line 68
    .line 69
    aget-byte p0, p0, p1

    .line 70
    .line 71
    int-to-long p0, p0

    .line 72
    and-long/2addr p0, v2

    .line 73
    const/16 v2, 0x38

    .line 74
    .line 75
    shl-long/2addr p0, v2

    .line 76
    or-long/2addr p0, v0

    .line 77
    return-wide p0
.end method

.method public static decodeMessageList(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;I[BIILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 14

    .line 1
    invoke-interface {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    move-object v1, p0

    .line 6
    move-object v2, p2

    .line 7
    move v3, p3

    .line 8
    move v4, p4

    .line 9
    move-object v5, p6

    .line 10
    invoke-static/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    invoke-interface {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-interface {p5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    :goto_15
    if-ge p0, v4, :cond_3a

    .line 23
    .line 24
    move-object v6, v5

    .line 25
    move v5, v4

    .line 26
    invoke-static {v2, p0, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    iget p2, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 31
    .line 32
    if-eq p1, p2, :cond_22

    .line 33
    .line 34
    goto :goto_3a

    .line 35
    :cond_22
    move-object v3, v2

    .line 36
    move-object v2, v1

    .line 37
    invoke-interface {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    move-object p2, v1

    .line 46
    move-object v1, v2

    .line 47
    move-object v2, v3

    .line 48
    move v4, v5

    .line 49
    move-object v5, v6

    .line 50
    invoke-interface {v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    iput-object p2, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 54
    .line 55
    invoke-interface {p5, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    goto :goto_15

    .line 59
    :cond_3a
    :goto_3a
    return p0
.end method

.method public static decodeUnknownField(I[BIILcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 14

    .line 1
    ushr-int/lit8 v0, p0, 0x3

    .line 2
    .line 3
    if-eqz v0, :cond_b1

    .line 4
    .line 5
    and-int/lit8 v0, p0, 0x7

    .line 6
    .line 7
    if-eqz v0, :cond_a1

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    if-eq v0, v1, :cond_92

    .line 11
    .line 12
    const/4 v2, 0x2

    .line 13
    if-eq v0, v2, :cond_69

    .line 14
    .line 15
    const/4 v2, 0x3

    .line 16
    if-eq v0, v2, :cond_27

    .line 17
    .line 18
    const/4 p3, 0x5

    .line 19
    if-ne v0, p3, :cond_22

    .line 20
    .line 21
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-virtual {p4, p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    add-int/lit8 p2, p2, 0x4

    .line 33
    .line 34
    return p2

    .line 35
    :cond_22
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    throw p0

    .line 40
    :cond_27
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 41
    .line 42
    .line 43
    move-result-object v6

    .line 44
    and-int/lit8 v0, p0, -0x8

    .line 45
    .line 46
    or-int/lit8 v0, v0, 0x4

    .line 47
    .line 48
    iget v2, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 49
    .line 50
    add-int/2addr v2, v1

    .line 51
    iput v2, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 52
    .line 53
    const/16 v3, 0x64

    .line 54
    .line 55
    if-ge v2, v3, :cond_61

    .line 56
    .line 57
    const/4 v2, 0x0

    .line 58
    :goto_39
    if-ge p2, p3, :cond_44

    .line 59
    .line 60
    invoke-static {p1, p2, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    iget v2, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 65
    .line 66
    if-ne v2, v0, :cond_47

    .line 67
    .line 68
    move p2, v4

    .line 69
    :cond_44
    move v5, p3

    .line 70
    move-object v7, p5

    .line 71
    goto :goto_4f

    .line 72
    :cond_47
    move-object v3, p1

    .line 73
    move v5, p3

    .line 74
    move-object v7, p5

    .line 75
    invoke-static/range {v2 .. v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 76
    .line 77
    .line 78
    move-result p2

    .line 79
    goto :goto_39

    .line 80
    :goto_4f
    iget p1, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 81
    .line 82
    sub-int/2addr p1, v1

    .line 83
    iput p1, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 84
    .line 85
    if-gt p2, v5, :cond_5c

    .line 86
    .line 87
    if-ne v2, v0, :cond_5c

    .line 88
    .line 89
    invoke-virtual {p4, p0, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    return p2

    .line 93
    :cond_5c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    throw p0

    .line 98
    :cond_61
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 99
    .line 100
    const-string p1, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    .line 101
    .line 102
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw p0

    .line 106
    :cond_69
    move-object v3, p1

    .line 107
    move-object v7, p5

    .line 108
    invoke-static {v3, p2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 109
    .line 110
    .line 111
    move-result p1

    .line 112
    iget p2, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 113
    .line 114
    if-ltz p2, :cond_8d

    .line 115
    .line 116
    array-length p3, v3

    .line 117
    sub-int/2addr p3, p1

    .line 118
    if-gt p2, p3, :cond_88

    .line 119
    .line 120
    if-nez p2, :cond_7f

    .line 121
    .line 122
    sget-object p3, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 123
    .line 124
    invoke-virtual {p4, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    goto :goto_86

    .line 128
    :cond_7f
    invoke-static {v3, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 129
    .line 130
    .line 131
    move-result-object p3

    .line 132
    invoke-virtual {p4, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    :goto_86
    add-int/2addr p1, p2

    .line 136
    return p1

    .line 137
    :cond_88
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    throw p0

    .line 142
    :cond_8d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    throw p0

    .line 147
    :cond_92
    move-object v3, p1

    .line 148
    invoke-static {v3, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    .line 149
    .line 150
    .line 151
    move-result-wide v0

    .line 152
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    invoke-virtual {p4, p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    add-int/lit8 p2, p2, 0x8

    .line 160
    .line 161
    return p2

    .line 162
    :cond_a1
    move-object v3, p1

    .line 163
    move-object v7, p5

    .line 164
    invoke-static {v3, p2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 165
    .line 166
    .line 167
    move-result p1

    .line 168
    iget-wide p2, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    .line 169
    .line 170
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 171
    .line 172
    .line 173
    move-result-object p2

    .line 174
    invoke-virtual {p4, p0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 175
    .line 176
    .line 177
    return p1

    .line 178
    :cond_b1
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    throw p0
.end method

.method public static decodeVarint32(I[BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 6

    .line 1
    and-int/lit8 p0, p0, 0x7f

    .line 2
    .line 3
    add-int/lit8 v0, p2, 0x1

    .line 4
    .line 5
    aget-byte v1, p1, p2

    .line 6
    .line 7
    if-ltz v1, :cond_e

    .line 8
    .line 9
    shl-int/lit8 p1, v1, 0x7

    .line 10
    .line 11
    or-int/2addr p0, p1

    .line 12
    iput p0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 13
    .line 14
    return v0

    .line 15
    :cond_e
    and-int/lit8 v1, v1, 0x7f

    .line 16
    .line 17
    shl-int/lit8 v1, v1, 0x7

    .line 18
    .line 19
    or-int/2addr p0, v1

    .line 20
    add-int/lit8 v1, p2, 0x2

    .line 21
    .line 22
    aget-byte v0, p1, v0

    .line 23
    .line 24
    if-ltz v0, :cond_1f

    .line 25
    .line 26
    shl-int/lit8 p1, v0, 0xe

    .line 27
    .line 28
    or-int/2addr p0, p1

    .line 29
    iput p0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 30
    .line 31
    return v1

    .line 32
    :cond_1f
    and-int/lit8 v0, v0, 0x7f

    .line 33
    .line 34
    shl-int/lit8 v0, v0, 0xe

    .line 35
    .line 36
    or-int/2addr p0, v0

    .line 37
    add-int/lit8 v0, p2, 0x3

    .line 38
    .line 39
    aget-byte v1, p1, v1

    .line 40
    .line 41
    if-ltz v1, :cond_30

    .line 42
    .line 43
    shl-int/lit8 p1, v1, 0x15

    .line 44
    .line 45
    or-int/2addr p0, p1

    .line 46
    iput p0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 47
    .line 48
    return v0

    .line 49
    :cond_30
    and-int/lit8 v1, v1, 0x7f

    .line 50
    .line 51
    shl-int/lit8 v1, v1, 0x15

    .line 52
    .line 53
    or-int/2addr p0, v1

    .line 54
    add-int/lit8 p2, p2, 0x4

    .line 55
    .line 56
    aget-byte v0, p1, v0

    .line 57
    .line 58
    if-ltz v0, :cond_41

    .line 59
    .line 60
    shl-int/lit8 p1, v0, 0x1c

    .line 61
    .line 62
    or-int/2addr p0, p1

    .line 63
    iput p0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 64
    .line 65
    return p2

    .line 66
    :cond_41
    and-int/lit8 v0, v0, 0x7f

    .line 67
    .line 68
    shl-int/lit8 v0, v0, 0x1c

    .line 69
    .line 70
    or-int/2addr p0, v0

    .line 71
    :goto_46
    add-int/lit8 v0, p2, 0x1

    .line 72
    .line 73
    aget-byte p2, p1, p2

    .line 74
    .line 75
    if-gez p2, :cond_4e

    .line 76
    .line 77
    move p2, v0

    .line 78
    goto :goto_46

    .line 79
    :cond_4e
    iput p0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 80
    .line 81
    return v0
.end method

.method public static decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 4

    add-int/lit8 v0, p1, 0x1

    .line 82
    aget-byte p1, p0, p1

    if-ltz p1, :cond_9

    .line 83
    iput p1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    return v0

    .line 84
    :cond_9
    invoke-static {p1, p0, v0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result p0

    return p0
.end method

.method public static decodeVarint32List(I[BIILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 8

    .line 1
    check-cast p4, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 2
    .line 3
    invoke-static {p1, p2, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    iget v0, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 8
    .line 9
    invoke-virtual {p4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 10
    .line 11
    .line 12
    :goto_b
    if-ge p2, p3, :cond_20

    .line 13
    .line 14
    invoke-static {p1, p2, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    iget v1, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 19
    .line 20
    if-eq p0, v1, :cond_16

    .line 21
    .line 22
    goto :goto_20

    .line 23
    :cond_16
    invoke-static {p1, v0, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 24
    .line 25
    .line 26
    move-result p2

    .line 27
    iget v0, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 28
    .line 29
    invoke-virtual {p4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 30
    .line 31
    .line 32
    goto :goto_b

    .line 33
    :cond_20
    :goto_20
    return p2
.end method

.method public static decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 12

    .line 1
    add-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    aget-byte v1, p0, p1

    .line 4
    .line 5
    int-to-long v1, v1

    .line 6
    const-wide/16 v3, 0x0

    .line 7
    .line 8
    cmp-long v3, v1, v3

    .line 9
    .line 10
    if-ltz v3, :cond_e

    .line 11
    .line 12
    iput-wide v1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    .line 13
    .line 14
    return v0

    .line 15
    :cond_e
    const-wide/16 v3, 0x7f

    .line 16
    .line 17
    and-long/2addr v1, v3

    .line 18
    add-int/lit8 p1, p1, 0x2

    .line 19
    .line 20
    aget-byte v0, p0, v0

    .line 21
    .line 22
    and-int/lit8 v3, v0, 0x7f

    .line 23
    .line 24
    int-to-long v3, v3

    .line 25
    const/4 v5, 0x7

    .line 26
    shl-long/2addr v3, v5

    .line 27
    or-long/2addr v1, v3

    .line 28
    move v3, v5

    .line 29
    :goto_1c
    if-gez v0, :cond_2c

    .line 30
    .line 31
    add-int/lit8 v0, p1, 0x1

    .line 32
    .line 33
    aget-byte p1, p0, p1

    .line 34
    .line 35
    add-int/2addr v3, v5

    .line 36
    and-int/lit8 v4, p1, 0x7f

    .line 37
    .line 38
    int-to-long v6, v4

    .line 39
    shl-long/2addr v6, v3

    .line 40
    or-long/2addr v1, v6

    .line 41
    move v8, v0

    .line 42
    move v0, p1

    .line 43
    move p1, v8

    .line 44
    goto :goto_1c

    .line 45
    :cond_2c
    iput-wide v1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    .line 46
    .line 47
    return p1
.end method

.method public static mergeGroupField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 10

    .line 1
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;

    .line 2
    .line 3
    iget v0, p6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 4
    .line 5
    add-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    iput v0, p6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 8
    .line 9
    const/16 v1, 0x64

    .line 10
    .line 11
    if-ge v0, v1, :cond_1c

    .line 12
    .line 13
    move-object v2, p1

    .line 14
    move-object p1, p0

    .line 15
    move-object p0, v2

    .line 16
    invoke-virtual/range {p0 .. p6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    iget p2, p6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 21
    .line 22
    add-int/lit8 p2, p2, -0x1

    .line 23
    .line 24
    iput p2, p6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 25
    .line 26
    iput-object p1, p6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 27
    .line 28
    return p0

    .line 29
    :cond_1c
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 30
    .line 31
    const-string p1, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    .line 32
    .line 33
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p0
.end method

.method public static mergeMessageField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 12

    .line 1
    add-int/lit8 v0, p3, 0x1

    .line 2
    .line 3
    aget-byte p3, p2, p3

    .line 4
    .line 5
    if-gez p3, :cond_c

    .line 6
    .line 7
    invoke-static {p3, p2, v0, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget p3, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 12
    .line 13
    :cond_c
    move v3, v0

    .line 14
    if-ltz p3, :cond_36

    .line 15
    .line 16
    sub-int/2addr p4, v3

    .line 17
    if-gt p3, p4, :cond_36

    .line 18
    .line 19
    iget p4, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 20
    .line 21
    add-int/lit8 p4, p4, 0x1

    .line 22
    .line 23
    iput p4, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 24
    .line 25
    const/16 v0, 0x64

    .line 26
    .line 27
    if-ge p4, v0, :cond_2e

    .line 28
    .line 29
    add-int v4, v3, p3

    .line 30
    .line 31
    move-object v1, p0

    .line 32
    move-object v0, p1

    .line 33
    move-object v2, p2

    .line 34
    move-object v5, p5

    .line 35
    invoke-interface/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)V

    .line 36
    .line 37
    .line 38
    iget p0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 39
    .line 40
    add-int/lit8 p0, p0, -0x1

    .line 41
    .line 42
    iput p0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->recursionDepth:I

    .line 43
    .line 44
    iput-object v1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 45
    .line 46
    return v4

    .line 47
    :cond_2e
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 48
    .line 49
    const-string p1, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    .line 50
    .line 51
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p0

    .line 55
    :cond_36
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    throw p0
.end method

.method public static skipField(I[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 7

    .line 1
    ushr-int/lit8 v0, p0, 0x3

    .line 2
    .line 3
    if-eqz v0, :cond_4b

    .line 4
    .line 5
    and-int/lit8 v0, p0, 0x7

    .line 6
    .line 7
    if-eqz v0, :cond_46

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    if-eq v0, v1, :cond_43

    .line 11
    .line 12
    const/4 v1, 0x2

    .line 13
    if-eq v0, v1, :cond_3b

    .line 14
    .line 15
    const/4 v1, 0x3

    .line 16
    if-eq v0, v1, :cond_1c

    .line 17
    .line 18
    const/4 p0, 0x5

    .line 19
    if-ne v0, p0, :cond_17

    .line 20
    .line 21
    add-int/lit8 p2, p2, 0x4

    .line 22
    .line 23
    return p2

    .line 24
    :cond_17
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    throw p0

    .line 29
    :cond_1c
    and-int/lit8 p0, p0, -0x8

    .line 30
    .line 31
    or-int/lit8 p0, p0, 0x4

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    :goto_21
    if-ge p2, p3, :cond_31

    .line 35
    .line 36
    invoke-static {p1, p2, p4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    iget v0, p4, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 41
    .line 42
    if-ne v0, p0, :cond_2c

    .line 43
    .line 44
    goto :goto_31

    .line 45
    :cond_2c
    invoke-static {v0, p1, p2, p3, p4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->skipField(I[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 46
    .line 47
    .line 48
    move-result p2

    .line 49
    goto :goto_21

    .line 50
    :cond_31
    :goto_31
    if-gt p2, p3, :cond_36

    .line 51
    .line 52
    if-ne v0, p0, :cond_36

    .line 53
    .line 54
    return p2

    .line 55
    :cond_36
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    throw p0

    .line 60
    :cond_3b
    invoke-static {p1, p2, p4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    iget p1, p4, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 65
    .line 66
    add-int/2addr p0, p1

    .line 67
    return p0

    .line 68
    :cond_43
    add-int/lit8 p2, p2, 0x8

    .line 69
    .line 70
    return p2

    .line 71
    :cond_46
    invoke-static {p1, p2, p4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    return p0

    .line 76
    :cond_4b
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    throw p0
.end method
