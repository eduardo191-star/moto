.class public final Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

.field public isImmutable:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;

    .line 2
    .line 3
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->newFieldMap()Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->makeImmutable()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->makeImmutable()V

    .line 16
    .line 17
    .line 18
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public static writeElement(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V
    .registers 6

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->GROUP:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 2
    .line 3
    if-ne p1, v0, :cond_14

    .line 4
    .line 5
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 6
    .line 7
    const/4 p1, 0x3

    .line 8
    invoke-virtual {p0, p2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 9
    .line 10
    .line 11
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 12
    .line 13
    invoke-virtual {p3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->writeTo(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;)V

    .line 14
    .line 15
    .line 16
    const/4 p1, 0x4

    .line 17
    invoke-virtual {p0, p2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_14
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->getWireType()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    invoke-virtual {p0, p2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    packed-switch p1, :pswitch_data_110

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :pswitch_23
    check-cast p3, Ljava/lang/Long;

    .line 37
    .line 38
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 39
    .line 40
    .line 41
    move-result-wide p1

    .line 42
    const/4 p3, 0x1

    .line 43
    shl-long v0, p1, p3

    .line 44
    .line 45
    const/16 p3, 0x3f

    .line 46
    .line 47
    shr-long/2addr p1, p3

    .line 48
    xor-long/2addr p1, v0

    .line 49
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :pswitch_34
    check-cast p3, Ljava/lang/Integer;

    .line 54
    .line 55
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    shl-int/lit8 p2, p1, 0x1

    .line 60
    .line 61
    shr-int/lit8 p1, p1, 0x1f

    .line 62
    .line 63
    xor-int/2addr p1, p2

    .line 64
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :pswitch_43
    check-cast p3, Ljava/lang/Long;

    .line 69
    .line 70
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 71
    .line 72
    .line 73
    move-result-wide p1

    .line 74
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :pswitch_4d
    check-cast p3, Ljava/lang/Integer;

    .line 79
    .line 80
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 81
    .line 82
    .line 83
    move-result p1

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :pswitch_57
    instance-of p1, p3, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;

    .line 89
    .line 90
    if-eqz p1, :cond_65

    .line 91
    .line 92
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;

    .line 93
    .line 94
    invoke-interface {p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;->getNumber()I

    .line 95
    .line 96
    .line 97
    move-result p1

    .line 98
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :cond_65
    check-cast p3, Ljava/lang/Integer;

    .line 103
    .line 104
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 105
    .line 106
    .line 107
    move-result p1

    .line 108
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :pswitch_6f
    check-cast p3, Ljava/lang/Integer;

    .line 113
    .line 114
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 115
    .line 116
    .line 117
    move-result p1

    .line 118
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :pswitch_79
    instance-of p1, p3, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 123
    .line 124
    if-eqz p1, :cond_83

    .line 125
    .line 126
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 127
    .line 128
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V

    .line 129
    .line 130
    .line 131
    return-void

    .line 132
    :cond_83
    check-cast p3, [B

    .line 133
    .line 134
    array-length p1, p3

    .line 135
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 136
    .line 137
    .line 138
    const/4 p2, 0x0

    .line 139
    invoke-virtual {p0, p3, p2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write([BII)V

    .line 140
    .line 141
    .line 142
    return-void

    .line 143
    :pswitch_8e
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 144
    .line 145
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 146
    .line 147
    const/4 p1, 0x0

    .line 148
    invoke-virtual {p3, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 149
    .line 150
    .line 151
    move-result p1

    .line 152
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 153
    .line 154
    .line 155
    invoke-virtual {p3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->writeTo(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;)V

    .line 156
    .line 157
    .line 158
    return-void

    .line 159
    :pswitch_9e
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 160
    .line 161
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 162
    .line 163
    invoke-virtual {p3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->writeTo(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;)V

    .line 164
    .line 165
    .line 166
    return-void

    .line 167
    :pswitch_a6
    instance-of p1, p3, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 168
    .line 169
    if-eqz p1, :cond_b0

    .line 170
    .line 171
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 172
    .line 173
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V

    .line 174
    .line 175
    .line 176
    return-void

    .line 177
    :cond_b0
    check-cast p3, Ljava/lang/String;

    .line 178
    .line 179
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    return-void

    .line 183
    :pswitch_b6
    check-cast p3, Ljava/lang/Boolean;

    .line 184
    .line 185
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 186
    .line 187
    .line 188
    move-result p1

    .line 189
    int-to-byte p1, p1

    .line 190
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 191
    .line 192
    .line 193
    return-void

    .line 194
    :pswitch_c1
    check-cast p3, Ljava/lang/Integer;

    .line 195
    .line 196
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 197
    .line 198
    .line 199
    move-result p1

    .line 200
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 201
    .line 202
    .line 203
    return-void

    .line 204
    :pswitch_cb
    check-cast p3, Ljava/lang/Long;

    .line 205
    .line 206
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 207
    .line 208
    .line 209
    move-result-wide p1

    .line 210
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 211
    .line 212
    .line 213
    return-void

    .line 214
    :pswitch_d5
    check-cast p3, Ljava/lang/Integer;

    .line 215
    .line 216
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 217
    .line 218
    .line 219
    move-result p1

    .line 220
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32NoTag(I)V

    .line 221
    .line 222
    .line 223
    return-void

    .line 224
    :pswitch_df
    check-cast p3, Ljava/lang/Long;

    .line 225
    .line 226
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 227
    .line 228
    .line 229
    move-result-wide p1

    .line 230
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 231
    .line 232
    .line 233
    return-void

    .line 234
    :pswitch_e9
    check-cast p3, Ljava/lang/Long;

    .line 235
    .line 236
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 237
    .line 238
    .line 239
    move-result-wide p1

    .line 240
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64NoTag(J)V

    .line 241
    .line 242
    .line 243
    return-void

    .line 244
    :pswitch_f3
    check-cast p3, Ljava/lang/Float;

    .line 245
    .line 246
    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    .line 247
    .line 248
    .line 249
    move-result p1

    .line 250
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 251
    .line 252
    .line 253
    move-result p1

    .line 254
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32NoTag(I)V

    .line 255
    .line 256
    .line 257
    return-void

    .line 258
    :pswitch_101
    check-cast p3, Ljava/lang/Double;

    .line 259
    .line 260
    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    .line 261
    .line 262
    .line 263
    move-result-wide p1

    .line 264
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 265
    .line 266
    .line 267
    move-result-wide p1

    .line 268
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64NoTag(J)V

    .line 269
    .line 270
    .line 271
    return-void

    .line 272
    nop

    .line 273
    :pswitch_data_110
    .packed-switch 0x0
        :pswitch_101
        :pswitch_f3
        :pswitch_e9
        :pswitch_df
        :pswitch_d5
        :pswitch_cb
        :pswitch_c1
        :pswitch_b6
        :pswitch_a6
        :pswitch_9e
        :pswitch_8e
        :pswitch_79
        :pswitch_6f
        :pswitch_57
        :pswitch_4d
        :pswitch_43
        :pswitch_34
        :pswitch_23
    .end packed-switch
.end method


# virtual methods
.method public final clone()Ljava/lang/Object;
    .registers 3

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->newFieldMap()Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 11
    .line 12
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 13
    .line 14
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 15
    .line 16
    if-gtz v1, :cond_37

    .line 17
    .line 18
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getOverflowEntries()Ljava/lang/Iterable;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-nez v1, :cond_20

    .line 31
    .line 32
    return-object v0

    .line 33
    :cond_20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    check-cast p0, Ljava/util/Map$Entry;

    .line 38
    .line 39
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    if-nez v0, :cond_31

    .line 44
    .line 45
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    const/4 p0, 0x0

    .line 49
    throw p0

    .line 50
    :cond_31
    new-instance p0, Ljava/lang/ClassCastException;

    .line 51
    .line 52
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 53
    .line 54
    .line 55
    throw p0

    .line 56
    :cond_37
    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getArrayEntryAt(I)Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 62
    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    new-instance p0, Ljava/lang/ClassCastException;

    .line 67
    .line 68
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 69
    .line 70
    .line 71
    throw p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    if-ne p0, p1, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x1

    .line 4
    return p0

    .line 5
    :cond_4
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;

    .line 6
    .line 7
    if-nez v0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_a
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 14
    .line 15
    iget-object p1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final makeImmutable()V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->fields:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 2
    .line 3
    iget-boolean v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->isImmutable:Z

    .line 4
    .line 5
    if-eqz v1, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    iget v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    move v3, v2

    .line 12
    :goto_b
    if-ge v3, v1, :cond_1f

    .line 13
    .line 14
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getArrayEntryAt(I)Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    iget-object v4, v4, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 19
    .line 20
    instance-of v5, v4, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 21
    .line 22
    if-eqz v5, :cond_1c

    .line 23
    .line 24
    check-cast v4, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 25
    .line 26
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 27
    .line 28
    .line 29
    :cond_1c
    add-int/lit8 v3, v3, 0x1

    .line 30
    .line 31
    goto :goto_b

    .line 32
    :cond_1f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getOverflowEntries()Ljava/lang/Iterable;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    :cond_27
    :goto_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    if-eqz v3, :cond_41

    .line 45
    .line 46
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    check-cast v3, Ljava/util/Map$Entry;

    .line 51
    .line 52
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    instance-of v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 57
    .line 58
    if-eqz v4, :cond_27

    .line 59
    .line 60
    check-cast v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 61
    .line 62
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->makeImmutable()V

    .line 63
    .line 64
    .line 65
    goto :goto_27

    .line 66
    :cond_41
    iget-boolean v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->isImmutable:Z

    .line 67
    .line 68
    if-nez v1, :cond_7a

    .line 69
    .line 70
    iget v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 71
    .line 72
    if-gtz v1, :cond_6b

    .line 73
    .line 74
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getOverflowEntries()Ljava/lang/Iterable;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    if-nez v2, :cond_58

    .line 87
    .line 88
    goto :goto_7a

    .line 89
    :cond_58
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    check-cast p0, Ljava/util/Map$Entry;

    .line 94
    .line 95
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 100
    .line 101
    .line 102
    new-instance p0, Ljava/lang/ClassCastException;

    .line 103
    .line 104
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 105
    .line 106
    .line 107
    throw p0

    .line 108
    :cond_6b
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->getArrayEntryAt(I)Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 113
    .line 114
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 115
    .line 116
    .line 117
    new-instance p0, Ljava/lang/ClassCastException;

    .line 118
    .line 119
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 120
    .line 121
    .line 122
    throw p0

    .line 123
    :cond_7a
    :goto_7a
    iget-boolean v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->isImmutable:Z

    .line 124
    .line 125
    const/4 v2, 0x1

    .line 126
    if-nez v1, :cond_a7

    .line 127
    .line 128
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 129
    .line 130
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    if-eqz v1, :cond_8a

    .line 135
    .line 136
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 137
    .line 138
    goto :goto_90

    .line 139
    :cond_8a
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 140
    .line 141
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    :goto_90
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 146
    .line 147
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntriesDescending:Ljava/util/Map;

    .line 148
    .line 149
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 150
    .line 151
    .line 152
    move-result v1

    .line 153
    if-eqz v1, :cond_9d

    .line 154
    .line 155
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 156
    .line 157
    goto :goto_a3

    .line 158
    :cond_9d
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntriesDescending:Ljava/util/Map;

    .line 159
    .line 160
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    :goto_a3
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntriesDescending:Ljava/util/Map;

    .line 165
    .line 166
    iput-boolean v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->isImmutable:Z

    .line 167
    .line 168
    :cond_a7
    iput-boolean v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->isImmutable:Z

    .line 169
    .line 170
    return-void
.end method
