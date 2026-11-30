.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public abstract getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;
.end method

.method public final mergeOneFieldFrom(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z
    .registers 13

    .line 1
    iget v0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 2
    .line 3
    ushr-int/lit8 v1, v0, 0x3

    .line 4
    .line 5
    and-int/lit8 v0, v0, 0x7

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x1

    .line 9
    const/4 v4, 0x3

    .line 10
    if-eqz v0, :cond_9c

    .line 11
    .line 12
    if-eq v0, v3, :cond_86

    .line 13
    .line 14
    const/4 v5, 0x2

    .line 15
    if-eq v0, v5, :cond_79

    .line 16
    .line 17
    const-string v5, "Protocol message end-group tag did not match expected tag."

    .line 18
    .line 19
    if-eq v0, v4, :cond_3e

    .line 20
    .line 21
    const/4 p0, 0x4

    .line 22
    if-eq v0, p0, :cond_35

    .line 23
    .line 24
    const/4 p0, 0x5

    .line 25
    if-ne v0, p0, :cond_30

    .line 26
    .line 27
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 28
    .line 29
    .line 30
    iget-object p1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 31
    .line 32
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 37
    .line 38
    shl-int/lit8 p2, v1, 0x3

    .line 39
    .line 40
    or-int/2addr p0, p2

    .line 41
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    invoke-virtual {p3, p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    return v3

    .line 49
    :cond_30
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    throw p0

    .line 54
    :cond_35
    if-eqz p1, :cond_38

    .line 55
    .line 56
    return v2

    .line 57
    :cond_38
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 58
    .line 59
    invoke-direct {p0, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw p0

    .line 63
    :cond_3e
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    shl-int/2addr v1, v4

    .line 68
    or-int/lit8 v6, v1, 0x4

    .line 69
    .line 70
    add-int/2addr p1, v3

    .line 71
    const/16 v7, 0x64

    .line 72
    .line 73
    if-ge p1, v7, :cond_71

    .line 74
    .line 75
    :cond_4a
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->getFieldNumber()I

    .line 76
    .line 77
    .line 78
    move-result v7

    .line 79
    const v8, 0x7fffffff

    .line 80
    .line 81
    .line 82
    if-eq v7, v8, :cond_59

    .line 83
    .line 84
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v7

    .line 88
    if-nez v7, :cond_4a

    .line 89
    .line 90
    :cond_59
    iget p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 91
    .line 92
    if-ne v6, p0, :cond_6b

    .line 93
    .line 94
    iget-boolean p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 95
    .line 96
    if-eqz p0, :cond_63

    .line 97
    .line 98
    iput-boolean v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 99
    .line 100
    :cond_63
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 101
    .line 102
    or-int/lit8 p0, v1, 0x3

    .line 103
    .line 104
    invoke-virtual {p3, p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    return v3

    .line 108
    :cond_6b
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 109
    .line 110
    invoke-direct {p0, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    throw p0

    .line 114
    :cond_71
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 115
    .line 116
    const-string p1, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    .line 117
    .line 118
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    throw p0

    .line 122
    :cond_79
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 127
    .line 128
    shl-int/lit8 p1, v1, 0x3

    .line 129
    .line 130
    or-int/2addr p1, v5

    .line 131
    invoke-virtual {p3, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    return v3

    .line 135
    :cond_86
    invoke-virtual {p2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 136
    .line 137
    .line 138
    iget-object p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 139
    .line 140
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    .line 141
    .line 142
    .line 143
    move-result-wide p0

    .line 144
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 145
    .line 146
    shl-int/lit8 p2, v1, 0x3

    .line 147
    .line 148
    or-int/2addr p2, v3

    .line 149
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    invoke-virtual {p3, p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 154
    .line 155
    .line 156
    return v3

    .line 157
    :cond_9c
    invoke-virtual {p2, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 158
    .line 159
    .line 160
    iget-object p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 161
    .line 162
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    .line 163
    .line 164
    .line 165
    move-result-wide p0

    .line 166
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 167
    .line 168
    shl-int/lit8 p2, v1, 0x3

    .line 169
    .line 170
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    invoke-virtual {p3, p2, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 175
    .line 176
    .line 177
    return v3
.end method
