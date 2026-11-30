.class public final Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/jarjar/protobuf/Schema;


# static fields
.field public static final EMPTY_INT_ARRAY:[I

.field public static final UNSAFE:Lsun/misc/Unsafe;


# instance fields
.field public buffer:[I

.field public checkInitializedCount:I

.field public defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

.field public intArray:[I

.field public listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

.field public lite:Z

.field public mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

.field public maxFieldNumber:I

.field public minFieldNumber:I

.field public newInstanceSchema:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

.field public objects:[Ljava/lang/Object;

.field public repeatedFieldOffsetStart:I

.field public unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [I

    .line 3
    .line 4
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 5
    .line 6
    :try_start_5
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$1;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Lsun/misc/Unsafe;
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_11

    .line 16
    .line 17
    goto :goto_12

    .line 18
    :catchall_11
    const/4 v0, 0x0

    .line 19
    :goto_12
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 20
    .line 21
    return-void
.end method

.method public static checkMutable(Ljava/lang/Object;)V
    .registers 4

    .line 1
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 9
    .line 10
    new-instance v1, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v2, "Mutating immutable message: "

    .line 13
    .line 14
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    throw v0
.end method

.method public static decodeMapEntryValue([BIILcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 12

    .line 1
    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p3

    .line 5
    packed-switch p3, :pswitch_data_f0

    .line 6
    .line 7
    .line 8
    :pswitch_7
    new-instance p0, Ljava/lang/RuntimeException;

    .line 9
    .line 10
    const-string p1, "unsupported field type."

    .line 11
    .line 12
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    throw p0

    .line 16
    :pswitch_f
    invoke-static {p0, p1, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    iget-wide p1, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    .line 21
    .line 22
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag64(J)J

    .line 23
    .line 24
    .line 25
    move-result-wide p1

    .line 26
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    iput-object p1, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 31
    .line 32
    return p0

    .line 33
    :pswitch_20
    invoke-static {p0, p1, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    iget p1, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 38
    .line 39
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag32(I)I

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    iput-object p1, p5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 48
    .line 49
    return p0

    .line 50
    :pswitch_31
    invoke-static {p0, p1, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    return p0

    .line 55
    :pswitch_36
    sget-object p3, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 56
    .line 57
    invoke-virtual {p3, p4}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-interface {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    move-object v2, p0

    .line 66
    move v3, p1

    .line 67
    move v4, p2

    .line 68
    move-object v5, p5

    .line 69
    invoke-static/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 70
    .line 71
    .line 72
    move-result p0

    .line 73
    invoke-interface {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    iput-object v0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 77
    .line 78
    return p0

    .line 79
    :pswitch_4e
    move-object v2, p0

    .line 80
    move v3, p1

    .line 81
    move-object v5, p5

    .line 82
    invoke-static {v2, v3, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    iget p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 87
    .line 88
    if-ltz p1, :cond_6a

    .line 89
    .line 90
    if-nez p1, :cond_60

    .line 91
    .line 92
    const-string p1, ""

    .line 93
    .line 94
    iput-object p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 95
    .line 96
    return p0

    .line 97
    :cond_60
    sget-object p2, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 98
    .line 99
    invoke-virtual {p2, v2, p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->decodeUtf8([BII)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p2

    .line 103
    iput-object p2, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 104
    .line 105
    add-int/2addr p0, p1

    .line 106
    return p0

    .line 107
    :cond_6a
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    throw p0

    .line 112
    :pswitch_6f
    move-object v2, p0

    .line 113
    move v3, p1

    .line 114
    move-object v5, p5

    .line 115
    invoke-static {v2, v3, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    iget-wide p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    .line 120
    .line 121
    const-wide/16 p3, 0x0

    .line 122
    .line 123
    cmp-long p1, p1, p3

    .line 124
    .line 125
    if-eqz p1, :cond_80

    .line 126
    .line 127
    const/4 p1, 0x1

    .line 128
    goto :goto_81

    .line 129
    :cond_80
    const/4 p1, 0x0

    .line 130
    :goto_81
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    iput-object p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 135
    .line 136
    return p0

    .line 137
    :pswitch_88
    move-object v2, p0

    .line 138
    move v3, p1

    .line 139
    move-object v5, p5

    .line 140
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    .line 141
    .line 142
    .line 143
    move-result p0

    .line 144
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    iput-object p0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 149
    .line 150
    add-int/lit8 p1, v3, 0x4

    .line 151
    .line 152
    return p1

    .line 153
    :pswitch_98
    move-object v2, p0

    .line 154
    move v3, p1

    .line 155
    move-object v5, p5

    .line 156
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    .line 157
    .line 158
    .line 159
    move-result-wide p0

    .line 160
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    iput-object p0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 165
    .line 166
    add-int/lit8 p1, v3, 0x8

    .line 167
    .line 168
    return p1

    .line 169
    :pswitch_a8
    move-object v2, p0

    .line 170
    move v3, p1

    .line 171
    move-object v5, p5

    .line 172
    invoke-static {v2, v3, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 173
    .line 174
    .line 175
    move-result p0

    .line 176
    iget p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 177
    .line 178
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 179
    .line 180
    .line 181
    move-result-object p1

    .line 182
    iput-object p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 183
    .line 184
    return p0

    .line 185
    :pswitch_b8
    move-object v2, p0

    .line 186
    move v3, p1

    .line 187
    move-object v5, p5

    .line 188
    invoke-static {v2, v3, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    .line 189
    .line 190
    .line 191
    move-result p0

    .line 192
    iget-wide p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    .line 193
    .line 194
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 195
    .line 196
    .line 197
    move-result-object p1

    .line 198
    iput-object p1, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 199
    .line 200
    return p0

    .line 201
    :pswitch_c8
    move-object v2, p0

    .line 202
    move v3, p1

    .line 203
    move-object v5, p5

    .line 204
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    .line 205
    .line 206
    .line 207
    move-result p0

    .line 208
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 209
    .line 210
    .line 211
    move-result p0

    .line 212
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 213
    .line 214
    .line 215
    move-result-object p0

    .line 216
    iput-object p0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 217
    .line 218
    add-int/lit8 p1, v3, 0x4

    .line 219
    .line 220
    return p1

    .line 221
    :pswitch_dc
    move-object v2, p0

    .line 222
    move v3, p1

    .line 223
    move-object v5, p5

    .line 224
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    .line 225
    .line 226
    .line 227
    move-result-wide p0

    .line 228
    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 229
    .line 230
    .line 231
    move-result-wide p0

    .line 232
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 233
    .line 234
    .line 235
    move-result-object p0

    .line 236
    iput-object p0, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 237
    .line 238
    add-int/lit8 p1, v3, 0x8

    .line 239
    .line 240
    return p1

    :pswitch_data_f0
    .packed-switch 0x0
        :pswitch_dc
        :pswitch_c8
        :pswitch_b8
        :pswitch_b8
        :pswitch_a8
        :pswitch_98
        :pswitch_88
        :pswitch_6f
        :pswitch_4e
        :pswitch_7
        :pswitch_36
        :pswitch_31
        :pswitch_a8
        :pswitch_a8
        :pswitch_88
        :pswitch_98
        :pswitch_20
        :pswitch_f
    .end packed-switch
.end method

.method public static isMutable(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    if-nez p0, :cond_4

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return p0

    .line 5
    :cond_4
    instance-of v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 6
    .line 7
    if-eqz v0, :cond_f

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->isMutable()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0

    .line 16
    :cond_f
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public static newSchema(Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;)Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;
    .registers 39

    move-object/from16 v0, p0

    .line 1
    instance-of v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    if-eqz v1, :cond_40d

    .line 2
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 3
    iget-object v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->info:Ljava/lang/String;

    .line 4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    .line 5
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v7, 0xd800

    if-lt v5, v7, :cond_23

    const/4 v5, 0x1

    :goto_19
    add-int/lit8 v8, v5, 0x1

    .line 6
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v7, :cond_24

    move v5, v8

    goto :goto_19

    :cond_23
    const/4 v8, 0x1

    :cond_24
    add-int/lit8 v5, v8, 0x1

    .line 7
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v7, :cond_43

    and-int/lit16 v8, v8, 0x1fff

    const/16 v10, 0xd

    :goto_30
    add-int/lit8 v11, v5, 0x1

    .line 8
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v7, :cond_40

    and-int/lit16 v5, v5, 0x1fff

    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    add-int/lit8 v10, v10, 0xd

    move v5, v11

    goto :goto_30

    :cond_40
    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    move v5, v11

    :cond_43
    if-nez v8, :cond_51

    .line 9
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    move v10, v4

    move v11, v10

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v14

    :goto_4d
    const/16 v16, 0x1

    goto/16 :goto_163

    :cond_51
    add-int/lit8 v8, v5, 0x1

    .line 10
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v7, :cond_70

    and-int/lit16 v5, v5, 0x1fff

    const/16 v10, 0xd

    :goto_5d
    add-int/lit8 v11, v8, 0x1

    .line 11
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v7, :cond_6d

    and-int/lit16 v8, v8, 0x1fff

    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    add-int/lit8 v10, v10, 0xd

    move v8, v11

    goto :goto_5d

    :cond_6d
    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    move v8, v11

    :cond_70
    add-int/lit8 v10, v8, 0x1

    .line 12
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v7, :cond_8f

    and-int/lit16 v8, v8, 0x1fff

    const/16 v11, 0xd

    :goto_7c
    add-int/lit8 v12, v10, 0x1

    .line 13
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v7, :cond_8c

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_7c

    :cond_8c
    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    move v10, v12

    :cond_8f
    add-int/lit8 v11, v10, 0x1

    .line 14
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v7, :cond_ae

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_9b
    add-int/lit8 v13, v11, 0x1

    .line 15
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v7, :cond_ab

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_9b

    :cond_ab
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_ae
    add-int/lit8 v12, v11, 0x1

    .line 16
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v7, :cond_cd

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_ba
    add-int/lit8 v14, v12, 0x1

    .line 17
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v7, :cond_ca

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_ba

    :cond_ca
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_cd
    add-int/lit8 v13, v12, 0x1

    .line 18
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v7, :cond_ec

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_d9
    add-int/lit8 v15, v13, 0x1

    .line 19
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v7, :cond_e9

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_d9

    :cond_e9
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_ec
    add-int/lit8 v14, v13, 0x1

    .line 20
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v7, :cond_10d

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_f8
    add-int/lit8 v16, v14, 0x1

    .line 21
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v7, :cond_109

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_f8

    :cond_109
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_10d
    add-int/lit8 v15, v14, 0x1

    .line 22
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v7, :cond_130

    and-int/lit16 v14, v14, 0x1fff

    const/16 v16, 0xd

    :goto_119
    add-int/lit8 v17, v15, 0x1

    .line 23
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v7, :cond_12b

    and-int/lit16 v15, v15, 0x1fff

    shl-int v15, v15, v16

    or-int/2addr v14, v15

    add-int/lit8 v16, v16, 0xd

    move/from16 v15, v17

    goto :goto_119

    :cond_12b
    shl-int v15, v15, v16

    or-int/2addr v14, v15

    move/from16 v15, v17

    :cond_130
    add-int/lit8 v16, v15, 0x1

    .line 24
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v7, :cond_155

    and-int/lit16 v15, v15, 0x1fff

    move/from16 v4, v16

    const/16 v16, 0xd

    :goto_13e
    add-int/lit8 v17, v4, 0x1

    .line 25
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v7, :cond_150

    and-int/lit16 v4, v4, 0x1fff

    shl-int v4, v4, v16

    or-int/2addr v15, v4

    add-int/lit8 v16, v16, 0xd

    move/from16 v4, v17

    goto :goto_13e

    :cond_150
    shl-int v4, v4, v16

    or-int/2addr v15, v4

    move/from16 v16, v17

    :cond_155
    add-int v4, v15, v13

    add-int/2addr v4, v14

    .line 26
    new-array v4, v4, [I

    mul-int/lit8 v14, v5, 0x2

    add-int/2addr v14, v8

    move-object v8, v4

    move v4, v5

    move/from16 v5, v16

    goto/16 :goto_4d

    .line 27
    :goto_163
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 28
    iget-object v9, v0, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->objects:[Ljava/lang/Object;

    .line 29
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    mul-int/lit8 v0, v12, 0x3

    .line 30
    new-array v0, v0, [I

    mul-int/lit8 v12, v12, 0x2

    .line 31
    new-array v12, v12, [Ljava/lang/Object;

    add-int/2addr v13, v15

    move/from16 v22, v13

    move/from16 v21, v15

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_17c
    if-ge v5, v3, :cond_3dc

    add-int/lit8 v23, v5, 0x1

    .line 32
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move/from16 v24, v3

    const v3, 0xd800

    if-lt v5, v3, :cond_1b0

    and-int/lit16 v5, v5, 0x1fff

    move/from16 v3, v23

    const/16 v23, 0xd

    :goto_191
    add-int/lit8 v25, v3, 0x1

    .line 33
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move/from16 v26, v4

    const v4, 0xd800

    if-lt v3, v4, :cond_1aa

    and-int/lit16 v3, v3, 0x1fff

    shl-int v3, v3, v23

    or-int/2addr v5, v3

    add-int/lit8 v23, v23, 0xd

    move/from16 v3, v25

    move/from16 v4, v26

    goto :goto_191

    :cond_1aa
    shl-int v3, v3, v23

    or-int/2addr v5, v3

    move/from16 v3, v25

    goto :goto_1b4

    :cond_1b0
    move/from16 v26, v4

    move/from16 v3, v23

    :goto_1b4
    add-int/lit8 v4, v3, 0x1

    .line 34
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move/from16 v23, v4

    const v4, 0xd800

    if-lt v3, v4, :cond_1e6

    and-int/lit16 v3, v3, 0x1fff

    move/from16 v4, v23

    const/16 v23, 0xd

    :goto_1c7
    add-int/lit8 v25, v4, 0x1

    .line 35
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    move/from16 v27, v3

    const v3, 0xd800

    if-lt v4, v3, :cond_1df

    and-int/lit16 v3, v4, 0x1fff

    shl-int v3, v3, v23

    or-int v3, v27, v3

    add-int/lit8 v23, v23, 0xd

    move/from16 v4, v25

    goto :goto_1c7

    :cond_1df
    shl-int v3, v4, v23

    or-int v3, v27, v3

    move/from16 v4, v25

    goto :goto_1e8

    :cond_1e6
    move/from16 v4, v23

    :goto_1e8
    move/from16 v23, v5

    and-int/lit16 v5, v3, 0xff

    move-object/from16 v25, v9

    and-int/lit16 v9, v3, 0x400

    if-eqz v9, :cond_1f8

    add-int/lit8 v9, v19, 0x1

    .line 36
    aput v20, v8, v19

    move/from16 v19, v9

    .line 37
    :cond_1f8
    sget-object v9, Lcom/android/server/healthconnect/jarjar/protobuf/ProtoSyntax;->PROTO2:Lcom/android/server/healthconnect/jarjar/protobuf/ProtoSyntax;

    move/from16 v27, v14

    const/16 v14, 0x33

    move/from16 v29, v13

    if-lt v5, v14, :cond_2a8

    add-int/lit8 v14, v4, 0x1

    .line 38
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v13, 0xd800

    if-lt v4, v13, :cond_22b

    and-int/lit16 v4, v4, 0x1fff

    const/16 v31, 0xd

    :goto_211
    add-int/lit8 v32, v14, 0x1

    .line 39
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v13, :cond_226

    and-int/lit16 v13, v14, 0x1fff

    shl-int v13, v13, v31

    or-int/2addr v4, v13

    add-int/lit8 v31, v31, 0xd

    move/from16 v14, v32

    const v13, 0xd800

    goto :goto_211

    :cond_226
    shl-int v13, v14, v31

    or-int/2addr v4, v13

    move/from16 v14, v32

    :cond_22b
    add-int/lit8 v13, v5, -0x33

    move/from16 v31, v4

    const/16 v4, 0x9

    if-eq v13, v4, :cond_25a

    const/16 v4, 0x11

    if-ne v13, v4, :cond_238

    goto :goto_25a

    :cond_238
    const/16 v4, 0xc

    if-ne v13, v4, :cond_257

    .line 40
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/healthconnect/jarjar/protobuf/ProtoSyntax;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_24a

    and-int/lit16 v4, v3, 0x800

    if-eqz v4, :cond_257

    .line 41
    :cond_24a
    div-int/lit8 v4, v20, 0x3

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v9, v27, 0x1

    aget-object v13, v25, v27

    aput-object v13, v12, v4

    goto :goto_266

    :cond_257
    move/from16 v9, v27

    goto :goto_266

    .line 42
    :cond_25a
    :goto_25a
    div-int/lit8 v4, v20, 0x3

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v9, v27, 0x1

    aget-object v13, v25, v27

    aput-object v13, v12, v4

    :goto_266
    mul-int/lit8 v4, v31, 0x2

    .line 43
    aget-object v13, v25, v4

    move/from16 v27, v4

    .line 44
    instance-of v4, v13, Ljava/lang/reflect/Field;

    if-eqz v4, :cond_274

    .line 45
    check-cast v13, Ljava/lang/reflect/Field;

    :goto_272
    move v4, v14

    goto :goto_27d

    .line 46
    :cond_274
    check-cast v13, Ljava/lang/String;

    invoke-static {v7, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    .line 47
    aput-object v13, v25, v27

    goto :goto_272

    .line 48
    :goto_27d
    invoke-virtual {v6, v13}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v13, v13

    add-int/lit8 v14, v27, 0x1

    move/from16 v27, v4

    .line 49
    aget-object v4, v25, v14

    move/from16 v28, v9

    .line 50
    instance-of v9, v4, Ljava/lang/reflect/Field;

    if-eqz v9, :cond_292

    .line 51
    check-cast v4, Ljava/lang/reflect/Field;

    :goto_290
    move v9, v13

    goto :goto_29b

    .line 52
    :cond_292
    check-cast v4, Ljava/lang/String;

    invoke-static {v7, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 53
    aput-object v4, v25, v14

    goto :goto_290

    .line 54
    :goto_29b
    invoke-virtual {v6, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v4, v13

    move v13, v4

    move/from16 v14, v28

    const/4 v4, 0x0

    move/from16 v28, v27

    goto/16 :goto_39c

    :cond_2a8
    add-int/lit8 v14, v27, 0x1

    .line 55
    aget-object v13, v25, v27

    check-cast v13, Ljava/lang/String;

    invoke-static {v7, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    move/from16 v31, v14

    const/16 v14, 0x9

    if-eq v5, v14, :cond_31e

    const/16 v14, 0x11

    if-ne v5, v14, :cond_2bd

    goto :goto_31e

    :cond_2bd
    const/16 v14, 0x1b

    if-eq v5, v14, :cond_311

    const/16 v14, 0x31

    if-ne v5, v14, :cond_2c6

    goto :goto_311

    :cond_2c6
    const/16 v14, 0xc

    if-eq v5, v14, :cond_2f9

    const/16 v14, 0x1e

    if-eq v5, v14, :cond_2f9

    const/16 v14, 0x2c

    if-ne v5, v14, :cond_2d3

    goto :goto_2f9

    :cond_2d3
    const/16 v9, 0x32

    if-ne v5, v9, :cond_32a

    add-int/lit8 v9, v21, 0x1

    .line 56
    aput v20, v8, v21

    .line 57
    div-int/lit8 v14, v20, 0x3

    mul-int/lit8 v14, v14, 0x2

    add-int/lit8 v21, v27, 0x2

    aget-object v28, v25, v31

    aput-object v28, v12, v14

    move/from16 v28, v9

    and-int/lit16 v9, v3, 0x800

    if-eqz v9, :cond_2f6

    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v9, v27, 0x3

    .line 58
    aget-object v21, v25, v21

    aput-object v21, v12, v14

    :goto_2f3
    move/from16 v21, v28

    goto :goto_32c

    :cond_2f6
    move/from16 v9, v21

    goto :goto_2f3

    .line 59
    :cond_2f9
    :goto_2f9
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;->getSyntax()Lcom/android/server/healthconnect/jarjar/protobuf/ProtoSyntax;

    move-result-object v14

    if-eq v14, v9, :cond_303

    and-int/lit16 v9, v3, 0x800

    if-eqz v9, :cond_32a

    .line 60
    :cond_303
    div-int/lit8 v9, v20, 0x3

    mul-int/lit8 v9, v9, 0x2

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v14, v27, 0x2

    aget-object v27, v25, v31

    aput-object v27, v12, v9

    :goto_30f
    move v9, v14

    goto :goto_32c

    .line 61
    :cond_311
    :goto_311
    div-int/lit8 v9, v20, 0x3

    mul-int/lit8 v9, v9, 0x2

    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v14, v27, 0x2

    aget-object v27, v25, v31

    aput-object v27, v12, v9

    goto :goto_30f

    .line 62
    :cond_31e
    :goto_31e
    div-int/lit8 v9, v20, 0x3

    mul-int/lit8 v9, v9, 0x2

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v13}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v14

    aput-object v14, v12, v9

    :cond_32a
    move/from16 v9, v31

    .line 63
    :goto_32c
    invoke-virtual {v6, v13}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v13, v13

    and-int/lit16 v14, v3, 0x1000

    if-eqz v14, :cond_383

    const/16 v14, 0x11

    if-gt v5, v14, :cond_383

    add-int/lit8 v14, v4, 0x1

    .line 64
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    move/from16 v27, v9

    const v9, 0xd800

    if-lt v4, v9, :cond_360

    and-int/lit16 v4, v4, 0x1fff

    const/16 v18, 0xd

    :goto_34a
    add-int/lit8 v28, v14, 0x1

    .line 65
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v9, :cond_35c

    and-int/lit16 v14, v14, 0x1fff

    shl-int v14, v14, v18

    or-int/2addr v4, v14

    add-int/lit8 v18, v18, 0xd

    move/from16 v14, v28

    goto :goto_34a

    :cond_35c
    shl-int v14, v14, v18

    or-int/2addr v4, v14

    goto :goto_362

    :cond_360
    move/from16 v28, v14

    :goto_362
    mul-int/lit8 v14, v26, 0x2

    .line 66
    div-int/lit8 v18, v4, 0x20

    add-int v18, v18, v14

    .line 67
    aget-object v14, v25, v18

    .line 68
    instance-of v9, v14, Ljava/lang/reflect/Field;

    if-eqz v9, :cond_372

    .line 69
    check-cast v14, Ljava/lang/reflect/Field;

    :goto_370
    move v9, v13

    goto :goto_37b

    .line 70
    :cond_372
    check-cast v14, Ljava/lang/String;

    invoke-static {v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v14

    .line 71
    aput-object v14, v25, v18

    goto :goto_370

    .line 72
    :goto_37b
    invoke-virtual {v6, v14}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v13

    long-to-int v13, v13

    .line 73
    rem-int/lit8 v4, v4, 0x20

    goto :goto_38c

    :cond_383
    move/from16 v27, v9

    move v9, v13

    const v13, 0xfffff

    move/from16 v28, v4

    const/4 v4, 0x0

    :goto_38c
    const/16 v14, 0x12

    if-lt v5, v14, :cond_39a

    const/16 v14, 0x31

    if-gt v5, v14, :cond_39a

    add-int/lit8 v14, v22, 0x1

    .line 74
    aput v9, v8, v22

    move/from16 v22, v14

    :cond_39a
    move/from16 v14, v27

    :goto_39c
    add-int/lit8 v18, v20, 0x1

    .line 75
    aput v23, v0, v20

    add-int/lit8 v23, v20, 0x2

    move-object/from16 v27, v2

    and-int/lit16 v2, v3, 0x200

    if-eqz v2, :cond_3ab

    const/high16 v2, 0x20000000

    goto :goto_3ac

    :cond_3ab
    const/4 v2, 0x0

    :goto_3ac
    move/from16 v30, v2

    and-int/lit16 v2, v3, 0x100

    if-eqz v2, :cond_3b5

    const/high16 v2, 0x10000000

    goto :goto_3b6

    :cond_3b5
    const/4 v2, 0x0

    :goto_3b6
    or-int v2, v30, v2

    and-int/lit16 v3, v3, 0x800

    if-eqz v3, :cond_3bf

    const/high16 v3, -0x80000000

    goto :goto_3c0

    :cond_3bf
    const/4 v3, 0x0

    :goto_3c0
    or-int/2addr v2, v3

    shl-int/lit8 v3, v5, 0x14

    or-int/2addr v2, v3

    or-int/2addr v2, v9

    .line 76
    aput v2, v0, v18

    add-int/lit8 v20, v20, 0x3

    shl-int/lit8 v2, v4, 0x14

    or-int/2addr v2, v13

    .line 77
    aput v2, v0, v23

    move/from16 v3, v24

    move-object/from16 v9, v25

    move/from16 v4, v26

    move-object/from16 v2, v27

    move/from16 v5, v28

    move/from16 v13, v29

    goto/16 :goto_17c

    :cond_3dc
    move/from16 v29, v13

    .line 78
    new-instance v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;

    .line 79
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 81
    iput-object v12, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 82
    iput v10, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->minFieldNumber:I

    .line 83
    iput v11, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->maxFieldNumber:I

    .line 84
    instance-of v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    iput-boolean v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->lite:Z

    .line 85
    iput-object v8, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->intArray:[I

    .line 86
    iput v15, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->checkInitializedCount:I

    move/from16 v15, v29

    .line 87
    iput v15, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    move-object/from16 v0, p1

    .line 88
    iput-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

    move-object/from16 v0, p2

    .line 89
    iput-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    move-object/from16 v0, p3

    .line 90
    iput-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 91
    iput-object v1, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    move-object/from16 v0, p5

    .line 92
    iput-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 93
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    return-object v2

    .line 94
    :cond_40d
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0
.end method

.method public static offset(I)J
    .registers 3

    .line 1
    const v0, 0xfffff

    .line 2
    .line 3
    .line 4
    and-int/2addr p0, v0

    .line 5
    int-to-long v0, p0

    .line 6
    return-wide v0
.end method

.method public static oneofIntAt(Ljava/lang/Object;J)I
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Integer;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public static oneofLongAt(Ljava/lang/Object;J)J
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljava/lang/Long;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 8
    .line 9
    .line 10
    move-result-wide p0

    .line 11
    return-wide p0
.end method

.method public static reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 8

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_4} :catch_5

    .line 5
    return-object p0

    .line 6
    :catch_5
    move-exception v0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    array-length v2, v1

    .line 12
    const/4 v3, 0x0

    .line 13
    :goto_c
    if-ge v3, v2, :cond_1e

    .line 14
    .line 15
    aget-object v4, v1, v3

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-eqz v5, :cond_1b

    .line 26
    .line 27
    return-object v4

    .line 28
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_c

    .line 31
    :cond_1e
    new-instance v2, Ljava/lang/RuntimeException;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    new-instance v3, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v4, "Field "

    .line 44
    .line 45
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string p1, " for "

    .line 52
    .line 53
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string p0, " not found. Known fields are "

    .line 60
    .line 61
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-direct {v2, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 72
    .line 73
    .line 74
    throw v2
.end method

.method public static type(I)I
    .registers 2

    .line 1
    const/high16 v0, 0xff00000

    .line 2
    .line 3
    and-int/2addr p0, v0

    .line 4
    ushr-int/lit8 p0, p0, 0x14

    .line 5
    .line 6
    return p0
.end method


# virtual methods
.method public final arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z
    .registers 4

    .line 1
    invoke-virtual {p0, p3, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0, p3, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-ne p1, p0, :cond_c

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final equals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)Z
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 4
    .line 5
    array-length v2, v1

    .line 6
    const/4 v3, 0x0

    .line 7
    move v4, v3

    .line 8
    :goto_7
    const/4 v5, 0x1

    .line 9
    if-ge v4, v2, :cond_1d3

    .line 10
    .line 11
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 12
    .line 13
    .line 14
    move-result v6

    .line 15
    const v7, 0xfffff

    .line 16
    .line 17
    .line 18
    and-int v8, v6, v7

    .line 19
    .line 20
    int-to-long v8, v8

    .line 21
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    .line 22
    .line 23
    .line 24
    move-result v6

    .line 25
    packed-switch v6, :pswitch_data_1e8

    .line 26
    .line 27
    .line 28
    goto/16 :goto_1cc

    .line 29
    .line 30
    :pswitch_1d
    add-int/lit8 v6, v4, 0x2

    .line 31
    .line 32
    aget v6, v1, v6

    .line 33
    .line 34
    and-int/2addr v6, v7

    .line 35
    int-to-long v6, v6

    .line 36
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 37
    .line 38
    .line 39
    move-result v10

    .line 40
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 41
    .line 42
    .line 43
    move-result v6

    .line 44
    if-ne v10, v6, :cond_3d

    .line 45
    .line 46
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    invoke-static {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    if-eqz v6, :cond_3d

    .line 59
    .line 60
    goto/16 :goto_1cc

    .line 61
    .line 62
    :cond_3d
    move v5, v3

    .line 63
    goto/16 :goto_1cc

    .line 64
    .line 65
    :pswitch_40
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    invoke-static {v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    goto/16 :goto_1cc

    .line 78
    .line 79
    :pswitch_4e
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v5

    .line 83
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v6

    .line 87
    invoke-static {v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v5

    .line 91
    goto/16 :goto_1cc

    .line 92
    .line 93
    :pswitch_5c
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 94
    .line 95
    .line 96
    move-result v6

    .line 97
    if-eqz v6, :cond_3d

    .line 98
    .line 99
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v6

    .line 103
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v7

    .line 107
    invoke-static {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v6

    .line 111
    if-eqz v6, :cond_3d

    .line 112
    .line 113
    goto/16 :goto_1cc

    .line 114
    .line 115
    :pswitch_72
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 116
    .line 117
    .line 118
    move-result v6

    .line 119
    if-eqz v6, :cond_3d

    .line 120
    .line 121
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 122
    .line 123
    .line 124
    move-result-wide v6

    .line 125
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 126
    .line 127
    .line 128
    move-result-wide v8

    .line 129
    cmp-long v6, v6, v8

    .line 130
    .line 131
    if-nez v6, :cond_3d

    .line 132
    .line 133
    goto/16 :goto_1cc

    .line 134
    .line 135
    :pswitch_86
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 136
    .line 137
    .line 138
    move-result v6

    .line 139
    if-eqz v6, :cond_3d

    .line 140
    .line 141
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 142
    .line 143
    .line 144
    move-result v6

    .line 145
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 146
    .line 147
    .line 148
    move-result v7

    .line 149
    if-ne v6, v7, :cond_3d

    .line 150
    .line 151
    goto/16 :goto_1cc

    .line 152
    .line 153
    :pswitch_98
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 154
    .line 155
    .line 156
    move-result v6

    .line 157
    if-eqz v6, :cond_3d

    .line 158
    .line 159
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 160
    .line 161
    .line 162
    move-result-wide v6

    .line 163
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 164
    .line 165
    .line 166
    move-result-wide v8

    .line 167
    cmp-long v6, v6, v8

    .line 168
    .line 169
    if-nez v6, :cond_3d

    .line 170
    .line 171
    goto/16 :goto_1cc

    .line 172
    .line 173
    :pswitch_ac
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 174
    .line 175
    .line 176
    move-result v6

    .line 177
    if-eqz v6, :cond_3d

    .line 178
    .line 179
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 180
    .line 181
    .line 182
    move-result v6

    .line 183
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 184
    .line 185
    .line 186
    move-result v7

    .line 187
    if-ne v6, v7, :cond_3d

    .line 188
    .line 189
    goto/16 :goto_1cc

    .line 190
    .line 191
    :pswitch_be
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 192
    .line 193
    .line 194
    move-result v6

    .line 195
    if-eqz v6, :cond_3d

    .line 196
    .line 197
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 198
    .line 199
    .line 200
    move-result v6

    .line 201
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 202
    .line 203
    .line 204
    move-result v7

    .line 205
    if-ne v6, v7, :cond_3d

    .line 206
    .line 207
    goto/16 :goto_1cc

    .line 208
    .line 209
    :pswitch_d0
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 210
    .line 211
    .line 212
    move-result v6

    .line 213
    if-eqz v6, :cond_3d

    .line 214
    .line 215
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 216
    .line 217
    .line 218
    move-result v6

    .line 219
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 220
    .line 221
    .line 222
    move-result v7

    .line 223
    if-ne v6, v7, :cond_3d

    .line 224
    .line 225
    goto/16 :goto_1cc

    .line 226
    .line 227
    :pswitch_e2
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 228
    .line 229
    .line 230
    move-result v6

    .line 231
    if-eqz v6, :cond_3d

    .line 232
    .line 233
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v6

    .line 237
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v7

    .line 241
    invoke-static {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 242
    .line 243
    .line 244
    move-result v6

    .line 245
    if-eqz v6, :cond_3d

    .line 246
    .line 247
    goto/16 :goto_1cc

    .line 248
    .line 249
    :pswitch_f8
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 250
    .line 251
    .line 252
    move-result v6

    .line 253
    if-eqz v6, :cond_3d

    .line 254
    .line 255
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object v6

    .line 259
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object v7

    .line 263
    invoke-static {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v6

    .line 267
    if-eqz v6, :cond_3d

    .line 268
    .line 269
    goto/16 :goto_1cc

    .line 270
    .line 271
    :pswitch_10e
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 272
    .line 273
    .line 274
    move-result v6

    .line 275
    if-eqz v6, :cond_3d

    .line 276
    .line 277
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v6

    .line 281
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v7

    .line 285
    invoke-static {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 286
    .line 287
    .line 288
    move-result v6

    .line 289
    if-eqz v6, :cond_3d

    .line 290
    .line 291
    goto/16 :goto_1cc

    .line 292
    .line 293
    :pswitch_124
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 294
    .line 295
    .line 296
    move-result v6

    .line 297
    if-eqz v6, :cond_3d

    .line 298
    .line 299
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 300
    .line 301
    invoke-virtual {v6, p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 302
    .line 303
    .line 304
    move-result v7

    .line 305
    invoke-virtual {v6, p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 306
    .line 307
    .line 308
    move-result v6

    .line 309
    if-ne v7, v6, :cond_3d

    .line 310
    .line 311
    goto/16 :goto_1cc

    .line 312
    .line 313
    :pswitch_138
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 314
    .line 315
    .line 316
    move-result v6

    .line 317
    if-eqz v6, :cond_3d

    .line 318
    .line 319
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 320
    .line 321
    .line 322
    move-result v6

    .line 323
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 324
    .line 325
    .line 326
    move-result v7

    .line 327
    if-ne v6, v7, :cond_3d

    .line 328
    .line 329
    goto/16 :goto_1cc

    .line 330
    .line 331
    :pswitch_14a
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 332
    .line 333
    .line 334
    move-result v6

    .line 335
    if-eqz v6, :cond_3d

    .line 336
    .line 337
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 338
    .line 339
    .line 340
    move-result-wide v6

    .line 341
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 342
    .line 343
    .line 344
    move-result-wide v8

    .line 345
    cmp-long v6, v6, v8

    .line 346
    .line 347
    if-nez v6, :cond_3d

    .line 348
    .line 349
    goto/16 :goto_1cc

    .line 350
    .line 351
    :pswitch_15e
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 352
    .line 353
    .line 354
    move-result v6

    .line 355
    if-eqz v6, :cond_3d

    .line 356
    .line 357
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 358
    .line 359
    .line 360
    move-result v6

    .line 361
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 362
    .line 363
    .line 364
    move-result v7

    .line 365
    if-ne v6, v7, :cond_3d

    .line 366
    .line 367
    goto :goto_1cc

    .line 368
    :pswitch_16f
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 369
    .line 370
    .line 371
    move-result v6

    .line 372
    if-eqz v6, :cond_3d

    .line 373
    .line 374
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 375
    .line 376
    .line 377
    move-result-wide v6

    .line 378
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 379
    .line 380
    .line 381
    move-result-wide v8

    .line 382
    cmp-long v6, v6, v8

    .line 383
    .line 384
    if-nez v6, :cond_3d

    .line 385
    .line 386
    goto :goto_1cc

    .line 387
    :pswitch_182
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 388
    .line 389
    .line 390
    move-result v6

    .line 391
    if-eqz v6, :cond_3d

    .line 392
    .line 393
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 394
    .line 395
    .line 396
    move-result-wide v6

    .line 397
    invoke-static {p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 398
    .line 399
    .line 400
    move-result-wide v8

    .line 401
    cmp-long v6, v6, v8

    .line 402
    .line 403
    if-nez v6, :cond_3d

    .line 404
    .line 405
    goto :goto_1cc

    .line 406
    :pswitch_195
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 407
    .line 408
    .line 409
    move-result v6

    .line 410
    if-eqz v6, :cond_3d

    .line 411
    .line 412
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 413
    .line 414
    invoke-virtual {v6, p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 415
    .line 416
    .line 417
    move-result v7

    .line 418
    invoke-static {v7}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 419
    .line 420
    .line 421
    move-result v7

    .line 422
    invoke-virtual {v6, p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 423
    .line 424
    .line 425
    move-result v6

    .line 426
    invoke-static {v6}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 427
    .line 428
    .line 429
    move-result v6

    .line 430
    if-ne v7, v6, :cond_3d

    .line 431
    .line 432
    goto :goto_1cc

    .line 433
    :pswitch_1b0
    invoke-virtual {p0, p1, p2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->arePresentForEquals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;I)Z

    .line 434
    .line 435
    .line 436
    move-result v6

    .line 437
    if-eqz v6, :cond_3d

    .line 438
    .line 439
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 440
    .line 441
    invoke-virtual {v6, p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 442
    .line 443
    .line 444
    move-result-wide v10

    .line 445
    invoke-static {v10, v11}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 446
    .line 447
    .line 448
    move-result-wide v10

    .line 449
    invoke-virtual {v6, p2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 450
    .line 451
    .line 452
    move-result-wide v6

    .line 453
    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 454
    .line 455
    .line 456
    move-result-wide v6

    .line 457
    cmp-long v6, v10, v6

    .line 458
    .line 459
    if-nez v6, :cond_3d

    .line 460
    .line 461
    :goto_1cc
    if-nez v5, :cond_1cf

    .line 462
    .line 463
    goto :goto_1e5

    .line 464
    :cond_1cf
    add-int/lit8 v4, v4, 0x3

    .line 465
    .line 466
    goto/16 :goto_7

    .line 467
    .line 468
    :cond_1d3
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 469
    .line 470
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 471
    .line 472
    .line 473
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 474
    .line 475
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 476
    .line 477
    .line 478
    iget-object p1, p2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 479
    .line 480
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    .line 481
    .line 482
    .line 483
    move-result p0

    .line 484
    if-nez p0, :cond_1e6

    .line 485
    .line 486
    :goto_1e5
    return v3

    .line 487
    :cond_1e6
    return v5

    .line 488
    nop

    .line 489
    :pswitch_data_1e8
    .packed-switch 0x0
        :pswitch_1b0
        :pswitch_195
        :pswitch_182
        :pswitch_16f
        :pswitch_15e
        :pswitch_14a
        :pswitch_138
        :pswitch_124
        :pswitch_10e
        :pswitch_f8
        :pswitch_e2
        :pswitch_d0
        :pswitch_be
        :pswitch_ac
        :pswitch_98
        :pswitch_86
        :pswitch_72
        :pswitch_5c
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_4e
        :pswitch_40
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
    .end packed-switch
.end method

.method public final filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 1
    iget-object p3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    aget p3, p3, p1

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 6
    .line 7
    .line 8
    move-result p3

    .line 9
    const v0, 0xfffff

    .line 10
    .line 11
    .line 12
    and-int/2addr p3, v0

    .line 13
    int-to-long v0, p3

    .line 14
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    if-nez p2, :cond_14

    .line 19
    .line 20
    return-void

    .line 21
    :cond_14
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final getEnumFieldVerifier(I)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 2
    .line 3
    div-int/lit8 p1, p1, 0x3

    .line 4
    .line 5
    mul-int/lit8 p1, p1, 0x2

    .line 6
    .line 7
    add-int/lit8 p1, p1, 0x1

    .line 8
    .line 9
    aget-object p0, p0, p1

    .line 10
    .line 11
    if-nez p0, :cond_d

    .line 12
    .line 13
    return-void

    .line 14
    :cond_d
    new-instance p0, Ljava/lang/ClassCastException;

    .line 15
    .line 16
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 17
    .line 18
    .line 19
    throw p0
.end method

.method public final getMapFieldDefaultEntry(I)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 2
    .line 3
    div-int/lit8 p1, p1, 0x3

    .line 4
    .line 5
    mul-int/lit8 p1, p1, 0x2

    .line 6
    .line 7
    aget-object p0, p0, p1

    .line 8
    .line 9
    return-object p0
.end method

.method public final getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;
    .registers 4

    .line 1
    div-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    mul-int/lit8 p1, p1, 0x2

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 6
    .line 7
    aget-object v0, p0, p1

    .line 8
    .line 9
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 10
    .line 11
    if-eqz v0, :cond_d

    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_d
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 15
    .line 16
    add-int/lit8 v1, p1, 0x1

    .line 17
    .line 18
    aget-object v1, p0, v1

    .line 19
    .line 20
    check-cast v1, Ljava/lang/Class;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    aput-object v0, p0, p1

    .line 27
    .line 28
    return-object v0
.end method

.method public final getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v6, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 6
    .line 7
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 8
    .line 9
    const v9, 0xfffff

    .line 10
    .line 11
    .line 12
    move v3, v9

    .line 13
    const/4 v2, 0x0

    .line 14
    const/4 v4, 0x0

    .line 15
    const/4 v10, 0x0

    .line 16
    :goto_f
    array-length v5, v6

    .line 17
    if-ge v2, v5, :cond_6af

    .line 18
    .line 19
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    .line 24
    .line 25
    .line 26
    move-result v11

    .line 27
    aget v12, v6, v2

    .line 28
    .line 29
    add-int/lit8 v13, v2, 0x2

    .line 30
    .line 31
    aget v13, v6, v13

    .line 32
    .line 33
    and-int v14, v13, v9

    .line 34
    .line 35
    const/16 v15, 0x11

    .line 36
    .line 37
    const/16 v16, 0x1

    .line 38
    .line 39
    if-gt v11, v15, :cond_3a

    .line 40
    .line 41
    if-eq v14, v3, :cond_35

    .line 42
    .line 43
    if-ne v14, v9, :cond_2e

    .line 44
    .line 45
    const/4 v4, 0x0

    .line 46
    goto :goto_34

    .line 47
    :cond_2e
    int-to-long v3, v14

    .line 48
    invoke-virtual {v7, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    move v4, v3

    .line 53
    :goto_34
    move v3, v14

    .line 54
    :cond_35
    ushr-int/lit8 v13, v13, 0x14

    .line 55
    .line 56
    shl-int v13, v16, v13

    .line 57
    .line 58
    goto :goto_3b

    .line 59
    :cond_3a
    const/4 v13, 0x0

    .line 60
    :goto_3b
    and-int/2addr v5, v9

    .line 61
    int-to-long v14, v5

    .line 62
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/FieldType;->DOUBLE_LIST_PACKED:Lcom/android/server/healthconnect/jarjar/protobuf/FieldType;

    .line 63
    .line 64
    invoke-virtual {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/FieldType;->id()I

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    if-lt v11, v5, :cond_4b

    .line 69
    .line 70
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/FieldType;->SINT64_LIST_PACKED:Lcom/android/server/healthconnect/jarjar/protobuf/FieldType;

    .line 71
    .line 72
    invoke-virtual {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/FieldType;->id()I

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    :cond_4b
    packed-switch v11, :pswitch_data_6be

    .line 77
    .line 78
    .line 79
    goto/16 :goto_6ab

    .line 80
    .line 81
    :pswitch_50
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 82
    .line 83
    .line 84
    move-result v5

    .line 85
    if-eqz v5, :cond_6ab

    .line 86
    .line 87
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 92
    .line 93
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 94
    .line 95
    .line 96
    move-result-object v11

    .line 97
    sget-object v13, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 98
    .line 99
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 100
    .line 101
    .line 102
    move-result v12

    .line 103
    mul-int/lit8 v12, v12, 0x2

    .line 104
    .line 105
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 106
    .line 107
    invoke-virtual {v5, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    add-int/2addr v5, v12

    .line 112
    :goto_6f
    add-int/2addr v10, v5

    .line 113
    goto/16 :goto_6ab

    .line 114
    .line 115
    :pswitch_72
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 116
    .line 117
    .line 118
    move-result v5

    .line 119
    if-eqz v5, :cond_6ab

    .line 120
    .line 121
    invoke-static {v1, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 122
    .line 123
    .line 124
    move-result-wide v13

    .line 125
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 126
    .line 127
    .line 128
    move-result v5

    .line 129
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 130
    .line 131
    .line 132
    move-result v11

    .line 133
    :goto_84
    add-int/2addr v11, v5

    .line 134
    :goto_85
    add-int/2addr v10, v11

    .line 135
    goto/16 :goto_6ab

    .line 136
    .line 137
    :pswitch_88
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 138
    .line 139
    .line 140
    move-result v5

    .line 141
    if-eqz v5, :cond_6ab

    .line 142
    .line 143
    invoke-static {v1, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 144
    .line 145
    .line 146
    move-result v5

    .line 147
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 148
    .line 149
    .line 150
    move-result v11

    .line 151
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 152
    .line 153
    .line 154
    move-result v5

    .line 155
    :goto_9a
    add-int/2addr v5, v11

    .line 156
    goto :goto_6f

    .line 157
    :pswitch_9c
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 158
    .line 159
    .line 160
    move-result v5

    .line 161
    if-eqz v5, :cond_6ab

    .line 162
    .line 163
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 164
    .line 165
    .line 166
    move-result v5

    .line 167
    :goto_a6
    add-int/lit8 v5, v5, 0x8

    .line 168
    .line 169
    goto :goto_6f

    .line 170
    :pswitch_a9
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 171
    .line 172
    .line 173
    move-result v5

    .line 174
    if-eqz v5, :cond_6ab

    .line 175
    .line 176
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 177
    .line 178
    .line 179
    move-result v5

    .line 180
    :goto_b3
    add-int/lit8 v5, v5, 0x4

    .line 181
    .line 182
    goto :goto_6f

    .line 183
    :pswitch_b6
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 184
    .line 185
    .line 186
    move-result v5

    .line 187
    if-eqz v5, :cond_6ab

    .line 188
    .line 189
    invoke-static {v1, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 190
    .line 191
    .line 192
    move-result v5

    .line 193
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 194
    .line 195
    .line 196
    move-result v11

    .line 197
    int-to-long v12, v5

    .line 198
    invoke-static {v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 199
    .line 200
    .line 201
    move-result v5

    .line 202
    goto :goto_9a

    .line 203
    :pswitch_ca
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 204
    .line 205
    .line 206
    move-result v5

    .line 207
    if-eqz v5, :cond_6ab

    .line 208
    .line 209
    invoke-static {v1, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 210
    .line 211
    .line 212
    move-result v5

    .line 213
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 214
    .line 215
    .line 216
    move-result v11

    .line 217
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 218
    .line 219
    .line 220
    move-result v5

    .line 221
    goto :goto_9a

    .line 222
    :pswitch_dd
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 223
    .line 224
    .line 225
    move-result v5

    .line 226
    if-eqz v5, :cond_6ab

    .line 227
    .line 228
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v5

    .line 232
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 233
    .line 234
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeBytesSize(ILcom/android/server/healthconnect/jarjar/protobuf/ByteString;)I

    .line 235
    .line 236
    .line 237
    move-result v5

    .line 238
    goto :goto_6f

    .line 239
    :pswitch_ee
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 240
    .line 241
    .line 242
    move-result v5

    .line 243
    if-eqz v5, :cond_6ab

    .line 244
    .line 245
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v5

    .line 249
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 250
    .line 251
    .line 252
    move-result-object v11

    .line 253
    sget-object v13, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 254
    .line 255
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 256
    .line 257
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 258
    .line 259
    .line 260
    move-result v12

    .line 261
    invoke-virtual {v5, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 262
    .line 263
    .line 264
    move-result v5

    .line 265
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 266
    .line 267
    .line 268
    move-result v11

    .line 269
    add-int/2addr v11, v5

    .line 270
    add-int/2addr v11, v12

    .line 271
    goto/16 :goto_85

    .line 272
    .line 273
    :pswitch_110
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 274
    .line 275
    .line 276
    move-result v5

    .line 277
    if-eqz v5, :cond_6ab

    .line 278
    .line 279
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    move-result-object v5

    .line 283
    instance-of v11, v5, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 284
    .line 285
    if-eqz v11, :cond_128

    .line 286
    .line 287
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 288
    .line 289
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeBytesSize(ILcom/android/server/healthconnect/jarjar/protobuf/ByteString;)I

    .line 290
    .line 291
    .line 292
    move-result v5

    .line 293
    :goto_124
    add-int/2addr v5, v10

    .line 294
    move v10, v5

    .line 295
    goto/16 :goto_6ab

    .line 296
    .line 297
    :cond_128
    check-cast v5, Ljava/lang/String;

    .line 298
    .line 299
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 300
    .line 301
    .line 302
    move-result v11

    .line 303
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 304
    .line 305
    .line 306
    move-result v5

    .line 307
    add-int/2addr v5, v11

    .line 308
    goto :goto_124

    .line 309
    :pswitch_134
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 310
    .line 311
    .line 312
    move-result v5

    .line 313
    if-eqz v5, :cond_6ab

    .line 314
    .line 315
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 316
    .line 317
    .line 318
    move-result v5

    .line 319
    add-int/lit8 v5, v5, 0x1

    .line 320
    .line 321
    goto/16 :goto_6f

    .line 322
    .line 323
    :pswitch_142
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 324
    .line 325
    .line 326
    move-result v5

    .line 327
    if-eqz v5, :cond_6ab

    .line 328
    .line 329
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 330
    .line 331
    .line 332
    move-result v5

    .line 333
    goto/16 :goto_b3

    .line 334
    .line 335
    :pswitch_14e
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 336
    .line 337
    .line 338
    move-result v5

    .line 339
    if-eqz v5, :cond_6ab

    .line 340
    .line 341
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 342
    .line 343
    .line 344
    move-result v5

    .line 345
    goto/16 :goto_a6

    .line 346
    .line 347
    :pswitch_15a
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 348
    .line 349
    .line 350
    move-result v5

    .line 351
    if-eqz v5, :cond_6ab

    .line 352
    .line 353
    invoke-static {v1, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 354
    .line 355
    .line 356
    move-result v5

    .line 357
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 358
    .line 359
    .line 360
    move-result v11

    .line 361
    int-to-long v12, v5

    .line 362
    invoke-static {v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 363
    .line 364
    .line 365
    move-result v5

    .line 366
    goto/16 :goto_9a

    .line 367
    .line 368
    :pswitch_16f
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 369
    .line 370
    .line 371
    move-result v5

    .line 372
    if-eqz v5, :cond_6ab

    .line 373
    .line 374
    invoke-static {v1, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 375
    .line 376
    .line 377
    move-result-wide v13

    .line 378
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 379
    .line 380
    .line 381
    move-result v5

    .line 382
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 383
    .line 384
    .line 385
    move-result v11

    .line 386
    goto/16 :goto_84

    .line 387
    .line 388
    :pswitch_183
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 389
    .line 390
    .line 391
    move-result v5

    .line 392
    if-eqz v5, :cond_6ab

    .line 393
    .line 394
    invoke-static {v1, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 395
    .line 396
    .line 397
    move-result-wide v13

    .line 398
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 399
    .line 400
    .line 401
    move-result v5

    .line 402
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 403
    .line 404
    .line 405
    move-result v11

    .line 406
    goto/16 :goto_84

    .line 407
    .line 408
    :pswitch_197
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 409
    .line 410
    .line 411
    move-result v5

    .line 412
    if-eqz v5, :cond_6ab

    .line 413
    .line 414
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 415
    .line 416
    .line 417
    move-result v5

    .line 418
    goto/16 :goto_b3

    .line 419
    .line 420
    :pswitch_1a3
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 421
    .line 422
    .line 423
    move-result v5

    .line 424
    if-eqz v5, :cond_6ab

    .line 425
    .line 426
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 427
    .line 428
    .line 429
    move-result v5

    .line 430
    goto/16 :goto_a6

    .line 431
    .line 432
    :pswitch_1af
    iget-object v5, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 433
    .line 434
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 435
    .line 436
    .line 437
    move-result-object v11

    .line 438
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    .line 439
    .line 440
    .line 441
    move-result-object v13

    .line 442
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 443
    .line 444
    .line 445
    check-cast v11, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 446
    .line 447
    check-cast v13, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 448
    .line 449
    invoke-virtual {v11}, Ljava/util/LinkedHashMap;->isEmpty()Z

    .line 450
    .line 451
    .line 452
    move-result v5

    .line 453
    if-eqz v5, :cond_1c8

    .line 454
    .line 455
    :goto_1c6
    const/4 v11, 0x0

    .line 456
    goto :goto_1fb

    .line 457
    :cond_1c8
    invoke-virtual {v11}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->entrySet()Ljava/util/Set;

    .line 458
    .line 459
    .line 460
    move-result-object v5

    .line 461
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 462
    .line 463
    .line 464
    move-result-object v5

    .line 465
    const/4 v11, 0x0

    .line 466
    :goto_1d1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 467
    .line 468
    .line 469
    move-result v14

    .line 470
    if-eqz v14, :cond_1fb

    .line 471
    .line 472
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 473
    .line 474
    .line 475
    move-result-object v14

    .line 476
    check-cast v14, Ljava/util/Map$Entry;

    .line 477
    .line 478
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 479
    .line 480
    .line 481
    move-result-object v15

    .line 482
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 483
    .line 484
    .line 485
    move-result-object v14

    .line 486
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 487
    .line 488
    .line 489
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 490
    .line 491
    .line 492
    move-result v16

    .line 493
    iget-object v8, v13, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->metadata:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;

    .line 494
    .line 495
    invoke-static {v8, v15, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->computeSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    .line 496
    .line 497
    .line 498
    move-result v8

    .line 499
    invoke-static {v8}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 500
    .line 501
    .line 502
    move-result v14

    .line 503
    add-int/2addr v14, v8

    .line 504
    add-int v14, v14, v16

    .line 505
    .line 506
    add-int/2addr v11, v14

    .line 507
    goto :goto_1d1

    .line 508
    :cond_1fb
    :goto_1fb
    add-int/2addr v10, v11

    .line 509
    goto/16 :goto_6ab

    .line 510
    .line 511
    :pswitch_1fe
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 512
    .line 513
    .line 514
    move-result-object v5

    .line 515
    check-cast v5, Ljava/util/List;

    .line 516
    .line 517
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 518
    .line 519
    .line 520
    move-result-object v8

    .line 521
    sget-object v11, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 522
    .line 523
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 524
    .line 525
    .line 526
    move-result v11

    .line 527
    if-nez v11, :cond_212

    .line 528
    .line 529
    const/4 v14, 0x0

    .line 530
    goto :goto_22e

    .line 531
    :cond_212
    const/4 v13, 0x0

    .line 532
    const/4 v14, 0x0

    .line 533
    :goto_214
    if-ge v13, v11, :cond_22e

    .line 534
    .line 535
    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 536
    .line 537
    .line 538
    move-result-object v15

    .line 539
    check-cast v15, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 540
    .line 541
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 542
    .line 543
    .line 544
    move-result v16

    .line 545
    mul-int/lit8 v16, v16, 0x2

    .line 546
    .line 547
    check-cast v15, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 548
    .line 549
    invoke-virtual {v15, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 550
    .line 551
    .line 552
    move-result v15

    .line 553
    add-int v15, v15, v16

    .line 554
    .line 555
    add-int/2addr v14, v15

    .line 556
    add-int/lit8 v13, v13, 0x1

    .line 557
    .line 558
    goto :goto_214

    .line 559
    :cond_22e
    :goto_22e
    add-int/2addr v10, v14

    .line 560
    goto/16 :goto_6ab

    .line 561
    .line 562
    :pswitch_231
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 563
    .line 564
    .line 565
    move-result-object v5

    .line 566
    check-cast v5, Ljava/util/List;

    .line 567
    .line 568
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    .line 569
    .line 570
    .line 571
    move-result v5

    .line 572
    if-lez v5, :cond_6ab

    .line 573
    .line 574
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 575
    .line 576
    .line 577
    move-result v8

    .line 578
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 579
    .line 580
    .line 581
    move-result v11

    .line 582
    :goto_245
    add-int/2addr v11, v8

    .line 583
    goto/16 :goto_84

    .line 584
    .line 585
    :pswitch_248
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 586
    .line 587
    .line 588
    move-result-object v5

    .line 589
    check-cast v5, Ljava/util/List;

    .line 590
    .line 591
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    .line 592
    .line 593
    .line 594
    move-result v5

    .line 595
    if-lez v5, :cond_6ab

    .line 596
    .line 597
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 598
    .line 599
    .line 600
    move-result v8

    .line 601
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 602
    .line 603
    .line 604
    move-result v11

    .line 605
    goto :goto_245

    .line 606
    :pswitch_25d
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 607
    .line 608
    .line 609
    move-result-object v5

    .line 610
    check-cast v5, Ljava/util/List;

    .line 611
    .line 612
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 613
    .line 614
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 615
    .line 616
    .line 617
    move-result v5

    .line 618
    mul-int/lit8 v5, v5, 0x8

    .line 619
    .line 620
    if-lez v5, :cond_6ab

    .line 621
    .line 622
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 623
    .line 624
    .line 625
    move-result v8

    .line 626
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 627
    .line 628
    .line 629
    move-result v11

    .line 630
    goto :goto_245

    .line 631
    :pswitch_276
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 632
    .line 633
    .line 634
    move-result-object v5

    .line 635
    check-cast v5, Ljava/util/List;

    .line 636
    .line 637
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 638
    .line 639
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 640
    .line 641
    .line 642
    move-result v5

    .line 643
    mul-int/lit8 v5, v5, 0x4

    .line 644
    .line 645
    if-lez v5, :cond_6ab

    .line 646
    .line 647
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 648
    .line 649
    .line 650
    move-result v8

    .line 651
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 652
    .line 653
    .line 654
    move-result v11

    .line 655
    goto :goto_245

    .line 656
    :pswitch_28f
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 657
    .line 658
    .line 659
    move-result-object v5

    .line 660
    check-cast v5, Ljava/util/List;

    .line 661
    .line 662
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    .line 663
    .line 664
    .line 665
    move-result v5

    .line 666
    if-lez v5, :cond_6ab

    .line 667
    .line 668
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 669
    .line 670
    .line 671
    move-result v8

    .line 672
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 673
    .line 674
    .line 675
    move-result v11

    .line 676
    goto :goto_245

    .line 677
    :pswitch_2a4
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 678
    .line 679
    .line 680
    move-result-object v5

    .line 681
    check-cast v5, Ljava/util/List;

    .line 682
    .line 683
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    .line 684
    .line 685
    .line 686
    move-result v5

    .line 687
    if-lez v5, :cond_6ab

    .line 688
    .line 689
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 690
    .line 691
    .line 692
    move-result v8

    .line 693
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 694
    .line 695
    .line 696
    move-result v11

    .line 697
    goto :goto_245

    .line 698
    :pswitch_2b9
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 699
    .line 700
    .line 701
    move-result-object v5

    .line 702
    check-cast v5, Ljava/util/List;

    .line 703
    .line 704
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 705
    .line 706
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 707
    .line 708
    .line 709
    move-result v5

    .line 710
    if-lez v5, :cond_6ab

    .line 711
    .line 712
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 713
    .line 714
    .line 715
    move-result v8

    .line 716
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 717
    .line 718
    .line 719
    move-result v11

    .line 720
    goto/16 :goto_245

    .line 721
    .line 722
    :pswitch_2d1
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 723
    .line 724
    .line 725
    move-result-object v5

    .line 726
    check-cast v5, Ljava/util/List;

    .line 727
    .line 728
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 729
    .line 730
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 731
    .line 732
    .line 733
    move-result v5

    .line 734
    mul-int/lit8 v5, v5, 0x4

    .line 735
    .line 736
    if-lez v5, :cond_6ab

    .line 737
    .line 738
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 739
    .line 740
    .line 741
    move-result v8

    .line 742
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 743
    .line 744
    .line 745
    move-result v11

    .line 746
    goto/16 :goto_245

    .line 747
    .line 748
    :pswitch_2eb
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 749
    .line 750
    .line 751
    move-result-object v5

    .line 752
    check-cast v5, Ljava/util/List;

    .line 753
    .line 754
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 755
    .line 756
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 757
    .line 758
    .line 759
    move-result v5

    .line 760
    mul-int/lit8 v5, v5, 0x8

    .line 761
    .line 762
    if-lez v5, :cond_6ab

    .line 763
    .line 764
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 765
    .line 766
    .line 767
    move-result v8

    .line 768
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 769
    .line 770
    .line 771
    move-result v11

    .line 772
    goto/16 :goto_245

    .line 773
    .line 774
    :pswitch_305
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 775
    .line 776
    .line 777
    move-result-object v5

    .line 778
    check-cast v5, Ljava/util/List;

    .line 779
    .line 780
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    .line 781
    .line 782
    .line 783
    move-result v5

    .line 784
    if-lez v5, :cond_6ab

    .line 785
    .line 786
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 787
    .line 788
    .line 789
    move-result v8

    .line 790
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 791
    .line 792
    .line 793
    move-result v11

    .line 794
    goto/16 :goto_245

    .line 795
    .line 796
    :pswitch_31b
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 797
    .line 798
    .line 799
    move-result-object v5

    .line 800
    check-cast v5, Ljava/util/List;

    .line 801
    .line 802
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    .line 803
    .line 804
    .line 805
    move-result v5

    .line 806
    if-lez v5, :cond_6ab

    .line 807
    .line 808
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 809
    .line 810
    .line 811
    move-result v8

    .line 812
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 813
    .line 814
    .line 815
    move-result v11

    .line 816
    goto/16 :goto_245

    .line 817
    .line 818
    :pswitch_331
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 819
    .line 820
    .line 821
    move-result-object v5

    .line 822
    check-cast v5, Ljava/util/List;

    .line 823
    .line 824
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    .line 825
    .line 826
    .line 827
    move-result v5

    .line 828
    if-lez v5, :cond_6ab

    .line 829
    .line 830
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 831
    .line 832
    .line 833
    move-result v8

    .line 834
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 835
    .line 836
    .line 837
    move-result v11

    .line 838
    goto/16 :goto_245

    .line 839
    .line 840
    :pswitch_347
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 841
    .line 842
    .line 843
    move-result-object v5

    .line 844
    check-cast v5, Ljava/util/List;

    .line 845
    .line 846
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 847
    .line 848
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 849
    .line 850
    .line 851
    move-result v5

    .line 852
    mul-int/lit8 v5, v5, 0x4

    .line 853
    .line 854
    if-lez v5, :cond_6ab

    .line 855
    .line 856
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 857
    .line 858
    .line 859
    move-result v8

    .line 860
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 861
    .line 862
    .line 863
    move-result v11

    .line 864
    goto/16 :goto_245

    .line 865
    .line 866
    :pswitch_361
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 867
    .line 868
    .line 869
    move-result-object v5

    .line 870
    check-cast v5, Ljava/util/List;

    .line 871
    .line 872
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 873
    .line 874
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 875
    .line 876
    .line 877
    move-result v5

    .line 878
    mul-int/lit8 v5, v5, 0x8

    .line 879
    .line 880
    if-lez v5, :cond_6ab

    .line 881
    .line 882
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 883
    .line 884
    .line 885
    move-result v8

    .line 886
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 887
    .line 888
    .line 889
    move-result v11

    .line 890
    goto/16 :goto_245

    .line 891
    .line 892
    :pswitch_37b
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 893
    .line 894
    .line 895
    move-result-object v5

    .line 896
    check-cast v5, Ljava/util/List;

    .line 897
    .line 898
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 899
    .line 900
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 901
    .line 902
    .line 903
    move-result v8

    .line 904
    if-nez v8, :cond_38b

    .line 905
    .line 906
    goto/16 :goto_1c6

    .line 907
    .line 908
    :cond_38b
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    .line 909
    .line 910
    .line 911
    move-result v5

    .line 912
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 913
    .line 914
    .line 915
    move-result v11

    .line 916
    :goto_393
    mul-int/2addr v11, v8

    .line 917
    add-int/2addr v11, v5

    .line 918
    goto/16 :goto_1fb

    .line 919
    .line 920
    :pswitch_397
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 921
    .line 922
    .line 923
    move-result-object v5

    .line 924
    check-cast v5, Ljava/util/List;

    .line 925
    .line 926
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 927
    .line 928
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 929
    .line 930
    .line 931
    move-result v8

    .line 932
    if-nez v8, :cond_3a7

    .line 933
    .line 934
    goto/16 :goto_1c6

    .line 935
    .line 936
    :cond_3a7
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    .line 937
    .line 938
    .line 939
    move-result v5

    .line 940
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 941
    .line 942
    .line 943
    move-result v11

    .line 944
    goto :goto_393

    .line 945
    :pswitch_3b0
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 946
    .line 947
    .line 948
    move-result-object v5

    .line 949
    check-cast v5, Ljava/util/List;

    .line 950
    .line 951
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;)I

    .line 952
    .line 953
    .line 954
    move-result v5

    .line 955
    goto/16 :goto_6f

    .line 956
    .line 957
    :pswitch_3bc
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 958
    .line 959
    .line 960
    move-result-object v5

    .line 961
    check-cast v5, Ljava/util/List;

    .line 962
    .line 963
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;)I

    .line 964
    .line 965
    .line 966
    move-result v5

    .line 967
    goto/16 :goto_6f

    .line 968
    .line 969
    :pswitch_3c8
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 970
    .line 971
    .line 972
    move-result-object v5

    .line 973
    check-cast v5, Ljava/util/List;

    .line 974
    .line 975
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 976
    .line 977
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 978
    .line 979
    .line 980
    move-result v8

    .line 981
    if-nez v8, :cond_3d8

    .line 982
    .line 983
    goto/16 :goto_1c6

    .line 984
    .line 985
    :cond_3d8
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    .line 986
    .line 987
    .line 988
    move-result v5

    .line 989
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 990
    .line 991
    .line 992
    move-result v11

    .line 993
    goto :goto_393

    .line 994
    :pswitch_3e1
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 995
    .line 996
    .line 997
    move-result-object v5

    .line 998
    check-cast v5, Ljava/util/List;

    .line 999
    .line 1000
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1001
    .line 1002
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1003
    .line 1004
    .line 1005
    move-result v8

    .line 1006
    if-nez v8, :cond_3f1

    .line 1007
    .line 1008
    goto/16 :goto_1c6

    .line 1009
    .line 1010
    :cond_3f1
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    .line 1011
    .line 1012
    .line 1013
    move-result v5

    .line 1014
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1015
    .line 1016
    .line 1017
    move-result v11

    .line 1018
    goto :goto_393

    .line 1019
    :pswitch_3fa
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1020
    .line 1021
    .line 1022
    move-result-object v5

    .line 1023
    check-cast v5, Ljava/util/List;

    .line 1024
    .line 1025
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1026
    .line 1027
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1028
    .line 1029
    .line 1030
    move-result v8

    .line 1031
    if-nez v8, :cond_40a

    .line 1032
    .line 1033
    goto/16 :goto_1c6

    .line 1034
    .line 1035
    :cond_40a
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1036
    .line 1037
    .line 1038
    move-result v11

    .line 1039
    mul-int/2addr v11, v8

    .line 1040
    const/4 v8, 0x0

    .line 1041
    :goto_410
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1042
    .line 1043
    .line 1044
    move-result v12

    .line 1045
    if-ge v8, v12, :cond_1fb

    .line 1046
    .line 1047
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1048
    .line 1049
    .line 1050
    move-result-object v12

    .line 1051
    check-cast v12, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1052
    .line 1053
    invoke-virtual {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 1054
    .line 1055
    .line 1056
    move-result v12

    .line 1057
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 1058
    .line 1059
    .line 1060
    move-result v13

    .line 1061
    add-int/2addr v13, v12

    .line 1062
    add-int/2addr v11, v13

    .line 1063
    add-int/lit8 v8, v8, 0x1

    .line 1064
    .line 1065
    goto :goto_410

    .line 1066
    :pswitch_429
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1067
    .line 1068
    .line 1069
    move-result-object v5

    .line 1070
    check-cast v5, Ljava/util/List;

    .line 1071
    .line 1072
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 1073
    .line 1074
    .line 1075
    move-result-object v8

    .line 1076
    sget-object v11, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1077
    .line 1078
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1079
    .line 1080
    .line 1081
    move-result v11

    .line 1082
    if-nez v11, :cond_43d

    .line 1083
    .line 1084
    const/4 v12, 0x0

    .line 1085
    goto :goto_458

    .line 1086
    :cond_43d
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1087
    .line 1088
    .line 1089
    move-result v12

    .line 1090
    mul-int/2addr v12, v11

    .line 1091
    const/4 v13, 0x0

    .line 1092
    :goto_443
    if-ge v13, v11, :cond_458

    .line 1093
    .line 1094
    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1095
    .line 1096
    .line 1097
    move-result-object v14

    .line 1098
    check-cast v14, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 1099
    .line 1100
    invoke-virtual {v14, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 1101
    .line 1102
    .line 1103
    move-result v14

    .line 1104
    invoke-static {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 1105
    .line 1106
    .line 1107
    move-result v15

    .line 1108
    add-int/2addr v15, v14

    .line 1109
    add-int/2addr v12, v15

    .line 1110
    add-int/lit8 v13, v13, 0x1

    .line 1111
    .line 1112
    goto :goto_443

    .line 1113
    :cond_458
    :goto_458
    add-int/2addr v10, v12

    .line 1114
    goto/16 :goto_6ab

    .line 1115
    .line 1116
    :pswitch_45b
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1117
    .line 1118
    .line 1119
    move-result-object v5

    .line 1120
    check-cast v5, Ljava/util/List;

    .line 1121
    .line 1122
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1123
    .line 1124
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1125
    .line 1126
    .line 1127
    move-result v8

    .line 1128
    if-nez v8, :cond_46b

    .line 1129
    .line 1130
    goto/16 :goto_1c6

    .line 1131
    .line 1132
    :cond_46b
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1133
    .line 1134
    .line 1135
    move-result v11

    .line 1136
    mul-int/2addr v11, v8

    .line 1137
    const/4 v12, 0x0

    .line 1138
    :goto_471
    if-ge v12, v8, :cond_1fb

    .line 1139
    .line 1140
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1141
    .line 1142
    .line 1143
    move-result-object v13

    .line 1144
    instance-of v14, v13, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1145
    .line 1146
    if-eqz v14, :cond_489

    .line 1147
    .line 1148
    check-cast v13, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1149
    .line 1150
    invoke-virtual {v13}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 1151
    .line 1152
    .line 1153
    move-result v13

    .line 1154
    invoke-static {v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 1155
    .line 1156
    .line 1157
    move-result v14

    .line 1158
    add-int/2addr v14, v13

    .line 1159
    add-int/2addr v14, v11

    .line 1160
    move v11, v14

    .line 1161
    goto :goto_491

    .line 1162
    :cond_489
    check-cast v13, Ljava/lang/String;

    .line 1163
    .line 1164
    invoke-static {v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 1165
    .line 1166
    .line 1167
    move-result v13

    .line 1168
    add-int/2addr v13, v11

    .line 1169
    move v11, v13

    .line 1170
    :goto_491
    add-int/lit8 v12, v12, 0x1

    .line 1171
    .line 1172
    goto :goto_471

    .line 1173
    :pswitch_494
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1174
    .line 1175
    .line 1176
    move-result-object v5

    .line 1177
    check-cast v5, Ljava/util/List;

    .line 1178
    .line 1179
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1180
    .line 1181
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1182
    .line 1183
    .line 1184
    move-result v5

    .line 1185
    if-nez v5, :cond_4a4

    .line 1186
    .line 1187
    const/4 v8, 0x0

    .line 1188
    goto :goto_4ab

    .line 1189
    :cond_4a4
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1190
    .line 1191
    .line 1192
    move-result v8

    .line 1193
    add-int/lit8 v8, v8, 0x1

    .line 1194
    .line 1195
    mul-int/2addr v8, v5

    .line 1196
    :goto_4ab
    add-int/2addr v10, v8

    .line 1197
    goto/16 :goto_6ab

    .line 1198
    .line 1199
    :pswitch_4ae
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1200
    .line 1201
    .line 1202
    move-result-object v5

    .line 1203
    check-cast v5, Ljava/util/List;

    .line 1204
    .line 1205
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;)I

    .line 1206
    .line 1207
    .line 1208
    move-result v5

    .line 1209
    goto/16 :goto_6f

    .line 1210
    .line 1211
    :pswitch_4ba
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1212
    .line 1213
    .line 1214
    move-result-object v5

    .line 1215
    check-cast v5, Ljava/util/List;

    .line 1216
    .line 1217
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;)I

    .line 1218
    .line 1219
    .line 1220
    move-result v5

    .line 1221
    goto/16 :goto_6f

    .line 1222
    .line 1223
    :pswitch_4c6
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1224
    .line 1225
    .line 1226
    move-result-object v5

    .line 1227
    check-cast v5, Ljava/util/List;

    .line 1228
    .line 1229
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1230
    .line 1231
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1232
    .line 1233
    .line 1234
    move-result v8

    .line 1235
    if-nez v8, :cond_4d6

    .line 1236
    .line 1237
    goto/16 :goto_1c6

    .line 1238
    .line 1239
    :cond_4d6
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    .line 1240
    .line 1241
    .line 1242
    move-result v5

    .line 1243
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1244
    .line 1245
    .line 1246
    move-result v11

    .line 1247
    goto/16 :goto_393

    .line 1248
    .line 1249
    :pswitch_4e0
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1250
    .line 1251
    .line 1252
    move-result-object v5

    .line 1253
    check-cast v5, Ljava/util/List;

    .line 1254
    .line 1255
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1256
    .line 1257
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1258
    .line 1259
    .line 1260
    move-result v8

    .line 1261
    if-nez v8, :cond_4f0

    .line 1262
    .line 1263
    goto/16 :goto_1c6

    .line 1264
    .line 1265
    :cond_4f0
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    .line 1266
    .line 1267
    .line 1268
    move-result v5

    .line 1269
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1270
    .line 1271
    .line 1272
    move-result v11

    .line 1273
    goto/16 :goto_393

    .line 1274
    .line 1275
    :pswitch_4fa
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1276
    .line 1277
    .line 1278
    move-result-object v5

    .line 1279
    check-cast v5, Ljava/util/List;

    .line 1280
    .line 1281
    sget-object v8, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1282
    .line 1283
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1284
    .line 1285
    .line 1286
    move-result v8

    .line 1287
    if-nez v8, :cond_50a

    .line 1288
    .line 1289
    goto/16 :goto_1c6

    .line 1290
    .line 1291
    :cond_50a
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    .line 1292
    .line 1293
    .line 1294
    move-result v8

    .line 1295
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1296
    .line 1297
    .line 1298
    move-result v5

    .line 1299
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1300
    .line 1301
    .line 1302
    move-result v11

    .line 1303
    mul-int/2addr v11, v5

    .line 1304
    add-int/2addr v11, v8

    .line 1305
    goto/16 :goto_1fb

    .line 1306
    .line 1307
    :pswitch_51a
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1308
    .line 1309
    .line 1310
    move-result-object v5

    .line 1311
    check-cast v5, Ljava/util/List;

    .line 1312
    .line 1313
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;)I

    .line 1314
    .line 1315
    .line 1316
    move-result v5

    .line 1317
    goto/16 :goto_6f

    .line 1318
    .line 1319
    :pswitch_526
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1320
    .line 1321
    .line 1322
    move-result-object v5

    .line 1323
    check-cast v5, Ljava/util/List;

    .line 1324
    .line 1325
    invoke-static {v12, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;)I

    .line 1326
    .line 1327
    .line 1328
    move-result v5

    .line 1329
    goto/16 :goto_6f

    .line 1330
    .line 1331
    :pswitch_532
    move v5, v13

    .line 1332
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1333
    .line 1334
    .line 1335
    move-result v5

    .line 1336
    if-eqz v5, :cond_6ab

    .line 1337
    .line 1338
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1339
    .line 1340
    .line 1341
    move-result-object v5

    .line 1342
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 1343
    .line 1344
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 1345
    .line 1346
    .line 1347
    move-result-object v8

    .line 1348
    sget-object v11, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1349
    .line 1350
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1351
    .line 1352
    .line 1353
    move-result v11

    .line 1354
    mul-int/lit8 v11, v11, 0x2

    .line 1355
    .line 1356
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 1357
    .line 1358
    invoke-virtual {v5, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 1359
    .line 1360
    .line 1361
    move-result v5

    .line 1362
    goto/16 :goto_9a

    .line 1363
    .line 1364
    :pswitch_553
    move v5, v13

    .line 1365
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1366
    .line 1367
    .line 1368
    move-result v5

    .line 1369
    if-eqz v5, :cond_568

    .line 1370
    .line 1371
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1372
    .line 1373
    .line 1374
    move-result-wide v13

    .line 1375
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1376
    .line 1377
    .line 1378
    move-result v0

    .line 1379
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 1380
    .line 1381
    .line 1382
    move-result v5

    .line 1383
    :goto_566
    add-int/2addr v5, v0

    .line 1384
    add-int/2addr v10, v5

    .line 1385
    :cond_568
    :goto_568
    move-object/from16 v0, p0

    .line 1386
    .line 1387
    goto/16 :goto_6ab

    .line 1388
    .line 1389
    :pswitch_56c
    move v5, v13

    .line 1390
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1391
    .line 1392
    .line 1393
    move-result v5

    .line 1394
    if-eqz v5, :cond_568

    .line 1395
    .line 1396
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1397
    .line 1398
    .line 1399
    move-result v0

    .line 1400
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1401
    .line 1402
    .line 1403
    move-result v5

    .line 1404
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 1405
    .line 1406
    .line 1407
    move-result v0

    .line 1408
    :goto_57f
    add-int/2addr v0, v5

    .line 1409
    :goto_580
    add-int/2addr v10, v0

    .line 1410
    goto :goto_568

    .line 1411
    :pswitch_582
    move v5, v13

    .line 1412
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1413
    .line 1414
    .line 1415
    move-result v5

    .line 1416
    if-eqz v5, :cond_590

    .line 1417
    .line 1418
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1419
    .line 1420
    .line 1421
    move-result v0

    .line 1422
    :goto_58d
    add-int/lit8 v0, v0, 0x8

    .line 1423
    .line 1424
    :goto_58f
    add-int/2addr v10, v0

    .line 1425
    :cond_590
    move-object/from16 v0, p0

    .line 1426
    .line 1427
    move-object/from16 v1, p1

    .line 1428
    .line 1429
    goto/16 :goto_6ab

    .line 1430
    .line 1431
    :pswitch_596
    move v5, v13

    .line 1432
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1433
    .line 1434
    .line 1435
    move-result v5

    .line 1436
    if-eqz v5, :cond_590

    .line 1437
    .line 1438
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1439
    .line 1440
    .line 1441
    move-result v0

    .line 1442
    :goto_5a1
    add-int/lit8 v0, v0, 0x4

    .line 1443
    .line 1444
    goto :goto_58f

    .line 1445
    :pswitch_5a4
    move v5, v13

    .line 1446
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1447
    .line 1448
    .line 1449
    move-result v5

    .line 1450
    if-eqz v5, :cond_568

    .line 1451
    .line 1452
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1453
    .line 1454
    .line 1455
    move-result v0

    .line 1456
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1457
    .line 1458
    .line 1459
    move-result v5

    .line 1460
    int-to-long v11, v0

    .line 1461
    invoke-static {v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 1462
    .line 1463
    .line 1464
    move-result v0

    .line 1465
    goto :goto_57f

    .line 1466
    :pswitch_5b9
    move v5, v13

    .line 1467
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1468
    .line 1469
    .line 1470
    move-result v5

    .line 1471
    if-eqz v5, :cond_568

    .line 1472
    .line 1473
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1474
    .line 1475
    .line 1476
    move-result v0

    .line 1477
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1478
    .line 1479
    .line 1480
    move-result v5

    .line 1481
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 1482
    .line 1483
    .line 1484
    move-result v0

    .line 1485
    goto :goto_57f

    .line 1486
    :pswitch_5cd
    move v5, v13

    .line 1487
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1488
    .line 1489
    .line 1490
    move-result v5

    .line 1491
    if-eqz v5, :cond_568

    .line 1492
    .line 1493
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1494
    .line 1495
    .line 1496
    move-result-object v0

    .line 1497
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1498
    .line 1499
    invoke-static {v12, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeBytesSize(ILcom/android/server/healthconnect/jarjar/protobuf/ByteString;)I

    .line 1500
    .line 1501
    .line 1502
    move-result v0

    .line 1503
    goto :goto_580

    .line 1504
    :pswitch_5df
    move v5, v13

    .line 1505
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1506
    .line 1507
    .line 1508
    move-result v5

    .line 1509
    if-eqz v5, :cond_6ab

    .line 1510
    .line 1511
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1512
    .line 1513
    .line 1514
    move-result-object v5

    .line 1515
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 1516
    .line 1517
    .line 1518
    move-result-object v8

    .line 1519
    sget-object v11, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 1520
    .line 1521
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 1522
    .line 1523
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1524
    .line 1525
    .line 1526
    move-result v11

    .line 1527
    invoke-virtual {v5, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 1528
    .line 1529
    .line 1530
    move-result v5

    .line 1531
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 1532
    .line 1533
    .line 1534
    move-result v8

    .line 1535
    add-int/2addr v8, v5

    .line 1536
    add-int/2addr v8, v11

    .line 1537
    add-int/2addr v10, v8

    .line 1538
    goto/16 :goto_6ab

    .line 1539
    .line 1540
    :pswitch_603
    move v5, v13

    .line 1541
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1542
    .line 1543
    .line 1544
    move-result v5

    .line 1545
    if-eqz v5, :cond_568

    .line 1546
    .line 1547
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1548
    .line 1549
    .line 1550
    move-result-object v0

    .line 1551
    instance-of v5, v0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1552
    .line 1553
    if-eqz v5, :cond_61c

    .line 1554
    .line 1555
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1556
    .line 1557
    invoke-static {v12, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeBytesSize(ILcom/android/server/healthconnect/jarjar/protobuf/ByteString;)I

    .line 1558
    .line 1559
    .line 1560
    move-result v0

    .line 1561
    :goto_618
    add-int/2addr v0, v10

    .line 1562
    move v10, v0

    .line 1563
    goto/16 :goto_568

    .line 1564
    .line 1565
    :cond_61c
    check-cast v0, Ljava/lang/String;

    .line 1566
    .line 1567
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1568
    .line 1569
    .line 1570
    move-result v5

    .line 1571
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 1572
    .line 1573
    .line 1574
    move-result v0

    .line 1575
    add-int/2addr v0, v5

    .line 1576
    goto :goto_618

    .line 1577
    :pswitch_628
    move v5, v13

    .line 1578
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1579
    .line 1580
    .line 1581
    move-result v5

    .line 1582
    if-eqz v5, :cond_590

    .line 1583
    .line 1584
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1585
    .line 1586
    .line 1587
    move-result v0

    .line 1588
    add-int/lit8 v0, v0, 0x1

    .line 1589
    .line 1590
    goto/16 :goto_58f

    .line 1591
    .line 1592
    :pswitch_637
    move v5, v13

    .line 1593
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1594
    .line 1595
    .line 1596
    move-result v5

    .line 1597
    if-eqz v5, :cond_590

    .line 1598
    .line 1599
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1600
    .line 1601
    .line 1602
    move-result v0

    .line 1603
    goto/16 :goto_5a1

    .line 1604
    .line 1605
    :pswitch_644
    move v5, v13

    .line 1606
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1607
    .line 1608
    .line 1609
    move-result v5

    .line 1610
    if-eqz v5, :cond_590

    .line 1611
    .line 1612
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1613
    .line 1614
    .line 1615
    move-result v0

    .line 1616
    goto/16 :goto_58d

    .line 1617
    .line 1618
    :pswitch_651
    move v5, v13

    .line 1619
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1620
    .line 1621
    .line 1622
    move-result v5

    .line 1623
    if-eqz v5, :cond_568

    .line 1624
    .line 1625
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1626
    .line 1627
    .line 1628
    move-result v0

    .line 1629
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1630
    .line 1631
    .line 1632
    move-result v5

    .line 1633
    int-to-long v11, v0

    .line 1634
    invoke-static {v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 1635
    .line 1636
    .line 1637
    move-result v0

    .line 1638
    goto/16 :goto_57f

    .line 1639
    .line 1640
    :pswitch_667
    move v5, v13

    .line 1641
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1642
    .line 1643
    .line 1644
    move-result v5

    .line 1645
    if-eqz v5, :cond_568

    .line 1646
    .line 1647
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1648
    .line 1649
    .line 1650
    move-result-wide v13

    .line 1651
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1652
    .line 1653
    .line 1654
    move-result v0

    .line 1655
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 1656
    .line 1657
    .line 1658
    move-result v5

    .line 1659
    goto/16 :goto_566

    .line 1660
    .line 1661
    :pswitch_67c
    move v5, v13

    .line 1662
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1663
    .line 1664
    .line 1665
    move-result v5

    .line 1666
    if-eqz v5, :cond_568

    .line 1667
    .line 1668
    invoke-virtual {v7, v1, v14, v15}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1669
    .line 1670
    .line 1671
    move-result-wide v13

    .line 1672
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1673
    .line 1674
    .line 1675
    move-result v0

    .line 1676
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 1677
    .line 1678
    .line 1679
    move-result v5

    .line 1680
    goto/16 :goto_566

    .line 1681
    .line 1682
    :pswitch_691
    move v5, v13

    .line 1683
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1684
    .line 1685
    .line 1686
    move-result v5

    .line 1687
    if-eqz v5, :cond_590

    .line 1688
    .line 1689
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1690
    .line 1691
    .line 1692
    move-result v0

    .line 1693
    goto/16 :goto_5a1

    .line 1694
    .line 1695
    :pswitch_69e
    move v5, v13

    .line 1696
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1697
    .line 1698
    .line 1699
    move-result v5

    .line 1700
    if-eqz v5, :cond_6ab

    .line 1701
    .line 1702
    invoke-static {v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 1703
    .line 1704
    .line 1705
    move-result v5

    .line 1706
    goto/16 :goto_a6

    .line 1707
    .line 1708
    :cond_6ab
    :goto_6ab
    add-int/lit8 v2, v2, 0x3

    .line 1709
    .line 1710
    goto/16 :goto_f

    .line 1711
    .line 1712
    :cond_6af
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 1713
    .line 1714
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 1715
    .line 1716
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1717
    .line 1718
    .line 1719
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 1720
    .line 1721
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->getSerializedSize()I

    .line 1722
    .line 1723
    .line 1724
    move-result v0

    .line 1725
    add-int/2addr v0, v10

    .line 1726
    return v0

    .line 1727
    :pswitch_data_6be
    .packed-switch 0x0
        :pswitch_69e
        :pswitch_691
        :pswitch_67c
        :pswitch_667
        :pswitch_651
        :pswitch_644
        :pswitch_637
        :pswitch_628
        :pswitch_603
        :pswitch_5df
        :pswitch_5cd
        :pswitch_5b9
        :pswitch_5a4
        :pswitch_596
        :pswitch_582
        :pswitch_56c
        :pswitch_553
        :pswitch_532
        :pswitch_526
        :pswitch_51a
        :pswitch_4fa
        :pswitch_4e0
        :pswitch_4c6
        :pswitch_4ba
        :pswitch_4ae
        :pswitch_494
        :pswitch_45b
        :pswitch_429
        :pswitch_3fa
        :pswitch_3e1
        :pswitch_3c8
        :pswitch_3bc
        :pswitch_3b0
        :pswitch_397
        :pswitch_37b
        :pswitch_361
        :pswitch_347
        :pswitch_331
        :pswitch_31b
        :pswitch_305
        :pswitch_2eb
        :pswitch_2d1
        :pswitch_2b9
        :pswitch_2a4
        :pswitch_28f
        :pswitch_276
        :pswitch_25d
        :pswitch_248
        :pswitch_231
        :pswitch_1fe
        :pswitch_1af
        :pswitch_1a3
        :pswitch_197
        :pswitch_183
        :pswitch_16f
        :pswitch_15a
        :pswitch_14e
        :pswitch_142
        :pswitch_134
        :pswitch_110
        :pswitch_ee
        :pswitch_dd
        :pswitch_ca
        :pswitch_b6
        :pswitch_a9
        :pswitch_9c
        :pswitch_88
        :pswitch_72
        :pswitch_50
    .end packed-switch
.end method

.method public final hashCode(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    array-length v1, v0

    .line 4
    const/4 v2, 0x0

    .line 5
    move v3, v2

    .line 6
    :goto_5
    if-ge v2, v1, :cond_24c

    .line 7
    .line 8
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 9
    .line 10
    .line 11
    move-result v4

    .line 12
    aget v5, v0, v2

    .line 13
    .line 14
    const v6, 0xfffff

    .line 15
    .line 16
    .line 17
    and-int/2addr v6, v4

    .line 18
    int-to-long v6, v6

    .line 19
    invoke-static {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    const/16 v8, 0x4d5

    .line 24
    .line 25
    const/16 v9, 0x4cf

    .line 26
    .line 27
    const/16 v10, 0x25

    .line 28
    .line 29
    packed-switch v4, :pswitch_data_25e

    .line 30
    .line 31
    .line 32
    goto/16 :goto_248

    .line 33
    .line 34
    :pswitch_21
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-eqz v4, :cond_248

    .line 39
    .line 40
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    mul-int/lit8 v3, v3, 0x35

    .line 45
    .line 46
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    :goto_31
    add-int/2addr v4, v3

    .line 51
    move v3, v4

    .line 52
    goto/16 :goto_248

    .line 53
    .line 54
    :pswitch_35
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 55
    .line 56
    .line 57
    move-result v4

    .line 58
    if-eqz v4, :cond_248

    .line 59
    .line 60
    mul-int/lit8 v3, v3, 0x35

    .line 61
    .line 62
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 63
    .line 64
    .line 65
    move-result-wide v4

    .line 66
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    goto :goto_31

    .line 71
    :pswitch_46
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 72
    .line 73
    .line 74
    move-result v4

    .line 75
    if-eqz v4, :cond_248

    .line 76
    .line 77
    mul-int/lit8 v3, v3, 0x35

    .line 78
    .line 79
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 80
    .line 81
    .line 82
    move-result v4

    .line 83
    goto :goto_31

    .line 84
    :pswitch_53
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    if-eqz v4, :cond_248

    .line 89
    .line 90
    mul-int/lit8 v3, v3, 0x35

    .line 91
    .line 92
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 93
    .line 94
    .line 95
    move-result-wide v4

    .line 96
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 97
    .line 98
    .line 99
    move-result v4

    .line 100
    goto :goto_31

    .line 101
    :pswitch_64
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 102
    .line 103
    .line 104
    move-result v4

    .line 105
    if-eqz v4, :cond_248

    .line 106
    .line 107
    mul-int/lit8 v3, v3, 0x35

    .line 108
    .line 109
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 110
    .line 111
    .line 112
    move-result v4

    .line 113
    goto :goto_31

    .line 114
    :pswitch_71
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 115
    .line 116
    .line 117
    move-result v4

    .line 118
    if-eqz v4, :cond_248

    .line 119
    .line 120
    mul-int/lit8 v3, v3, 0x35

    .line 121
    .line 122
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 123
    .line 124
    .line 125
    move-result v4

    .line 126
    goto :goto_31

    .line 127
    :pswitch_7e
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    if-eqz v4, :cond_248

    .line 132
    .line 133
    mul-int/lit8 v3, v3, 0x35

    .line 134
    .line 135
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 136
    .line 137
    .line 138
    move-result v4

    .line 139
    goto :goto_31

    .line 140
    :pswitch_8b
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 141
    .line 142
    .line 143
    move-result v4

    .line 144
    if-eqz v4, :cond_248

    .line 145
    .line 146
    mul-int/lit8 v3, v3, 0x35

    .line 147
    .line 148
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v4

    .line 152
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 153
    .line 154
    .line 155
    move-result v4

    .line 156
    goto :goto_31

    .line 157
    :pswitch_9c
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    if-eqz v4, :cond_248

    .line 162
    .line 163
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v4

    .line 167
    mul-int/lit8 v3, v3, 0x35

    .line 168
    .line 169
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 170
    .line 171
    .line 172
    move-result v4

    .line 173
    goto :goto_31

    .line 174
    :pswitch_ad
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 175
    .line 176
    .line 177
    move-result v4

    .line 178
    if-eqz v4, :cond_248

    .line 179
    .line 180
    mul-int/lit8 v3, v3, 0x35

    .line 181
    .line 182
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v4

    .line 186
    check-cast v4, Ljava/lang/String;

    .line 187
    .line 188
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 189
    .line 190
    .line 191
    move-result v4

    .line 192
    goto/16 :goto_31

    .line 193
    .line 194
    :pswitch_c1
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 195
    .line 196
    .line 197
    move-result v4

    .line 198
    if-eqz v4, :cond_248

    .line 199
    .line 200
    mul-int/lit8 v3, v3, 0x35

    .line 201
    .line 202
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v4

    .line 206
    check-cast v4, Ljava/lang/Boolean;

    .line 207
    .line 208
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 209
    .line 210
    .line 211
    move-result v4

    .line 212
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 213
    .line 214
    if-eqz v4, :cond_d8

    .line 215
    .line 216
    :goto_d7
    move v8, v9

    .line 217
    :cond_d8
    add-int/2addr v8, v3

    .line 218
    move v3, v8

    .line 219
    goto/16 :goto_248

    .line 220
    .line 221
    :pswitch_dc
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 222
    .line 223
    .line 224
    move-result v4

    .line 225
    if-eqz v4, :cond_248

    .line 226
    .line 227
    mul-int/lit8 v3, v3, 0x35

    .line 228
    .line 229
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 230
    .line 231
    .line 232
    move-result v4

    .line 233
    goto/16 :goto_31

    .line 234
    .line 235
    :pswitch_ea
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 236
    .line 237
    .line 238
    move-result v4

    .line 239
    if-eqz v4, :cond_248

    .line 240
    .line 241
    mul-int/lit8 v3, v3, 0x35

    .line 242
    .line 243
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 244
    .line 245
    .line 246
    move-result-wide v4

    .line 247
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 248
    .line 249
    .line 250
    move-result v4

    .line 251
    goto/16 :goto_31

    .line 252
    .line 253
    :pswitch_fc
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 254
    .line 255
    .line 256
    move-result v4

    .line 257
    if-eqz v4, :cond_248

    .line 258
    .line 259
    mul-int/lit8 v3, v3, 0x35

    .line 260
    .line 261
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 262
    .line 263
    .line 264
    move-result v4

    .line 265
    goto/16 :goto_31

    .line 266
    .line 267
    :pswitch_10a
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 268
    .line 269
    .line 270
    move-result v4

    .line 271
    if-eqz v4, :cond_248

    .line 272
    .line 273
    mul-int/lit8 v3, v3, 0x35

    .line 274
    .line 275
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 276
    .line 277
    .line 278
    move-result-wide v4

    .line 279
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 280
    .line 281
    .line 282
    move-result v4

    .line 283
    goto/16 :goto_31

    .line 284
    .line 285
    :pswitch_11c
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 286
    .line 287
    .line 288
    move-result v4

    .line 289
    if-eqz v4, :cond_248

    .line 290
    .line 291
    mul-int/lit8 v3, v3, 0x35

    .line 292
    .line 293
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 294
    .line 295
    .line 296
    move-result-wide v4

    .line 297
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 298
    .line 299
    .line 300
    move-result v4

    .line 301
    goto/16 :goto_31

    .line 302
    .line 303
    :pswitch_12e
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 304
    .line 305
    .line 306
    move-result v4

    .line 307
    if-eqz v4, :cond_248

    .line 308
    .line 309
    mul-int/lit8 v3, v3, 0x35

    .line 310
    .line 311
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object v4

    .line 315
    check-cast v4, Ljava/lang/Float;

    .line 316
    .line 317
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    .line 318
    .line 319
    .line 320
    move-result v4

    .line 321
    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 322
    .line 323
    .line 324
    move-result v4

    .line 325
    goto/16 :goto_31

    .line 326
    .line 327
    :pswitch_146
    invoke-virtual {p0, p1, v5, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 328
    .line 329
    .line 330
    move-result v4

    .line 331
    if-eqz v4, :cond_248

    .line 332
    .line 333
    mul-int/lit8 v3, v3, 0x35

    .line 334
    .line 335
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    move-result-object v4

    .line 339
    check-cast v4, Ljava/lang/Double;

    .line 340
    .line 341
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 342
    .line 343
    .line 344
    move-result-wide v4

    .line 345
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 346
    .line 347
    .line 348
    move-result-wide v4

    .line 349
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 350
    .line 351
    .line 352
    move-result v4

    .line 353
    goto/16 :goto_31

    .line 354
    .line 355
    :pswitch_162
    mul-int/lit8 v3, v3, 0x35

    .line 356
    .line 357
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-result-object v4

    .line 361
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 362
    .line 363
    .line 364
    move-result v4

    .line 365
    goto/16 :goto_31

    .line 366
    .line 367
    :pswitch_16e
    mul-int/lit8 v3, v3, 0x35

    .line 368
    .line 369
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v4

    .line 373
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 374
    .line 375
    .line 376
    move-result v4

    .line 377
    goto/16 :goto_31

    .line 378
    .line 379
    :pswitch_17a
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 380
    .line 381
    .line 382
    move-result-object v4

    .line 383
    if-eqz v4, :cond_184

    .line 384
    .line 385
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 386
    .line 387
    .line 388
    move-result v10

    .line 389
    :cond_184
    :goto_184
    mul-int/lit8 v3, v3, 0x35

    .line 390
    .line 391
    add-int/2addr v3, v10

    .line 392
    goto/16 :goto_248

    .line 393
    .line 394
    :pswitch_189
    mul-int/lit8 v3, v3, 0x35

    .line 395
    .line 396
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 397
    .line 398
    .line 399
    move-result-wide v4

    .line 400
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 401
    .line 402
    .line 403
    move-result v4

    .line 404
    goto/16 :goto_31

    .line 405
    .line 406
    :pswitch_195
    mul-int/lit8 v3, v3, 0x35

    .line 407
    .line 408
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 409
    .line 410
    .line 411
    move-result v4

    .line 412
    goto/16 :goto_31

    .line 413
    .line 414
    :pswitch_19d
    mul-int/lit8 v3, v3, 0x35

    .line 415
    .line 416
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 417
    .line 418
    .line 419
    move-result-wide v4

    .line 420
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 421
    .line 422
    .line 423
    move-result v4

    .line 424
    goto/16 :goto_31

    .line 425
    .line 426
    :pswitch_1a9
    mul-int/lit8 v3, v3, 0x35

    .line 427
    .line 428
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 429
    .line 430
    .line 431
    move-result v4

    .line 432
    goto/16 :goto_31

    .line 433
    .line 434
    :pswitch_1b1
    mul-int/lit8 v3, v3, 0x35

    .line 435
    .line 436
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 437
    .line 438
    .line 439
    move-result v4

    .line 440
    goto/16 :goto_31

    .line 441
    .line 442
    :pswitch_1b9
    mul-int/lit8 v3, v3, 0x35

    .line 443
    .line 444
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 445
    .line 446
    .line 447
    move-result v4

    .line 448
    goto/16 :goto_31

    .line 449
    .line 450
    :pswitch_1c1
    mul-int/lit8 v3, v3, 0x35

    .line 451
    .line 452
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 453
    .line 454
    .line 455
    move-result-object v4

    .line 456
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 457
    .line 458
    .line 459
    move-result v4

    .line 460
    goto/16 :goto_31

    .line 461
    .line 462
    :pswitch_1cd
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 463
    .line 464
    .line 465
    move-result-object v4

    .line 466
    if-eqz v4, :cond_184

    .line 467
    .line 468
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 469
    .line 470
    .line 471
    move-result v10

    .line 472
    goto :goto_184

    .line 473
    :pswitch_1d8
    mul-int/lit8 v3, v3, 0x35

    .line 474
    .line 475
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 476
    .line 477
    .line 478
    move-result-object v4

    .line 479
    check-cast v4, Ljava/lang/String;

    .line 480
    .line 481
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    .line 482
    .line 483
    .line 484
    move-result v4

    .line 485
    goto/16 :goto_31

    .line 486
    .line 487
    :pswitch_1e6
    mul-int/lit8 v3, v3, 0x35

    .line 488
    .line 489
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 490
    .line 491
    invoke-virtual {v4, p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 492
    .line 493
    .line 494
    move-result v4

    .line 495
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 496
    .line 497
    if-eqz v4, :cond_d8

    .line 498
    .line 499
    goto/16 :goto_d7

    .line 500
    .line 501
    :pswitch_1f4
    mul-int/lit8 v3, v3, 0x35

    .line 502
    .line 503
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 504
    .line 505
    .line 506
    move-result v4

    .line 507
    goto/16 :goto_31

    .line 508
    .line 509
    :pswitch_1fc
    mul-int/lit8 v3, v3, 0x35

    .line 510
    .line 511
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 512
    .line 513
    .line 514
    move-result-wide v4

    .line 515
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 516
    .line 517
    .line 518
    move-result v4

    .line 519
    goto/16 :goto_31

    .line 520
    .line 521
    :pswitch_208
    mul-int/lit8 v3, v3, 0x35

    .line 522
    .line 523
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 524
    .line 525
    .line 526
    move-result v4

    .line 527
    goto/16 :goto_31

    .line 528
    .line 529
    :pswitch_210
    mul-int/lit8 v3, v3, 0x35

    .line 530
    .line 531
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 532
    .line 533
    .line 534
    move-result-wide v4

    .line 535
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 536
    .line 537
    .line 538
    move-result v4

    .line 539
    goto/16 :goto_31

    .line 540
    .line 541
    :pswitch_21c
    mul-int/lit8 v3, v3, 0x35

    .line 542
    .line 543
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 544
    .line 545
    .line 546
    move-result-wide v4

    .line 547
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 548
    .line 549
    .line 550
    move-result v4

    .line 551
    goto/16 :goto_31

    .line 552
    .line 553
    :pswitch_228
    mul-int/lit8 v3, v3, 0x35

    .line 554
    .line 555
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 556
    .line 557
    invoke-virtual {v4, p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 558
    .line 559
    .line 560
    move-result v4

    .line 561
    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    .line 562
    .line 563
    .line 564
    move-result v4

    .line 565
    goto/16 :goto_31

    .line 566
    .line 567
    :pswitch_236
    mul-int/lit8 v3, v3, 0x35

    .line 568
    .line 569
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 570
    .line 571
    invoke-virtual {v4, p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 572
    .line 573
    .line 574
    move-result-wide v4

    .line 575
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    .line 576
    .line 577
    .line 578
    move-result-wide v4

    .line 579
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->hashLong(J)I

    .line 580
    .line 581
    .line 582
    move-result v4

    .line 583
    goto/16 :goto_31

    .line 584
    .line 585
    :cond_248
    :goto_248
    add-int/lit8 v2, v2, 0x3

    .line 586
    .line 587
    goto/16 :goto_5

    .line 588
    .line 589
    :cond_24c
    mul-int/lit8 v3, v3, 0x35

    .line 590
    .line 591
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 592
    .line 593
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 594
    .line 595
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 596
    .line 597
    .line 598
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 599
    .line 600
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->hashCode()I

    .line 601
    .line 602
    .line 603
    move-result p0

    .line 604
    add-int/2addr p0, v3

    .line 605
    return p0

    .line 606
    nop

    .line 607
    :pswitch_data_25e
    .packed-switch 0x0
        :pswitch_236
        :pswitch_228
        :pswitch_21c
        :pswitch_210
        :pswitch_208
        :pswitch_1fc
        :pswitch_1f4
        :pswitch_1e6
        :pswitch_1d8
        :pswitch_1cd
        :pswitch_1c1
        :pswitch_1b9
        :pswitch_1b1
        :pswitch_1a9
        :pswitch_19d
        :pswitch_195
        :pswitch_189
        :pswitch_17a
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_16e
        :pswitch_162
        :pswitch_146
        :pswitch_12e
        :pswitch_11c
        :pswitch_10a
        :pswitch_fc
        :pswitch_ea
        :pswitch_dc
        :pswitch_c1
        :pswitch_ad
        :pswitch_9c
        :pswitch_8b
        :pswitch_7e
        :pswitch_71
        :pswitch_64
        :pswitch_53
        :pswitch_46
        :pswitch_35
        :pswitch_21
    .end packed-switch
.end method

.method public final isFieldPresent(ILjava/lang/Object;)Z
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 v1, p1, 0x2

    .line 4
    .line 5
    aget v0, v0, v1

    .line 6
    .line 7
    const v1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int v2, v0, v1

    .line 11
    .line 12
    int-to-long v2, v2

    .line 13
    const-wide/32 v4, 0xfffff

    .line 14
    .line 15
    .line 16
    cmp-long v4, v2, v4

    .line 17
    .line 18
    const/4 v5, 0x1

    .line 19
    if-nez v4, :cond_e8

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    and-int p1, p0, v1

    .line 26
    .line 27
    int-to-long v0, p1

    .line 28
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    const-wide/16 v2, 0x0

    .line 33
    .line 34
    packed-switch p0, :pswitch_data_f6

    .line 35
    .line 36
    .line 37
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 38
    .line 39
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 40
    .line 41
    .line 42
    throw p0

    .line 43
    :pswitch_2a
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    if-eqz p0, :cond_f4

    .line 48
    .line 49
    goto/16 :goto_f3

    .line 50
    .line 51
    :pswitch_32
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 52
    .line 53
    .line 54
    move-result-wide p0

    .line 55
    cmp-long p0, p0, v2

    .line 56
    .line 57
    if-eqz p0, :cond_f4

    .line 58
    .line 59
    goto/16 :goto_f3

    .line 60
    .line 61
    :pswitch_3c
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    if-eqz p0, :cond_f4

    .line 66
    .line 67
    goto/16 :goto_f3

    .line 68
    .line 69
    :pswitch_44
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 70
    .line 71
    .line 72
    move-result-wide p0

    .line 73
    cmp-long p0, p0, v2

    .line 74
    .line 75
    if-eqz p0, :cond_f4

    .line 76
    .line 77
    goto/16 :goto_f3

    .line 78
    .line 79
    :pswitch_4e
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 80
    .line 81
    .line 82
    move-result p0

    .line 83
    if-eqz p0, :cond_f4

    .line 84
    .line 85
    goto/16 :goto_f3

    .line 86
    .line 87
    :pswitch_56
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 88
    .line 89
    .line 90
    move-result p0

    .line 91
    if-eqz p0, :cond_f4

    .line 92
    .line 93
    goto/16 :goto_f3

    .line 94
    .line 95
    :pswitch_5e
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 96
    .line 97
    .line 98
    move-result p0

    .line 99
    if-eqz p0, :cond_f4

    .line 100
    .line 101
    goto/16 :goto_f3

    .line 102
    .line 103
    :pswitch_66
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 104
    .line 105
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    xor-int/2addr p0, v5

    .line 114
    return p0

    .line 115
    :pswitch_72
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    if-eqz p0, :cond_f4

    .line 120
    .line 121
    goto/16 :goto_f3

    .line 122
    .line 123
    :pswitch_7a
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    instance-of p1, p0, Ljava/lang/String;

    .line 128
    .line 129
    if-eqz p1, :cond_8a

    .line 130
    .line 131
    check-cast p0, Ljava/lang/String;

    .line 132
    .line 133
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 134
    .line 135
    .line 136
    move-result p0

    .line 137
    xor-int/2addr p0, v5

    .line 138
    return p0

    .line 139
    :cond_8a
    instance-of p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 140
    .line 141
    if-eqz p1, :cond_96

    .line 142
    .line 143
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 144
    .line 145
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    .line 146
    .line 147
    .line 148
    move-result p0

    .line 149
    xor-int/2addr p0, v5

    .line 150
    return p0

    .line 151
    :cond_96
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 152
    .line 153
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 154
    .line 155
    .line 156
    throw p0

    .line 157
    :pswitch_9c
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 158
    .line 159
    invoke-virtual {p0, p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 160
    .line 161
    .line 162
    move-result p0

    .line 163
    return p0

    .line 164
    :pswitch_a3
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 165
    .line 166
    .line 167
    move-result p0

    .line 168
    if-eqz p0, :cond_f4

    .line 169
    .line 170
    goto :goto_f3

    .line 171
    :pswitch_aa
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 172
    .line 173
    .line 174
    move-result-wide p0

    .line 175
    cmp-long p0, p0, v2

    .line 176
    .line 177
    if-eqz p0, :cond_f4

    .line 178
    .line 179
    goto :goto_f3

    .line 180
    :pswitch_b3
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 181
    .line 182
    .line 183
    move-result p0

    .line 184
    if-eqz p0, :cond_f4

    .line 185
    .line 186
    goto :goto_f3

    .line 187
    :pswitch_ba
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 188
    .line 189
    .line 190
    move-result-wide p0

    .line 191
    cmp-long p0, p0, v2

    .line 192
    .line 193
    if-eqz p0, :cond_f4

    .line 194
    .line 195
    goto :goto_f3

    .line 196
    :pswitch_c3
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 197
    .line 198
    .line 199
    move-result-wide p0

    .line 200
    cmp-long p0, p0, v2

    .line 201
    .line 202
    if-eqz p0, :cond_f4

    .line 203
    .line 204
    goto :goto_f3

    .line 205
    :pswitch_cc
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 206
    .line 207
    invoke-virtual {p0, p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 208
    .line 209
    .line 210
    move-result p0

    .line 211
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 212
    .line 213
    .line 214
    move-result p0

    .line 215
    if-eqz p0, :cond_f4

    .line 216
    .line 217
    goto :goto_f3

    .line 218
    :pswitch_d9
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 219
    .line 220
    invoke-virtual {p0, p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 221
    .line 222
    .line 223
    move-result-wide p0

    .line 224
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 225
    .line 226
    .line 227
    move-result-wide p0

    .line 228
    cmp-long p0, p0, v2

    .line 229
    .line 230
    if-eqz p0, :cond_f4

    .line 231
    .line 232
    goto :goto_f3

    .line 233
    :cond_e8
    ushr-int/lit8 p0, v0, 0x14

    .line 234
    .line 235
    shl-int p0, v5, p0

    .line 236
    .line 237
    invoke-static {p2, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 238
    .line 239
    .line 240
    move-result p1

    .line 241
    and-int/2addr p0, p1

    .line 242
    if-eqz p0, :cond_f4

    .line 243
    .line 244
    :goto_f3
    return v5

    .line 245
    :cond_f4
    const/4 p0, 0x0

    .line 246
    return p0

    .line 247
    :pswitch_data_f6
    .packed-switch 0x0
        :pswitch_d9
        :pswitch_cc
        :pswitch_c3
        :pswitch_ba
        :pswitch_b3
        :pswitch_aa
        :pswitch_a3
        :pswitch_9c
        :pswitch_7a
        :pswitch_72
        :pswitch_66
        :pswitch_5e
        :pswitch_56
        :pswitch_4e
        :pswitch_44
        :pswitch_3c
        :pswitch_32
        :pswitch_2a
    .end packed-switch
.end method

.method public final isFieldPresent(Ljava/lang/Object;IIII)Z
    .registers 7

    const v0, 0xfffff

    if-ne p3, v0, :cond_a

    .line 247
    invoke-virtual {p0, p2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result p0

    return p0

    :cond_a
    and-int p0, p4, p5

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public final isInitialized(Ljava/lang/Object;)Z
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v6, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 6
    .line 7
    const v7, 0xfffff

    .line 8
    .line 9
    .line 10
    const/4 v8, 0x0

    .line 11
    move v2, v7

    .line 12
    move v3, v8

    .line 13
    move v9, v3

    .line 14
    :goto_d
    iget v4, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->checkInitializedCount:I

    .line 15
    .line 16
    const/4 v5, 0x1

    .line 17
    if-ge v9, v4, :cond_118

    .line 18
    .line 19
    iget-object v4, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->intArray:[I

    .line 20
    .line 21
    aget v4, v4, v9

    .line 22
    .line 23
    aget v10, v6, v4

    .line 24
    .line 25
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 26
    .line 27
    .line 28
    move-result v11

    .line 29
    add-int/lit8 v12, v4, 0x2

    .line 30
    .line 31
    aget v12, v6, v12

    .line 32
    .line 33
    and-int v13, v12, v7

    .line 34
    .line 35
    ushr-int/lit8 v12, v12, 0x14

    .line 36
    .line 37
    shl-int/2addr v5, v12

    .line 38
    if-eq v13, v2, :cond_34

    .line 39
    .line 40
    if-eq v13, v7, :cond_30

    .line 41
    .line 42
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 43
    .line 44
    int-to-long v14, v13

    .line 45
    invoke-virtual {v2, v1, v14, v15}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    :cond_30
    move v2, v4

    .line 50
    move v4, v3

    .line 51
    move v3, v13

    .line 52
    goto :goto_3a

    .line 53
    :cond_34
    move/from16 v16, v3

    .line 54
    .line 55
    move v3, v2

    .line 56
    move v2, v4

    .line 57
    move/from16 v4, v16

    .line 58
    .line 59
    :goto_3a
    const/high16 v12, 0x10000000

    .line 60
    .line 61
    and-int/2addr v12, v11

    .line 62
    if-eqz v12, :cond_47

    .line 63
    .line 64
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 65
    .line 66
    .line 67
    move-result v12

    .line 68
    if-nez v12, :cond_47

    .line 69
    .line 70
    goto/16 :goto_111

    .line 71
    .line 72
    :cond_47
    invoke-static {v11}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    .line 73
    .line 74
    .line 75
    move-result v12

    .line 76
    const/16 v13, 0x9

    .line 77
    .line 78
    if-eq v12, v13, :cond_fa

    .line 79
    .line 80
    const/16 v13, 0x11

    .line 81
    .line 82
    if-eq v12, v13, :cond_fa

    .line 83
    .line 84
    const/16 v5, 0x1b

    .line 85
    .line 86
    if-eq v12, v5, :cond_d1

    .line 87
    .line 88
    const/16 v5, 0x3c

    .line 89
    .line 90
    if-eq v12, v5, :cond_b9

    .line 91
    .line 92
    const/16 v5, 0x44

    .line 93
    .line 94
    if-eq v12, v5, :cond_b9

    .line 95
    .line 96
    const/16 v5, 0x31

    .line 97
    .line 98
    if-eq v12, v5, :cond_d1

    .line 99
    .line 100
    const/16 v5, 0x32

    .line 101
    .line 102
    if-eq v12, v5, :cond_69

    .line 103
    .line 104
    goto/16 :goto_112

    .line 105
    .line 106
    :cond_69
    iget-object v5, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 107
    .line 108
    and-int v10, v11, v7

    .line 109
    .line 110
    int-to-long v10, v10

    .line 111
    invoke-static {v1, v10, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v10

    .line 115
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 116
    .line 117
    .line 118
    check-cast v10, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 119
    .line 120
    invoke-virtual {v10}, Ljava/util/AbstractMap;->isEmpty()Z

    .line 121
    .line 122
    .line 123
    move-result v5

    .line 124
    if-eqz v5, :cond_7f

    .line 125
    .line 126
    goto/16 :goto_112

    .line 127
    .line 128
    :cond_7f
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v2

    .line 132
    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 133
    .line 134
    iget-object v2, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->metadata:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;

    .line 135
    .line 136
    iget-object v2, v2, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 137
    .line 138
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->getJavaType()Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$JavaType;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$JavaType;->MESSAGE:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$JavaType;

    .line 143
    .line 144
    if-eq v2, v5, :cond_93

    .line 145
    .line 146
    goto/16 :goto_112

    .line 147
    .line 148
    :cond_93
    invoke-virtual {v10}, Ljava/util/AbstractMap;->values()Ljava/util/Collection;

    .line 149
    .line 150
    .line 151
    move-result-object v2

    .line 152
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 153
    .line 154
    .line 155
    move-result-object v2

    .line 156
    const/4 v5, 0x0

    .line 157
    :cond_9c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 158
    .line 159
    .line 160
    move-result v10

    .line 161
    if-eqz v10, :cond_112

    .line 162
    .line 163
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v10

    .line 167
    if-nez v5, :cond_b2

    .line 168
    .line 169
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 170
    .line 171
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 172
    .line 173
    .line 174
    move-result-object v11

    .line 175
    invoke-virtual {v5, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 176
    .line 177
    .line 178
    move-result-object v5

    .line 179
    :cond_b2
    invoke-interface {v5, v10}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result v10

    .line 183
    if-nez v10, :cond_9c

    .line 184
    .line 185
    goto :goto_111

    .line 186
    :cond_b9
    invoke-virtual {v0, v1, v10, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 187
    .line 188
    .line 189
    move-result v5

    .line 190
    if-eqz v5, :cond_112

    .line 191
    .line 192
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 193
    .line 194
    .line 195
    move-result-object v2

    .line 196
    and-int v5, v11, v7

    .line 197
    .line 198
    int-to-long v10, v5

    .line 199
    invoke-static {v1, v10, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v5

    .line 203
    invoke-interface {v2, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    move-result v2

    .line 207
    if-nez v2, :cond_112

    .line 208
    .line 209
    goto :goto_111

    .line 210
    :cond_d1
    and-int v5, v11, v7

    .line 211
    .line 212
    int-to-long v10, v5

    .line 213
    invoke-static {v1, v10, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    check-cast v5, Ljava/util/List;

    .line 218
    .line 219
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 220
    .line 221
    .line 222
    move-result v10

    .line 223
    if-eqz v10, :cond_e1

    .line 224
    .line 225
    goto :goto_112

    .line 226
    :cond_e1
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 227
    .line 228
    .line 229
    move-result-object v2

    .line 230
    move v10, v8

    .line 231
    :goto_e6
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 232
    .line 233
    .line 234
    move-result v11

    .line 235
    if-ge v10, v11, :cond_112

    .line 236
    .line 237
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object v11

    .line 241
    invoke-interface {v2, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 242
    .line 243
    .line 244
    move-result v11

    .line 245
    if-nez v11, :cond_f7

    .line 246
    .line 247
    goto :goto_111

    .line 248
    :cond_f7
    add-int/lit8 v10, v10, 0x1

    .line 249
    .line 250
    goto :goto_e6

    .line 251
    :cond_fa
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 252
    .line 253
    .line 254
    move-result v5

    .line 255
    if-eqz v5, :cond_112

    .line 256
    .line 257
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 258
    .line 259
    .line 260
    move-result-object v2

    .line 261
    and-int v5, v11, v7

    .line 262
    .line 263
    int-to-long v10, v5

    .line 264
    invoke-static {v1, v10, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v5

    .line 268
    invoke-interface {v2, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    .line 269
    .line 270
    .line 271
    move-result v2

    .line 272
    if-nez v2, :cond_112

    .line 273
    .line 274
    :goto_111
    return v8

    .line 275
    :cond_112
    :goto_112
    add-int/lit8 v9, v9, 0x1

    .line 276
    .line 277
    move v2, v3

    .line 278
    move v3, v4

    .line 279
    goto/16 :goto_d

    .line 280
    .line 281
    :cond_118
    return v5
.end method

.method public final isOneofPresent(Ljava/lang/Object;II)Z
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p3, p3, 0x2

    .line 4
    .line 5
    aget p0, p0, p3

    .line 6
    .line 7
    const p3, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p3

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    if-ne p0, p2, :cond_13

    .line 17
    .line 18
    const/4 p0, 0x1

    .line 19
    return p0

    .line 20
    :cond_13
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final makeImmutable(Ljava/lang/Object;)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_a

    .line 8
    .line 9
    goto/16 :goto_a6

    .line 10
    .line 11
    :cond_a
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    if-eqz v1, :cond_1d

    .line 15
    .line 16
    move-object v1, p1

    .line 17
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 18
    .line 19
    const v3, 0x7fffffff

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->setMemoizedSerializedSize(I)V

    .line 23
    .line 24
    .line 25
    iput v2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->memoizedHashCode:I

    .line 26
    .line 27
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 28
    .line 29
    .line 30
    :cond_1d
    array-length v1, v0

    .line 31
    move v3, v2

    .line 32
    :goto_1f
    if-ge v3, v1, :cond_95

    .line 33
    .line 34
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    const v5, 0xfffff

    .line 39
    .line 40
    .line 41
    and-int/2addr v5, v4

    .line 42
    int-to-long v5, v5

    .line 43
    invoke-static {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    const/16 v7, 0x9

    .line 48
    .line 49
    if-eq v4, v7, :cond_7f

    .line 50
    .line 51
    const/16 v7, 0x3c

    .line 52
    .line 53
    if-eq v4, v7, :cond_69

    .line 54
    .line 55
    const/16 v7, 0x44

    .line 56
    .line 57
    if-eq v4, v7, :cond_69

    .line 58
    .line 59
    packed-switch v4, :pswitch_data_a8

    .line 60
    .line 61
    .line 62
    goto :goto_92

    .line 63
    :pswitch_3e
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 64
    .line 65
    invoke-virtual {v4, p1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v7

    .line 69
    if-eqz v7, :cond_92

    .line 70
    .line 71
    iget-object v8, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 72
    .line 73
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    move-object v8, v7

    .line 77
    check-cast v8, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 78
    .line 79
    invoke-virtual {v8}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->makeImmutable()V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4, p1, v5, v6, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    goto :goto_92

    .line 86
    :pswitch_55
    iget-object v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    .line 87
    .line 88
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    invoke-static {p1, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    check-cast v4, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 96
    .line 97
    check-cast v4, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;

    .line 98
    .line 99
    iget-boolean v5, v4, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    .line 100
    .line 101
    if-eqz v5, :cond_92

    .line 102
    .line 103
    iput-boolean v2, v4, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    .line 104
    .line 105
    goto :goto_92

    .line 106
    :cond_69
    aget v4, v0, v3

    .line 107
    .line 108
    invoke-virtual {p0, p1, v4, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    if-eqz v4, :cond_92

    .line 113
    .line 114
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 119
    .line 120
    invoke-virtual {v7, p1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v5

    .line 124
    invoke-interface {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    goto :goto_92

    .line 128
    :cond_7f
    :pswitch_7f
    invoke-virtual {p0, v3, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    if-eqz v4, :cond_92

    .line 133
    .line 134
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 135
    .line 136
    .line 137
    move-result-object v4

    .line 138
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 139
    .line 140
    invoke-virtual {v7, p1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v5

    .line 144
    invoke-interface {v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 145
    .line 146
    .line 147
    :cond_92
    :goto_92
    add-int/lit8 v3, v3, 0x3

    .line 148
    .line 149
    goto :goto_1f

    .line 150
    :cond_95
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 151
    .line 152
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 153
    .line 154
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 155
    .line 156
    .line 157
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 158
    .line 159
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 160
    .line 161
    iget-boolean p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 162
    .line 163
    if-eqz p1, :cond_a6

    .line 164
    .line 165
    iput-boolean v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 166
    .line 167
    :cond_a6
    :goto_a6
    return-void

    .line 168
    nop

    .line 169
    :pswitch_data_a8
    .packed-switch 0x11
        :pswitch_7f
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_55
        :pswitch_3e
    .end packed-switch
.end method

.method public final mergeFrom(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    .line 1
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 3
    iget-object v8, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 4
    iget-object v9, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->intArray:[I

    iget v10, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    iget v11, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->checkInitializedCount:I

    iget-object v12, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    const/4 v0, 0x0

    move-object v13, v0

    .line 5
    :goto_1a
    :try_start_1a
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->getFieldNumber()I

    move-result v0

    .line 6
    iget v3, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->minFieldNumber:I

    const/4 v14, 0x0

    if-lt v0, v3, :cond_2c

    iget v3, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt v0, v3, :cond_2c

    .line 7
    invoke-virtual {v1, v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v3
    :try_end_2b
    .catchall {:try_start_1a .. :try_end_2b} :catchall_57

    goto :goto_2d

    :cond_2c
    const/4 v3, -0x1

    :goto_2d
    if-gez v3, :cond_71

    const v3, 0x7fffffff

    if-ne v0, v3, :cond_4c

    :goto_34
    if-ge v11, v10, :cond_3e

    .line 8
    aget v0, v9, v11

    .line 9
    invoke-virtual {v1, v0, v2, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_34

    :cond_3e
    if-eqz v13, :cond_6e9

    .line 10
    check-cast v8, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    :goto_45
    move-object v0, v2

    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    iput-object v13, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    goto/16 :goto_6e9

    .line 12
    :cond_4c
    :try_start_4c
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v13, :cond_5d

    .line 13
    invoke-virtual {v8, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    move-result-object v0

    move-object v13, v0

    goto :goto_5d

    :catchall_57
    move-exception v0

    :goto_58
    move-object v6, v1

    :goto_59
    move/from16 v17, v11

    goto/16 :goto_6f4

    .line 14
    :cond_5d
    :goto_5d
    invoke-virtual {v8, v14, v4, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z

    move-result v0
    :try_end_61
    .catchall {:try_start_4c .. :try_end_61} :catchall_57

    if-eqz v0, :cond_64

    goto :goto_1a

    :cond_64
    :goto_64
    if-ge v11, v10, :cond_6e

    .line 15
    aget v0, v9, v11

    .line 16
    invoke-virtual {v1, v0, v2, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_64

    :cond_6e
    if-eqz v13, :cond_6e9

    :goto_70
    goto :goto_45

    .line 17
    :cond_71
    :try_start_71
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v6
    :try_end_75
    .catchall {:try_start_71 .. :try_end_75} :catchall_57

    .line 18
    :try_start_75
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    move-result v7

    const/4 v15, 0x1

    packed-switch v7, :pswitch_data_70e

    if-nez v13, :cond_8c

    .line 19
    invoke-virtual {v8, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    move-result-object v13

    goto :goto_8c

    :catch_84
    :goto_84
    move-object v6, v1

    move-object v14, v4

    :catch_86
    :goto_86
    move/from16 v17, v11

    move-object/from16 v18, v12

    goto/16 :goto_6c8

    .line 20
    :cond_8c
    :goto_8c
    invoke-virtual {v8, v14, v4, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z

    move-result v0
    :try_end_90
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_75 .. :try_end_90} :catch_84
    .catchall {:try_start_75 .. :try_end_90} :catchall_57

    if-nez v0, :cond_b3

    :goto_92
    if-ge v11, v10, :cond_9c

    .line 21
    aget v0, v9, v11

    .line 22
    invoke-virtual {v1, v0, v2, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_92

    :cond_9c
    if-eqz v13, :cond_6e9

    goto :goto_70

    .line 23
    :pswitch_9f
    :try_start_9f
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 24
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v7

    const/4 v15, 0x3

    .line 25
    invoke-virtual {v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 26
    invoke-virtual {v4, v6, v7, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 27
    invoke-virtual {v1, v2, v0, v3, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    :cond_b3
    :goto_b3
    move-object v6, v1

    move-object v14, v4

    :goto_b5
    move/from16 v17, v11

    move-object/from16 v18, v12

    goto/16 :goto_6ea

    .line 28
    :pswitch_bb
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    .line 29
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 30
    iget-object v15, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v15

    .line 31
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    .line 32
    invoke-static {v2, v6, v7, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 33
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_b3

    .line 34
    :pswitch_d3
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    .line 35
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 36
    iget-object v15, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt32()I

    move-result v15

    .line 37
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 38
    invoke-static {v2, v6, v7, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 39
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_b3

    .line 40
    :pswitch_eb
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    .line 41
    invoke-virtual {v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 42
    iget-object v15, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v15

    .line 43
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    .line 44
    invoke-static {v2, v6, v7, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 45
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_b3

    .line 46
    :pswitch_103
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v15, 0x5

    .line 47
    invoke-virtual {v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 48
    iget-object v15, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed32()I

    move-result v15

    .line 49
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 50
    invoke-static {v2, v6, v7, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 51
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_b3

    .line 52
    :pswitch_11c
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 53
    iget-object v7, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v7}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readEnum()I

    move-result v7

    .line 54
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 55
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v14

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v14, v15, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 56
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 57
    :pswitch_138
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v14, 0x0

    .line 58
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 59
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    move-result v14

    .line 60
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 61
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 62
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 63
    :pswitch_152
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    move-result-object v14

    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 64
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 65
    :pswitch_162
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 66
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v7

    const/4 v14, 0x2

    .line 67
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 68
    invoke-virtual {v4, v6, v7, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 69
    invoke-virtual {v1, v2, v0, v3, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    goto/16 :goto_b3

    .line 70
    :pswitch_178
    invoke-virtual {v1, v6, v4, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->readString(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V

    .line 71
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 72
    :pswitch_180
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v14, 0x0

    .line 73
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 74
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBool()Z

    move-result v14

    .line 75
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    .line 76
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 77
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 78
    :pswitch_19a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v15, 0x5

    .line 79
    invoke-virtual {v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 80
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    move-result v14

    .line 81
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 82
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 83
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 84
    :pswitch_1b4
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    .line 85
    invoke-virtual {v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 86
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v14

    .line 87
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    .line 88
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 89
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 90
    :pswitch_1cd
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v14, 0x0

    .line 91
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 92
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt32()I

    move-result v14

    .line 93
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 94
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 95
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 96
    :pswitch_1e7
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v14, 0x0

    .line 97
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 98
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v14

    .line 99
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    .line 100
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 101
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 102
    :pswitch_201
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v14, 0x0

    .line 103
    invoke-virtual {v4, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 104
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v14

    .line 105
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    .line 106
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 107
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 108
    :pswitch_21b
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    const/4 v15, 0x5

    .line 109
    invoke-virtual {v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 110
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFloat()F

    move-result v14

    .line 111
    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    .line 112
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 113
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_b3

    .line 114
    :pswitch_235
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    .line 115
    invoke-virtual {v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 116
    iget-object v14, v4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v14

    .line 117
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    .line 118
    invoke-static {v2, v6, v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 119
    invoke-virtual {v1, v2, v0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V
    :try_end_24c
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_9f .. :try_end_24c} :catch_84
    .catchall {:try_start_9f .. :try_end_24c} :catchall_57

    goto/16 :goto_b3

    .line 120
    :pswitch_24e
    :try_start_24e
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v6, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mergeMap(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;)V

    move-object/from16 v2, p1

    move-object/from16 v14, p2

    move-object v6, v1

    goto/16 :goto_b5

    :catchall_25e
    move-exception v0

    move-object/from16 v2, p1

    goto/16 :goto_58

    :catch_263
    move-object/from16 v2, p1

    move-object/from16 v14, p2

    :goto_267
    move-object v6, v1

    goto/16 :goto_86

    :pswitch_26a
    move v7, v3

    .line 121
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 122
    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v6
    :try_end_273
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_24e .. :try_end_273} :catch_263
    .catchall {:try_start_24e .. :try_end_273} :catchall_25e

    move-object/from16 v2, p1

    move-object/from16 v5, p2

    move-object/from16 v7, p3

    .line 123
    :try_start_279
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->readGroupList(Ljava/lang/Object;JLcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    :try_end_27c
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_279 .. :try_end_27c} :catch_27f
    .catchall {:try_start_279 .. :try_end_27c} :catchall_57

    move-object v4, v5

    goto/16 :goto_b3

    :catch_27f
    move-object v6, v1

    move-object v14, v5

    goto/16 :goto_86

    .line 124
    :pswitch_283
    :try_start_283
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 125
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 126
    :pswitch_293
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 127
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 128
    :pswitch_2a3
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 129
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSFixed64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 130
    :pswitch_2b3
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 131
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSFixed32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    :pswitch_2c3
    move v7, v3

    .line 132
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v3

    .line 133
    invoke-virtual {v4, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readEnumList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    .line 134
    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 135
    invoke-static {v2, v0, v3, v13, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    goto/16 :goto_b3

    .line 136
    :pswitch_2da
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 137
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readUInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 138
    :pswitch_2ea
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 139
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBoolList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 140
    :pswitch_2fa
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 141
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readFixed32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 142
    :pswitch_30a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 143
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readFixed64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 144
    :pswitch_31a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 145
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 146
    :pswitch_32a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 147
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readUInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 148
    :pswitch_33a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 149
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 150
    :pswitch_34a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 151
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readFloatList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 152
    :pswitch_35a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 153
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readDoubleList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 154
    :pswitch_36a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 155
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 156
    :pswitch_37a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 157
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 158
    :pswitch_38a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 159
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSFixed64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 160
    :pswitch_39a
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 161
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readSFixed32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    :pswitch_3aa
    move v7, v3

    .line 162
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v3

    .line 163
    invoke-virtual {v4, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readEnumList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    .line 164
    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 165
    invoke-static {v2, v0, v3, v13, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    goto/16 :goto_b3

    .line 166
    :pswitch_3c1
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 167
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readUInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b3

    .line 168
    :pswitch_3d1
    invoke-static {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v0

    .line 169
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBytesList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    :try_end_3df
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_283 .. :try_end_3df} :catch_84
    .catchall {:try_start_283 .. :try_end_3df} :catchall_57

    goto/16 :goto_b3

    :pswitch_3e1
    move v7, v3

    .line 170
    :try_start_3e2
    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v5
    :try_end_3e6
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3e2 .. :try_end_3e6} :catch_3f5
    .catchall {:try_start_3e2 .. :try_end_3e6} :catchall_57

    move v3, v6

    move-object/from16 v6, p3

    .line 171
    :try_start_3e9
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->readMessageList(Ljava/lang/Object;ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    :try_end_3ec
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3e9 .. :try_end_3ec} :catch_3f1
    .catchall {:try_start_3e9 .. :try_end_3ec} :catchall_57

    move-object v14, v4

    move-object v0, v6

    move-object v6, v1

    goto/16 :goto_b5

    :catch_3f1
    move-object v14, v4

    move-object v0, v6

    goto/16 :goto_267

    :catch_3f5
    move-object/from16 v0, p3

    goto/16 :goto_84

    :pswitch_3f9
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 172
    :try_start_3fd
    invoke-virtual {v6, v3, v14, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->readStringList(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V

    goto/16 :goto_b5

    :catchall_402
    move-exception v0

    goto/16 :goto_59

    :pswitch_405
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 173
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 174
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBoolList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_419
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 175
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 176
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readFixed32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_42d
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 177
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 178
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readFixed64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_441
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 179
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 180
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_455
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 181
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 182
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readUInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_469
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 183
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 184
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_47d
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 185
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 186
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readFloatList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_491
    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 187
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 188
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readDoubleList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V

    goto/16 :goto_b5

    :pswitch_4a5
    move-object v6, v1

    move v7, v3

    move-object v14, v4

    move-object v0, v5

    .line 189
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 190
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v3

    const/4 v15, 0x3

    .line 191
    invoke-virtual {v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 192
    invoke-virtual {v14, v1, v3, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 193
    invoke-virtual {v6, v7, v2, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_b5

    :pswitch_4bf
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move-object v6, v1

    .line 194
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v1, 0x0

    .line 195
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 196
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;
    :try_end_4ce
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_3fd .. :try_end_4ce} :catch_86
    .catchall {:try_start_3fd .. :try_end_4ce} :catchall_402

    move/from16 v17, v11

    move-object/from16 v18, v12

    :try_start_4d2
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v11

    .line 197
    invoke-static {v2, v3, v4, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 198
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :catchall_4de
    move-exception v0

    goto/16 :goto_6f4

    :pswitch_4e1
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 199
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v1, 0x0

    .line 200
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 201
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt32()I

    move-result v1

    .line 202
    invoke-static {v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 203
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_500
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 204
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 205
    invoke-virtual {v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 206
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v11

    .line 207
    invoke-static {v2, v3, v4, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 208
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_51e
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 209
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v15, 0x5

    .line 210
    invoke-virtual {v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 211
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed32()I

    move-result v1

    .line 212
    invoke-static {v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 213
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_53d
    move v7, v3

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    move v1, v14

    move-object v14, v4

    .line 214
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 215
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readEnum()I

    move-result v1

    .line 216
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 217
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-static {v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 218
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_55f
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 219
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v1, 0x0

    .line 220
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 221
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    move-result v1

    .line 222
    invoke-static {v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 223
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_57e
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 224
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-virtual {v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    move-result-object v1

    invoke-static {v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 225
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_597
    move-object v6, v1

    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move/from16 v17, v11

    move-object/from16 v18, v12

    .line 226
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 227
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v3

    const/4 v4, 0x2

    .line 228
    invoke-virtual {v14, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 229
    invoke-virtual {v14, v1, v3, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 230
    invoke-virtual {v6, v7, v2, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_5b5
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 231
    invoke-virtual {v6, v3, v14, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->readString(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V

    .line 232
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_5c6
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 233
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v1, 0x0

    .line 234
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 235
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBool()Z

    move-result v1

    .line 236
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v5, v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putBoolean(Ljava/lang/Object;JZ)V

    .line 237
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_5e7
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 238
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v15, 0x5

    .line 239
    invoke-virtual {v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 240
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    move-result v1

    .line 241
    invoke-static {v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 242
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_606
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 243
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 244
    invoke-virtual {v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 245
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v11

    .line 246
    invoke-static {v2, v3, v4, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 247
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_624
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 248
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v1, 0x0

    .line 249
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 250
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt32()I

    move-result v1

    .line 251
    invoke-static {v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 252
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_643
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 253
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v1, 0x0

    .line 254
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 255
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v11

    .line 256
    invoke-static {v2, v3, v4, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 257
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_662
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 258
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v1, 0x0

    .line 259
    invoke-virtual {v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 260
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v11

    .line 261
    invoke-static {v2, v3, v4, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 262
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_6ea

    :pswitch_681
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 263
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    const/4 v15, 0x5

    .line 264
    invoke-virtual {v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 265
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFloat()F

    move-result v1

    .line 266
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v5, v2, v3, v4, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putFloat(Ljava/lang/Object;JF)V

    .line 267
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto :goto_6ea

    :pswitch_6a1
    move v7, v3

    move-object v14, v4

    move-object v0, v5

    move v3, v6

    move/from16 v17, v11

    move-object/from16 v18, v12

    move-object v6, v1

    .line 268
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 269
    invoke-virtual {v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 270
    iget-object v1, v14, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v11

    .line 271
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;
    :try_end_6b9
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_4d2 .. :try_end_6b9} :catch_6c8
    .catchall {:try_start_4d2 .. :try_end_6b9} :catchall_4de

    move-object v1, v2

    move-wide v2, v3

    move-wide v4, v11

    :try_start_6bc
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putDouble(Ljava/lang/Object;JD)V
    :try_end_6bf
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_6bc .. :try_end_6bf} :catch_6c7
    .catchall {:try_start_6bc .. :try_end_6bf} :catchall_6c4

    move-object v2, v1

    .line 272
    :try_start_6c0
    invoke-virtual {v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V
    :try_end_6c3
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_6c0 .. :try_end_6c3} :catch_6c8
    .catchall {:try_start_6c0 .. :try_end_6c3} :catchall_4de

    goto :goto_6ea

    :catchall_6c4
    move-exception v0

    move-object v2, v1

    goto :goto_6f4

    :catch_6c7
    move-object v2, v1

    .line 273
    :catch_6c8
    :goto_6c8
    :try_start_6c8
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v13, :cond_6d2

    .line 274
    invoke-virtual {v8, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    move-result-object v0

    move-object v13, v0

    :cond_6d2
    const/4 v1, 0x0

    .line 275
    invoke-virtual {v8, v1, v14, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)Z

    move-result v0
    :try_end_6d7
    .catchall {:try_start_6c8 .. :try_end_6d7} :catchall_4de

    if-nez v0, :cond_6ea

    move/from16 v11, v17

    :goto_6db
    if-ge v11, v10, :cond_6e5

    .line 276
    aget v0, v9, v11

    .line 277
    invoke-virtual {v6, v0, v2, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_6db

    :cond_6e5
    if-eqz v13, :cond_6e9

    goto/16 :goto_70

    :cond_6e9
    :goto_6e9
    return-void

    :cond_6ea
    :goto_6ea
    move-object/from16 v5, p3

    move-object v1, v6

    move-object v4, v14

    move/from16 v11, v17

    move-object/from16 v12, v18

    goto/16 :goto_1a

    :goto_6f4
    move/from16 v11, v17

    :goto_6f6
    if-ge v11, v10, :cond_700

    .line 278
    aget v1, v9, v11

    .line 279
    invoke-virtual {v6, v1, v2, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_6f6

    :cond_700
    if-eqz v13, :cond_70c

    .line 280
    check-cast v8, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 281
    move-object v1, v2

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    iput-object v13, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 282
    :cond_70c
    throw v0

    nop

    :pswitch_data_70e
    .packed-switch 0x0
        :pswitch_6a1
        :pswitch_681
        :pswitch_662
        :pswitch_643
        :pswitch_624
        :pswitch_606
        :pswitch_5e7
        :pswitch_5c6
        :pswitch_5b5
        :pswitch_597
        :pswitch_57e
        :pswitch_55f
        :pswitch_53d
        :pswitch_51e
        :pswitch_500
        :pswitch_4e1
        :pswitch_4bf
        :pswitch_4a5
        :pswitch_491
        :pswitch_47d
        :pswitch_469
        :pswitch_455
        :pswitch_441
        :pswitch_42d
        :pswitch_419
        :pswitch_405
        :pswitch_3f9
        :pswitch_3e1
        :pswitch_3d1
        :pswitch_3c1
        :pswitch_3aa
        :pswitch_39a
        :pswitch_38a
        :pswitch_37a
        :pswitch_36a
        :pswitch_35a
        :pswitch_34a
        :pswitch_33a
        :pswitch_32a
        :pswitch_31a
        :pswitch_30a
        :pswitch_2fa
        :pswitch_2ea
        :pswitch_2da
        :pswitch_2c3
        :pswitch_2b3
        :pswitch_2a3
        :pswitch_293
        :pswitch_283
        :pswitch_26a
        :pswitch_24e
        :pswitch_235
        :pswitch_21b
        :pswitch_201
        :pswitch_1e7
        :pswitch_1cd
        :pswitch_1b4
        :pswitch_19a
        :pswitch_180
        :pswitch_178
        :pswitch_162
        :pswitch_152
        :pswitch_138
        :pswitch_11c
        :pswitch_103
        :pswitch_eb
        :pswitch_d3
        :pswitch_bb
        :pswitch_9f
    .end packed-switch
.end method

.method public final mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 13

    .line 283
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 284
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    .line 285
    :goto_9
    array-length v2, v0

    if-ge v1, v2, :cond_1c8

    .line 286
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    int-to-long v6, v3

    .line 287
    aget v3, v0, v1

    .line 288
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    move-result v2

    packed-switch v2, :pswitch_data_1d0

    goto :goto_22

    .line 289
    :pswitch_1f
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mergeOneofMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    :cond_22
    :goto_22
    move-object v5, p1

    goto/16 :goto_1c3

    .line 290
    :pswitch_25
    invoke-virtual {p0, p2, v3, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 291
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 292
    invoke-virtual {p0, p1, v3, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_22

    .line 293
    :pswitch_36
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mergeOneofMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    .line 294
    :pswitch_3a
    invoke-virtual {p0, p2, v3, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 295
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 296
    invoke-virtual {p0, p1, v3, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto :goto_22

    .line 297
    :pswitch_4b
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    sget-object v3, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 298
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 299
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    move-result-object v2

    .line 300
    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_22

    .line 301
    :pswitch_62
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 302
    invoke-static {p1, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 303
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 304
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    .line 305
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-lez v4, :cond_8e

    if-lez v5, :cond_8e

    .line 306
    move-object v8, v2

    check-cast v8, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;

    .line 307
    iget-boolean v8, v8, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    if-nez v8, :cond_8b

    add-int/2addr v5, v4

    .line 308
    invoke-interface {v2, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v2

    .line 309
    :cond_8b
    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_8e
    if-lez v4, :cond_91

    move-object v3, v2

    .line 310
    :cond_91
    invoke-static {p1, v6, v7, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_22

    .line 311
    :pswitch_95
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mergeMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_22

    .line 312
    :pswitch_99
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 313
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 314
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 315
    :pswitch_ab
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 316
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 317
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 318
    :pswitch_bd
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 319
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 320
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 321
    :pswitch_cf
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 322
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 323
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 324
    :pswitch_e1
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 325
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 326
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 327
    :pswitch_f3
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 328
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 329
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 330
    :pswitch_105
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 331
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 332
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 333
    :pswitch_117
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mergeMessage(ILjava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_22

    .line 334
    :pswitch_11c
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 335
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 336
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 337
    :pswitch_12e
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 338
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v2, p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    move-result v3

    .line 339
    invoke-virtual {v2, p1, v6, v7, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putBoolean(Ljava/lang/Object;JZ)V

    .line 340
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 341
    :pswitch_142
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 342
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 343
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 344
    :pswitch_154
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 345
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 346
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 347
    :pswitch_166
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 348
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p1, v6, v7, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 349
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 350
    :pswitch_178
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 351
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 352
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 353
    :pswitch_18a
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 354
    invoke-static {p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p1, v6, v7, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 355
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 356
    :pswitch_19c
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 357
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v2, p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    move-result v3

    .line 358
    invoke-virtual {v2, p1, v6, v7, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putFloat(Ljava/lang/Object;JF)V

    .line 359
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    goto/16 :goto_22

    .line 360
    :pswitch_1b0
    invoke-virtual {p0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 361
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v4, p2, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v8

    move-object v5, p1

    .line 362
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putDouble(Ljava/lang/Object;JD)V

    .line 363
    invoke-virtual {p0, v1, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    :goto_1c3
    add-int/lit8 v1, v1, 0x3

    move-object p1, v5

    goto/16 :goto_9

    :cond_1c8
    move-object v5, p1

    .line 364
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    invoke-static {p0, v5, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_1d0
    .packed-switch 0x0
        :pswitch_1b0
        :pswitch_19c
        :pswitch_18a
        :pswitch_178
        :pswitch_166
        :pswitch_154
        :pswitch_142
        :pswitch_12e
        :pswitch_11c
        :pswitch_117
        :pswitch_105
        :pswitch_f3
        :pswitch_e1
        :pswitch_cf
        :pswitch_bd
        :pswitch_ab
        :pswitch_99
        :pswitch_95
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_62
        :pswitch_4b
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_36
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_1f
    .end packed-switch
.end method

.method public final mergeFrom(Ljava/lang/Object;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)V
    .registers 13

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 365
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    return-void
.end method

.method public final mergeMap(Ljava/lang/Object;ILjava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;)V
    .registers 13

    .line 1
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const v0, 0xfffff

    .line 6
    .line 7
    .line 8
    and-int/2addr p2, v0

    .line 9
    int-to-long v0, p2

    .line 10
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 15
    .line 16
    if-nez p2, :cond_1e

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    sget-object p2, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 22
    .line 23
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    invoke-static {p1, v0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    goto :goto_37

    .line 31
    :cond_1e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    move-object v2, p2

    .line 35
    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 36
    .line 37
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->isMutable()Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-nez v2, :cond_37

    .line 42
    .line 43
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 44
    .line 45
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    invoke-static {v2, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 50
    .line 51
    .line 52
    invoke-static {p1, v0, v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    move-object p2, v2

    .line 56
    :cond_37
    :goto_37
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 60
    .line 61
    check-cast p3, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 62
    .line 63
    iget-object p0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->metadata:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;

    .line 64
    .line 65
    const-string p1, "Unable to parse map entry."

    .line 66
    .line 67
    const/4 p3, 0x2

    .line 68
    invoke-virtual {p5, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 69
    .line 70
    .line 71
    iget-object v0, p5, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 72
    .line 73
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->pushLimit(I)I

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 82
    .line 83
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 84
    .line 85
    move-object v4, v3

    .line 86
    :goto_55
    :try_start_55
    invoke-virtual {p5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->getFieldNumber()I

    .line 87
    .line 88
    .line 89
    move-result v5

    .line 90
    const v6, 0x7fffffff

    .line 91
    .line 92
    .line 93
    if-eq v5, v6, :cond_9b

    .line 94
    .line 95
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 96
    .line 97
    .line 98
    move-result v6
    :try_end_62
    .catchall {:try_start_55 .. :try_end_62} :catchall_77

    .line 99
    if-eqz v6, :cond_65

    .line 100
    .line 101
    goto :goto_9b

    .line 102
    :cond_65
    const/4 v6, 0x1

    .line 103
    if-eq v5, v6, :cond_86

    .line 104
    .line 105
    if-eq v5, p3, :cond_7b

    .line 106
    .line 107
    :try_start_6a
    invoke-virtual {p5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->skipField()Z

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    if-eqz v5, :cond_71

    .line 112
    .line 113
    goto :goto_55

    .line 114
    :cond_71
    new-instance v5, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 115
    .line 116
    invoke-direct {v5, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    throw v5

    .line 120
    :catchall_77
    move-exception p0

    .line 121
    goto :goto_a2

    .line 122
    :catch_79
    move-exception v5

    .line 123
    goto :goto_8e

    .line 124
    :cond_7b
    iget-object v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 125
    .line 126
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    move-result-object v6

    .line 130
    invoke-virtual {p5, v5, v6, p4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readField(Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    goto :goto_55

    .line 135
    :cond_86
    iget-object v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->keyType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 136
    .line 137
    const/4 v6, 0x0

    .line 138
    invoke-virtual {p5, v5, v6, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readField(Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v2
    :try_end_8d
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_6a .. :try_end_8d} :catch_79
    .catchall {:try_start_6a .. :try_end_8d} :catchall_77

    .line 142
    goto :goto_55

    .line 143
    :goto_8e
    :try_start_8e
    invoke-virtual {p5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->skipField()Z

    .line 144
    .line 145
    .line 146
    move-result v6

    .line 147
    if-eqz v6, :cond_95

    .line 148
    .line 149
    goto :goto_55

    .line 150
    :cond_95
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 151
    .line 152
    invoke-direct {p0, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;)V

    .line 153
    .line 154
    .line 155
    throw p0

    .line 156
    :cond_9b
    :goto_9b
    invoke-virtual {p2, v2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9e
    .catchall {:try_start_8e .. :try_end_9e} :catchall_77

    .line 157
    .line 158
    .line 159
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->popLimit(I)V

    .line 160
    .line 161
    .line 162
    return-void

    .line 163
    :goto_a2
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->popLimit(I)V

    .line 164
    .line 165
    .line 166
    throw p0
.end method

.method public final mergeMessage(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    .line 1
    invoke-virtual {p0, p1, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const v1, 0xfffff

    .line 13
    .line 14
    .line 15
    and-int/2addr v0, v1

    .line 16
    int-to-long v0, v0

    .line 17
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 18
    .line 19
    invoke-virtual {v2, p3, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    if-eqz v3, :cond_53

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 26
    .line 27
    .line 28
    move-result-object p3

    .line 29
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    if-nez v4, :cond_3a

    .line 34
    .line 35
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-nez v4, :cond_2c

    .line 40
    .line 41
    invoke-virtual {v2, p2, v0, v1, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_36

    .line 45
    :cond_2c
    invoke-interface {p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    invoke-interface {p3, v4, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2, p2, v0, v1, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :goto_36
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_3a
    invoke-virtual {v2, p2, v0, v1}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-nez p1, :cond_4f

    .line 68
    .line 69
    invoke-interface {p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {p3, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2, p2, v0, v1, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    move-object p0, p1

    .line 80
    :cond_4f
    invoke-interface {p3, p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :cond_53
    new-instance p2, Ljava/lang/IllegalStateException;

    .line 85
    .line 86
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 87
    .line 88
    aget p0, p0, p1

    .line 89
    .line 90
    new-instance p1, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string v0, "Source subfield "

    .line 93
    .line 94
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string p0, " is present but null: "

    .line 101
    .line 102
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-direct {p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    throw p2
.end method

.method public final mergeOneofMessage(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    aget v1, v0, p1

    .line 4
    .line 5
    invoke-virtual {p0, p3, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-nez v2, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const v3, 0xfffff

    .line 17
    .line 18
    .line 19
    and-int/2addr v2, v3

    .line 20
    int-to-long v2, v2

    .line 21
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 22
    .line 23
    invoke-virtual {v4, p3, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    if-eqz v5, :cond_57

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 30
    .line 31
    .line 32
    move-result-object p3

    .line 33
    invoke-virtual {p0, p2, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_3e

    .line 38
    .line 39
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-nez v0, :cond_30

    .line 44
    .line 45
    invoke-virtual {v4, p2, v2, v3, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_3a

    .line 49
    :cond_30
    invoke-interface {p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {p3, v0, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v4, p2, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    :goto_3a
    invoke-virtual {p0, p2, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_3e
    invoke-virtual {v4, p2, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p1

    .line 71
    if-nez p1, :cond_53

    .line 72
    .line 73
    invoke-interface {p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-interface {p3, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v4, p2, v2, v3, p1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    move-object p0, p1

    .line 84
    :cond_53
    invoke-interface {p3, p0, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :cond_57
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 89
    .line 90
    aget p1, v0, p1

    .line 91
    .line 92
    new-instance p2, Ljava/lang/StringBuilder;

    .line 93
    .line 94
    const-string v0, "Source subfield "

    .line 95
    .line 96
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    const-string p1, " is present but null: "

    .line 103
    .line 104
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw p0
.end method

.method public final mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const v2, 0xfffff

    .line 10
    .line 11
    .line 12
    and-int/2addr v1, v2

    .line 13
    int-to-long v1, v1

    .line 14
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(ILjava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-nez p0, :cond_18

    .line 19
    .line 20
    invoke-interface {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :cond_18
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 26
    .line 27
    invoke-virtual {p0, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_25

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_25
    invoke-interface {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2e

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2e
    return-object p1
.end method

.method public final mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;
    .registers 7

    .line 1
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    if-nez p2, :cond_f

    .line 10
    .line 11
    invoke-interface {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_f
    sget-object p2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 17
    .line 18
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    const p3, 0xfffff

    .line 23
    .line 24
    .line 25
    and-int/2addr p0, p3

    .line 26
    int-to-long v1, p0

    .line 27
    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result p1

    .line 35
    if-eqz p1, :cond_25

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_25
    invoke-interface {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-eqz p0, :cond_2e

    .line 43
    .line 44
    invoke-interface {v0, p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    :cond_2e
    return-object p1
.end method

.method public final newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->newInstanceSchema:Lcom/android/server/healthconnect/jarjar/protobuf/NewInstanceSchemaLite;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public final parseMessage(Ljava/lang/Object;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I
    .registers 41

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p6

    .line 1
    iget v11, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->maxFieldNumber:I

    iget-object v12, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 2
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    move/from16 v4, p3

    const/4 v7, -0x1

    const/4 v8, 0x0

    const v9, 0xfffff

    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_1e
    if-ge v4, v5, :cond_e75

    const v18, 0xfffff

    add-int/lit8 v13, v4, 0x1

    .line 3
    aget-byte v4, v3, v4

    if-gez v4, :cond_2f

    .line 4
    invoke-static {v4, v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v13

    .line 5
    iget v4, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    :cond_2f
    move/from16 v17, v4

    move v4, v13

    ushr-int/lit8 v13, v17, 0x3

    and-int/lit8 v15, v17, 0x7

    .line 6
    iget v14, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->minFieldNumber:I

    const/4 v3, 0x3

    if-le v13, v7, :cond_49

    .line 7
    div-int/2addr v8, v3

    if-lt v13, v14, :cond_45

    if-gt v13, v11, :cond_45

    .line 8
    invoke-virtual {v0, v13, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v7

    goto :goto_46

    :cond_45
    const/4 v7, -0x1

    :goto_46
    move v14, v7

    :goto_47
    const/4 v7, -0x1

    goto :goto_56

    :cond_49
    if-lt v13, v14, :cond_53

    if-gt v13, v11, :cond_53

    const/4 v7, 0x0

    .line 9
    invoke-virtual {v0, v13, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v8

    goto :goto_54

    :cond_53
    const/4 v8, -0x1

    :goto_54
    move v14, v8

    goto :goto_47

    :goto_56
    if-ne v14, v7, :cond_6e

    move-object/from16 v3, p2

    move/from16 v10, p5

    move-object/from16 v27, v1

    move/from16 v19, v7

    move/from16 v21, v11

    move-object/from16 v23, v12

    move v12, v13

    move/from16 v1, v17

    const/4 v8, 0x0

    const/16 v20, 0x0

    move-object v11, v2

    move-object v7, v6

    goto/16 :goto_e3e

    :cond_6e
    add-int/lit8 v8, v14, 0x1

    .line 10
    aget v8, v12, v8

    .line 11
    invoke-static {v8}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    move-result v7

    and-int v3, v8, v18

    move/from16 v21, v4

    int-to-long v3, v3

    move-wide/from16 v22, v3

    const/high16 v24, 0x20000000

    .line 12
    const-string v4, ""

    const-wide/16 v25, 0x0

    const/16 v3, 0x11

    const/16 v30, 0x1

    if-gt v7, v3, :cond_376

    add-int/lit8 v3, v14, 0x2

    .line 13
    aget v3, v12, v3

    ushr-int/lit8 v27, v3, 0x14

    shl-int v27, v30, v27

    and-int v3, v3, v18

    if-eq v3, v9, :cond_b3

    move/from16 v5, v18

    if-eq v9, v5, :cond_a2

    int-to-long v5, v9

    move/from16 v9, v16

    .line 14
    invoke-virtual {v1, v2, v5, v6, v9}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const v5, 0xfffff

    :cond_a2
    if-ne v3, v5, :cond_a7

    const/16 v16, 0x0

    goto :goto_ae

    :cond_a7
    int-to-long v5, v3

    .line 15
    invoke-virtual {v1, v2, v5, v6}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    move/from16 v16, v5

    :goto_ae
    move/from16 v31, v16

    move/from16 v16, v3

    goto :goto_b7

    :cond_b3
    move/from16 v31, v16

    move/from16 v16, v9

    :goto_b7
    packed-switch v7, :pswitch_data_eac

    move/from16 v7, v21

    move/from16 v21, v11

    move v11, v7

    move-object/from16 v7, p2

    move-object/from16 v8, p6

    move-object v9, v1

    move-object v1, v2

    const/16 v19, -0x1

    goto/16 :goto_360

    :pswitch_c9
    const/4 v3, 0x3

    if-ne v15, v3, :cond_f8

    .line 16
    invoke-virtual {v0, v14, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    shl-int/lit8 v4, v13, 0x3

    or-int/lit8 v8, v4, 0x4

    .line 17
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v4

    move-object/from16 v5, p2

    move/from16 v7, p4

    move-object/from16 v9, p6

    move/from16 v6, v21

    const/16 v19, -0x1

    .line 18
    invoke-static/range {v3 .. v9}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move-object v7, v5

    .line 19
    invoke-virtual {v0, v14, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    or-int v3, v31, v27

    :goto_ec
    move/from16 v5, p4

    :goto_ee
    move-object v6, v9

    move v8, v14

    move/from16 v9, v16

    :goto_f2
    move/from16 v16, v3

    move-object v3, v7

    move v7, v13

    goto/16 :goto_1e

    :cond_f8
    const/16 v19, -0x1

    move/from16 v7, v21

    move/from16 v21, v11

    move v11, v7

    move-object/from16 v7, p2

    move-object/from16 v8, p6

    :cond_103
    move-object v9, v1

    :goto_104
    move-object v1, v2

    goto/16 :goto_360

    :pswitch_107
    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move/from16 v4, v21

    const/16 v19, -0x1

    if-nez v15, :cond_12e

    .line 20
    invoke-static {v7, v4, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 21
    iget-wide v3, v9, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    .line 22
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    move-wide/from16 v3, v22

    .line 23
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v33, v2

    move-object v2, v1

    move-object/from16 v1, v33

    or-int v3, v31, v27

    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move/from16 v5, p4

    move v4, v8

    goto :goto_ee

    :cond_12e
    move-object/from16 v33, v2

    move-object v2, v1

    move-object/from16 v1, v33

    :cond_133
    move-object v8, v9

    move/from16 v21, v11

    move-object v9, v2

    :goto_137
    move v11, v4

    goto/16 :goto_360

    :pswitch_13a
    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move/from16 v4, v21

    move-wide/from16 v5, v22

    const/16 v19, -0x1

    if-nez v15, :cond_133

    .line 24
    invoke-static {v7, v4, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 25
    iget v3, v9, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 26
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v3

    .line 27
    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_156
    or-int v3, v31, v27

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto :goto_ec

    :pswitch_15c
    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move/from16 v4, v21

    move-wide/from16 v5, v22

    const/16 v19, -0x1

    if-nez v15, :cond_133

    .line 28
    invoke-static {v7, v4, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 29
    iget v3, v9, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 30
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 31
    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_156

    :pswitch_178
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move/from16 v4, v21

    move-wide/from16 v5, v22

    const/4 v3, 0x2

    const/16 v19, -0x1

    if-ne v15, v3, :cond_133

    .line 32
    invoke-static {v7, v4, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 33
    iget-object v3, v9, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_156

    :pswitch_192
    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v7, p2

    move-object/from16 v9, p6

    move/from16 v4, v21

    const/4 v3, 0x2

    const/16 v19, -0x1

    if-ne v15, v3, :cond_1cc

    move-object v3, v1

    .line 34
    invoke-virtual {v0, v14, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableMessageFieldForMerge(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    .line 35
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v2

    move-object v6, v7

    move-object v7, v3

    move-object v3, v6

    move-object v6, v9

    move-object v9, v5

    move/from16 v5, p4

    .line 36
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move-object v2, v3

    move-object v3, v1

    move-object v1, v2

    move-object v2, v6

    .line 37
    invoke-virtual {v0, v14, v7, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V

    or-int v3, v31, v27

    move v5, v3

    move-object v3, v1

    move-object v1, v9

    move/from16 v9, v16

    move/from16 v16, v5

    move/from16 v5, p4

    move-object v2, v7

    move v7, v13

    move v8, v14

    goto/16 :goto_1e

    :cond_1cc
    move-object/from16 v33, v7

    move-object v7, v1

    move-object/from16 v1, v33

    move-object/from16 v33, v9

    move-object v9, v2

    move-object/from16 v2, v33

    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move-object v8, v2

    move/from16 v21, v11

    goto/16 :goto_137

    :pswitch_1de
    move/from16 v3, v21

    move/from16 v21, v11

    move v11, v3

    move-object v9, v1

    move-object v7, v2

    move-wide/from16 v5, v22

    const/4 v3, 0x2

    const/16 v19, -0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    if-ne v15, v3, :cond_245

    and-int v3, v8, v24

    if-eqz v3, :cond_211

    .line 38
    invoke-static {v1, v11, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 39
    iget v8, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v8, :cond_20c

    if-nez v8, :cond_201

    .line 40
    iput-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    goto :goto_20a

    .line 41
    :cond_201
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    invoke-virtual {v4, v1, v3, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v4

    .line 42
    iput-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    :goto_209
    add-int/2addr v3, v8

    :goto_20a
    move v4, v3

    goto :goto_228

    .line 43
    :cond_20c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 44
    :cond_211
    invoke-static {v1, v11, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 45
    iget v8, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v8, :cond_240

    if-nez v8, :cond_21e

    .line 46
    iput-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    goto :goto_20a

    .line 47
    :cond_21e
    new-instance v4, Ljava/lang/String;

    sget-object v11, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v3, v8, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    goto :goto_209

    .line 48
    :goto_228
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v9, v7, v5, v6, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_22d
    or-int v3, v31, v27

    move v5, v3

    move-object v3, v1

    move-object v1, v9

    move/from16 v9, v16

    move/from16 v16, v5

    :goto_236
    move/from16 v5, p4

    move-object v6, v2

    move-object v2, v7

    :goto_23a
    move v7, v13

    move v8, v14

    move/from16 v11, v21

    goto/16 :goto_1e

    .line 49
    :cond_240
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_245
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move-object v8, v2

    goto/16 :goto_360

    :pswitch_24b
    move/from16 v5, v21

    move/from16 v21, v11

    move v11, v5

    move-object v9, v1

    move-object v7, v2

    move-wide/from16 v5, v22

    const/16 v19, -0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    if-nez v15, :cond_245

    .line 50
    invoke-static {v1, v11, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move/from16 p3, v4

    .line 51
    iget-wide v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v3, v3, v25

    if-eqz v3, :cond_26b

    move/from16 v3, v30

    goto :goto_26c

    :cond_26b
    const/4 v3, 0x0

    .line 52
    :goto_26c
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v4, v7, v5, v6, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putBoolean(Ljava/lang/Object;JZ)V

    or-int v3, v31, v27

    move v4, v3

    move-object v3, v1

    move-object v1, v9

    move/from16 v9, v16

    move/from16 v16, v4

    move/from16 v4, p3

    goto :goto_236

    :pswitch_27d
    move/from16 v3, v21

    move/from16 v21, v11

    move v11, v3

    move-object v9, v1

    move-object v7, v2

    move-wide/from16 v5, v22

    const/4 v3, 0x5

    const/16 v19, -0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    if-ne v15, v3, :cond_245

    .line 53
    invoke-static {v1, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v3

    invoke-virtual {v9, v7, v5, v6, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    add-int/lit8 v4, v11, 0x4

    goto :goto_22d

    :pswitch_299
    move/from16 v3, v21

    move/from16 v21, v11

    move v11, v3

    move-object v9, v1

    move-object v7, v2

    move-wide/from16 v5, v22

    move/from16 v3, v30

    const/16 v19, -0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p6

    if-ne v15, v3, :cond_2c6

    move-wide v3, v5

    .line 54
    invoke-static {v1, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    move-object v8, v2

    move-object v2, v7

    move-object v7, v1

    move-object v1, v9

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    add-int/lit8 v4, v11, 0x8

    :goto_2ba
    or-int v3, v31, v27

    move/from16 v5, p4

    move-object v6, v8

    :goto_2bf
    move v8, v14

    move/from16 v9, v16

    move/from16 v11, v21

    goto/16 :goto_f2

    :cond_2c6
    move-object v8, v2

    move-object v2, v7

    move-object v7, v1

    goto/16 :goto_104

    :pswitch_2cb
    move/from16 v3, v21

    move/from16 v21, v11

    move v11, v3

    move-object/from16 v7, p2

    move-object/from16 v8, p6

    move-wide/from16 v3, v22

    const/16 v19, -0x1

    if-nez v15, :cond_103

    .line 55
    invoke-static {v7, v11, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 56
    iget v6, v8, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v1, v2, v3, v4, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    or-int v3, v31, v27

    move v4, v5

    move-object v6, v8

    move v8, v14

    move/from16 v9, v16

    move/from16 v11, v21

    move/from16 v5, p4

    goto/16 :goto_f2

    :pswitch_2f0
    move/from16 v3, v21

    move/from16 v21, v11

    move v11, v3

    move-object/from16 v7, p2

    move-object/from16 v8, p6

    move-wide/from16 v3, v22

    const/16 v19, -0x1

    if-nez v15, :cond_103

    .line 57
    invoke-static {v7, v11, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v9

    .line 58
    iget-wide v5, v8, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    or-int v3, v31, v27

    move/from16 v5, p4

    move-object v6, v8

    move v4, v9

    goto :goto_2bf

    :pswitch_30f
    move/from16 v3, v21

    move/from16 v21, v11

    move v11, v3

    move-object/from16 v7, p2

    move-object/from16 v8, p6

    move-wide/from16 v3, v22

    const/4 v5, 0x5

    const/16 v19, -0x1

    if-ne v15, v5, :cond_103

    .line 59
    invoke-static {v7, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 60
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual {v6, v2, v3, v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putFloat(Ljava/lang/Object;JF)V

    add-int/lit8 v4, v11, 0x4

    goto :goto_2ba

    :pswitch_32f
    move/from16 v3, v21

    move/from16 v21, v11

    move v11, v3

    move-object/from16 v7, p2

    move-object/from16 v8, p6

    move-wide/from16 v3, v22

    move/from16 v5, v30

    const/16 v19, -0x1

    if-ne v15, v5, :cond_103

    .line 61
    invoke-static {v7, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    move-object v9, v1

    .line 62
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->putDouble(Ljava/lang/Object;JD)V

    move-object v1, v2

    add-int/lit8 v4, v11, 0x8

    or-int v2, v31, v27

    move v3, v2

    move-object v2, v1

    move-object v1, v9

    move/from16 v9, v16

    move/from16 v16, v3

    move/from16 v5, p4

    move-object v3, v7

    move-object v6, v8

    goto/16 :goto_23a

    :goto_360
    move/from16 v10, p5

    move-object v3, v7

    move-object v7, v8

    move-object/from16 v27, v9

    move v4, v11

    move-object/from16 v23, v12

    move v12, v13

    move v8, v14

    move/from16 v9, v16

    move/from16 v16, v31

    const/16 v20, 0x0

    move-object v11, v1

    move/from16 v1, v17

    goto/16 :goto_e3e

    :cond_376
    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    move/from16 v5, v21

    move/from16 v21, v11

    move v11, v5

    move-wide/from16 v5, v22

    const/16 v19, -0x1

    const/16 v3, 0x1b

    move/from16 v22, v9

    if-ne v7, v3, :cond_3e3

    const/4 v3, 0x2

    if-ne v15, v3, :cond_3ce

    .line 63
    invoke-virtual {v2, v1, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 64
    move-object v4, v3

    check-cast v4, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;

    .line 65
    iget-boolean v4, v4, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    if-nez v4, :cond_3aa

    .line 66
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_3a1

    const/16 v9, 0xa

    goto :goto_3a3

    :cond_3a1
    mul-int/lit8 v9, v4, 0x2

    .line 67
    :goto_3a3
    invoke-interface {v3, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v3

    .line 68
    invoke-virtual {v2, v1, v5, v6, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_3aa
    move-object v6, v3

    .line 69
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v1

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move-object v9, v2

    move v4, v11

    move/from16 v2, v17

    move-object/from16 v11, p1

    .line 70
    invoke-static/range {v1 .. v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;I[BIILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move v1, v2

    move-object/from16 v6, p6

    move/from16 v17, v1

    move-object v1, v9

    move-object v2, v11

    move v7, v13

    move v8, v14

    move/from16 v11, v21

    move/from16 v9, v22

    goto/16 :goto_1e

    :cond_3ce
    move v3, v11

    move-object v11, v1

    move/from16 v1, p4

    move-object/from16 v27, v2

    move-object/from16 v23, v12

    move/from16 v31, v13

    move/from16 v9, v17

    const/16 v20, 0x0

    move-object/from16 v2, p6

    move v13, v3

    move-object/from16 v3, p2

    goto/16 :goto_c14

    :cond_3e3
    move v3, v11

    move-object v11, v1

    move/from16 v1, v17

    const/16 v9, 0x31

    if-gt v7, v9, :cond_b06

    int-to-long v8, v8

    move/from16 v23, v1

    .line 71
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, v11, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v27, v2

    move-object/from16 v2, v24

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move/from16 v31, v3

    .line 72
    move-object v3, v2

    check-cast v3, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;

    .line 73
    iget-boolean v3, v3, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractProtobufList;->isMutable:Z

    if-nez v3, :cond_412

    .line 74
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/16 v29, 0x2

    mul-int/lit8 v3, v3, 0x2

    .line 75
    invoke-interface {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    move-result-object v2

    .line 76
    invoke-virtual {v1, v11, v5, v6, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_412
    move-object v5, v2

    packed-switch v7, :pswitch_data_ed4

    :cond_416
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v1, p4

    move-object/from16 v2, p6

    move/from16 v9, v23

    const/16 v20, 0x0

    move-object/from16 v23, v12

    goto/16 :goto_ae3

    :pswitch_429
    const/4 v3, 0x3

    if-ne v15, v3, :cond_416

    .line 77
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v2

    and-int/lit8 v1, v23, -0x8

    or-int/lit8 v6, v1, 0x4

    .line 78
    invoke-interface {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    move-result-object v1

    move-object/from16 v3, p2

    move-object/from16 v7, p6

    move-object v15, v5

    move/from16 v8, v23

    move-object/from16 v9, v27

    move/from16 v4, v31

    move/from16 v5, p4

    .line 79
    invoke-static/range {v1 .. v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v17

    move-object/from16 v33, v7

    move-object v7, v1

    move v1, v6

    move-object/from16 v6, v33

    .line 80
    invoke-interface {v2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 81
    iput-object v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 82
    invoke-interface {v15, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v7, v17

    :goto_459
    if-ge v7, v5, :cond_48e

    move/from16 v31, v4

    .line 83
    invoke-static {v3, v7, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move/from16 p3, v1

    .line 84
    iget v1, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v8, v1, :cond_46c

    move-object/from16 v27, v9

    move/from16 v9, v31

    goto :goto_491

    .line 85
    :cond_46c
    invoke-interface {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    move-result-object v1

    move-object v7, v6

    move-object/from16 v27, v9

    move/from16 v9, v31

    move/from16 v6, p3

    .line 86
    invoke-static/range {v1 .. v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move-object/from16 v33, v7

    move-object v7, v1

    move v1, v6

    move-object/from16 v6, v33

    .line 87
    invoke-interface {v2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 88
    iput-object v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 89
    invoke-interface {v15, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v4

    move v4, v9

    move-object/from16 v9, v27

    goto :goto_459

    :cond_48e
    move-object/from16 v27, v9

    move v9, v4

    :goto_491
    move v1, v5

    move-object v2, v6

    move v4, v7

    move-object/from16 v23, v12

    move/from16 v31, v13

    const/16 v20, 0x0

    move v13, v9

    :goto_49b
    move v9, v8

    goto/16 :goto_ae4

    :pswitch_49e
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v2, v5

    move/from16 v8, v23

    move/from16 v9, v31

    const/4 v1, 0x2

    move/from16 v5, p4

    if-ne v15, v1, :cond_4e0

    .line 90
    move-object v1, v2

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 91
    invoke-static {v3, v9, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 92
    iget v4, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v4, v2

    :goto_4b6
    if-ge v2, v4, :cond_4ce

    .line 93
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object/from16 v23, v12

    move/from16 v31, v13

    .line 94
    iget-wide v12, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v12

    invoke-virtual {v1, v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    move-object/from16 v12, v23

    move/from16 v13, v31

    goto :goto_4b6

    :cond_4ce
    move-object/from16 v23, v12

    move/from16 v31, v13

    if-ne v2, v4, :cond_4db

    :cond_4d4
    :goto_4d4
    move v4, v2

    move v1, v5

    move-object v2, v6

    move v13, v9

    const/16 v20, 0x0

    goto :goto_49b

    .line 95
    :cond_4db
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_4e0
    move-object/from16 v23, v12

    move/from16 v31, v13

    if-nez v15, :cond_50f

    .line 96
    move-object v1, v2

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 97
    invoke-static {v3, v9, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 98
    iget-wide v12, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v12

    invoke-virtual {v1, v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    :goto_4f6
    if-ge v2, v5, :cond_4d4

    .line 99
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 100
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v8, v7, :cond_501

    goto :goto_4d4

    .line 101
    :cond_501
    invoke-static {v3, v4, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 102
    iget-wide v12, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v12

    invoke-virtual {v1, v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    goto :goto_4f6

    :cond_50f
    move v1, v5

    move-object v2, v6

    move v13, v9

    const/16 v20, 0x0

    move v9, v8

    goto/16 :goto_ae3

    :pswitch_517
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v2, v5

    move/from16 v8, v23

    move/from16 v9, v31

    const/4 v1, 0x2

    move/from16 v5, p4

    move-object/from16 v23, v12

    move/from16 v31, v13

    if-ne v15, v1, :cond_54b

    .line 103
    move-object v1, v2

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 104
    invoke-static {v3, v9, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 105
    iget v4, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v4, v2

    :goto_533
    if-ge v2, v4, :cond_543

    .line 106
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 107
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v7}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    goto :goto_533

    :cond_543
    if-ne v2, v4, :cond_546

    goto :goto_4d4

    .line 108
    :cond_546
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_54b
    if-nez v15, :cond_50f

    .line 109
    move-object v1, v2

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 110
    invoke-static {v3, v9, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 111
    iget v4, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    :goto_55d
    if-ge v2, v5, :cond_4d4

    .line 112
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 113
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v8, v7, :cond_569

    goto/16 :goto_4d4

    .line 114
    :cond_569
    invoke-static {v3, v4, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 115
    iget v4, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    goto :goto_55d

    :pswitch_577
    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v2, v5

    move/from16 v8, v23

    move/from16 v9, v31

    const/4 v1, 0x2

    move/from16 v5, p4

    move-object/from16 v23, v12

    move/from16 v31, v13

    if-ne v15, v1, :cond_5a9

    .line 116
    move-object v1, v2

    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 117
    invoke-static {v3, v9, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 118
    iget v4, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v4, v2

    :goto_593
    if-ge v2, v4, :cond_59f

    .line 119
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 120
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    goto :goto_593

    :cond_59f
    if-ne v2, v4, :cond_5a4

    move v4, v5

    move v1, v8

    goto :goto_5b6

    .line 121
    :cond_5a4
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_5a9
    if-nez v15, :cond_50f

    move v4, v5

    move v1, v8

    move-object v5, v2

    move-object v2, v3

    move v3, v9

    .line 122
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    move-object v3, v2

    move v2, v5

    .line 123
    :goto_5b6
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 124
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    :cond_5bb
    :goto_5bb
    move v13, v9

    const/16 v20, 0x0

    move v9, v1

    move v1, v4

    move v4, v2

    move-object v2, v6

    goto/16 :goto_ae4

    :pswitch_5c4
    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v6, p6

    move/from16 v1, v23

    move/from16 v9, v31

    const/4 v2, 0x2

    move-object/from16 v23, v12

    move/from16 v31, v13

    if-ne v15, v2, :cond_62c

    .line 125
    invoke-static {v3, v9, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 126
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v7, :cond_627

    .line 127
    array-length v8, v3

    sub-int/2addr v8, v2

    if-gt v7, v8, :cond_622

    if-nez v7, :cond_5e9

    .line 128
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5f1

    .line 129
    :cond_5e9
    invoke-static {v3, v2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5f0
    add-int/2addr v2, v7

    :goto_5f1
    if-ge v2, v4, :cond_5bb

    .line 130
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 131
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v1, v8, :cond_5fc

    goto :goto_5bb

    .line 132
    :cond_5fc
    invoke-static {v3, v7, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 133
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v7, :cond_61d

    .line 134
    array-length v8, v3

    sub-int/2addr v8, v2

    if-gt v7, v8, :cond_618

    if-nez v7, :cond_610

    .line 135
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5f1

    .line 136
    :cond_610
    invoke-static {v3, v2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5f0

    .line 137
    :cond_618
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 138
    :cond_61d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 139
    :cond_622
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 140
    :cond_627
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_62c
    move-object v2, v6

    move v13, v9

    const/16 v20, 0x0

    move v9, v1

    move v1, v4

    goto/16 :goto_ae3

    :pswitch_634
    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v6, p6

    move/from16 v1, v23

    move/from16 v9, v31

    const/4 v2, 0x2

    move-object/from16 v23, v12

    move/from16 v31, v13

    if-ne v15, v2, :cond_62c

    move v2, v1

    .line 141
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v1

    move-object v7, v6

    move-object v6, v5

    move v5, v4

    move v4, v9

    .line 142
    invoke-static/range {v1 .. v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeMessageList(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;I[BIILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move/from16 v33, v2

    move v2, v1

    move/from16 v1, v33

    move v9, v1

    move v13, v4

    move v1, v5

    const/16 v20, 0x0

    move v4, v2

    move-object v2, v7

    goto/16 :goto_ae4

    :pswitch_660
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v7, v5

    move/from16 v1, v23

    const/4 v2, 0x2

    move/from16 v5, p4

    move-object/from16 v23, v12

    move-object/from16 v12, v27

    if-ne v15, v2, :cond_739

    const-wide/32 v27, 0x20000000

    and-long v8, v8, v27

    cmp-long v2, v8, v25

    if-nez v2, :cond_6cf

    .line 143
    invoke-static {v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 144
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v8, :cond_6ca

    if-nez v8, :cond_68c

    .line 145
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_697

    .line 146
    :cond_68c
    new-instance v9, Ljava/lang/String;

    sget-object v15, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v3, v2, v8, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 147
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_696
    add-int/2addr v2, v8

    :goto_697
    if-ge v2, v5, :cond_6c0

    .line 148
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 149
    iget v9, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v1, v9, :cond_6a2

    goto :goto_6c0

    .line 150
    :cond_6a2
    invoke-static {v3, v8, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 151
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v8, :cond_6bb

    if-nez v8, :cond_6b0

    .line 152
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_697

    .line 153
    :cond_6b0
    new-instance v9, Ljava/lang/String;

    sget-object v15, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v3, v2, v8, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 154
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_696

    .line 155
    :cond_6bb
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_6c0
    :goto_6c0
    move v9, v1

    move v4, v2

    :goto_6c2
    move v1, v5

    move-object v2, v6

    move-object/from16 v27, v12

    :cond_6c6
    :goto_6c6
    const/16 v20, 0x0

    goto/16 :goto_ae4

    .line 156
    :cond_6ca
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 157
    :cond_6cf
    invoke-static {v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 158
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v8, :cond_734

    if-nez v8, :cond_6dd

    .line 159
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6f5

    :cond_6dd
    add-int v9, v2, v8

    .line 160
    sget-object v15, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 161
    invoke-virtual {v15, v3, v2, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->partialIsValidUtf8([BII)I

    move-result v15

    if-nez v15, :cond_72f

    .line 162
    new-instance v15, Ljava/lang/String;

    move/from16 p3, v9

    sget-object v9, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v15, v3, v2, v8, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 163
    invoke-interface {v7, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6f3
    move/from16 v2, p3

    :goto_6f5
    if-ge v2, v5, :cond_6c0

    .line 164
    invoke-static {v3, v2, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 165
    iget v9, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v1, v9, :cond_700

    goto :goto_6c0

    .line 166
    :cond_700
    invoke-static {v3, v8, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 167
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v8, :cond_72a

    if-nez v8, :cond_70e

    .line 168
    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6f5

    :cond_70e
    add-int v9, v2, v8

    .line 169
    sget-object v15, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 170
    invoke-virtual {v15, v3, v2, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->partialIsValidUtf8([BII)I

    move-result v15

    if-nez v15, :cond_725

    .line 171
    new-instance v15, Ljava/lang/String;

    move/from16 p3, v9

    sget-object v9, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v15, v3, v2, v8, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 172
    invoke-interface {v7, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6f3

    .line 173
    :cond_725
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 174
    :cond_72a
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 175
    :cond_72f
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 176
    :cond_734
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_739
    move v9, v1

    move v1, v5

    move-object v2, v6

    move-object/from16 v27, v12

    :cond_73e
    :goto_73e
    const/16 v20, 0x0

    goto/16 :goto_ae3

    :pswitch_742
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v7, v5

    move/from16 v1, v23

    const/4 v2, 0x2

    move/from16 v5, p4

    move-object/from16 v23, v12

    move-object/from16 v12, v27

    if-ne v15, v2, :cond_77e

    .line 177
    move-object v2, v7

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;

    .line 178
    invoke-static {v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 179
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v7, v4

    :goto_761
    if-ge v4, v7, :cond_774

    .line 180
    invoke-static {v3, v4, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 181
    iget-wide v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v8, v8, v25

    if-eqz v8, :cond_76f

    const/4 v8, 0x1

    goto :goto_770

    :cond_76f
    const/4 v8, 0x0

    :goto_770
    invoke-virtual {v2, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_761

    :cond_774
    if-ne v4, v7, :cond_779

    :cond_776
    :goto_776
    move v9, v1

    goto/16 :goto_6c2

    .line 182
    :cond_779
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_77e
    if-nez v15, :cond_739

    .line 183
    move-object v2, v7

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;

    .line 184
    invoke-static {v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 185
    iget-wide v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v7, v7, v25

    if-eqz v7, :cond_78f

    const/4 v7, 0x1

    goto :goto_790

    :cond_78f
    const/4 v7, 0x0

    :goto_790
    invoke-virtual {v2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->addBoolean(Z)V

    :goto_793
    if-ge v4, v5, :cond_776

    .line 186
    invoke-static {v3, v4, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 187
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v1, v8, :cond_79e

    goto :goto_776

    .line 188
    :cond_79e
    invoke-static {v3, v7, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 189
    iget-wide v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v7, v7, v25

    if-eqz v7, :cond_7aa

    const/4 v7, 0x1

    goto :goto_7ab

    :cond_7aa
    const/4 v7, 0x0

    :goto_7ab
    invoke-virtual {v2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->addBoolean(Z)V

    goto :goto_793

    :pswitch_7af
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v7, v5

    move/from16 v1, v23

    const/4 v2, 0x2

    move/from16 v5, p4

    move-object/from16 v23, v12

    move-object/from16 v12, v27

    if-ne v15, v2, :cond_837

    .line 190
    move-object v2, v7

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 191
    invoke-static {v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 192
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v8, v4, v7

    .line 193
    array-length v9, v3

    if-gt v8, v9, :cond_832

    .line 194
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    div-int/lit8 v7, v7, 0x4

    const/16 v20, 0x0

    add-int/lit8 v7, v7, 0x0

    .line 196
    iget-object v9, v2, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->array:[I

    array-length v15, v9

    if-gt v7, v15, :cond_7e5

    :goto_7e0
    move/from16 v24, v4

    move-object/from16 v27, v12

    goto :goto_818

    .line 197
    :cond_7e5
    array-length v15, v9

    if-nez v15, :cond_7f3

    const/16 v15, 0xa

    .line 198
    invoke-static {v7, v15}, Ljava/lang/Math;->max(II)I

    move-result v7

    new-array v7, v7, [I

    iput-object v7, v2, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->array:[I

    goto :goto_7e0

    :cond_7f3
    const/16 v15, 0xa

    .line 199
    array-length v9, v9

    :goto_7f6
    if-ge v9, v7, :cond_80c

    move/from16 v24, v4

    move/from16 v25, v7

    move-object/from16 v27, v12

    const/4 v4, 0x3

    const/4 v7, 0x2

    const/4 v12, 0x1

    .line 200
    invoke-static {v9, v4, v7, v12, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v9

    move/from16 v4, v24

    move/from16 v7, v25

    move-object/from16 v12, v27

    goto :goto_7f6

    :cond_80c
    move/from16 v24, v4

    move-object/from16 v27, v12

    .line 201
    iget-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->array:[I

    invoke-static {v4, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    iput-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->array:[I

    :goto_818
    move/from16 v4, v24

    :goto_81a
    if-ge v4, v8, :cond_826

    .line 202
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v7

    invoke-virtual {v2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 v4, v4, 0x4

    goto :goto_81a

    :cond_826
    if-ne v4, v8, :cond_82d

    :cond_828
    :goto_828
    move v9, v1

    move v1, v5

    move-object v2, v6

    goto/16 :goto_6c6

    .line 203
    :cond_82d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 204
    :cond_832
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_837
    move-object/from16 v27, v12

    const/4 v2, 0x5

    if-ne v15, v2, :cond_85d

    .line 205
    move-object v2, v7

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 206
    invoke-static {v3, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 v4, v13, 0x4

    :goto_848
    if-ge v4, v5, :cond_828

    .line 207
    invoke-static {v3, v4, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 208
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v1, v8, :cond_853

    goto :goto_828

    .line 209
    :cond_853
    invoke-static {v3, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    add-int/lit8 v4, v7, 0x4

    goto :goto_848

    :cond_85d
    move v9, v1

    move v1, v5

    move-object v2, v6

    goto/16 :goto_73e

    :pswitch_862
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v7, v5

    move/from16 v1, v23

    const/4 v2, 0x2

    move/from16 v5, p4

    move-object/from16 v23, v12

    if-ne v15, v2, :cond_8dd

    .line 210
    move-object v2, v7

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 211
    invoke-static {v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 212
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v8, v4, v7

    .line 213
    array-length v9, v3

    if-gt v8, v9, :cond_8d8

    .line 214
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 215
    div-int/lit8 v7, v7, 0x8

    const/16 v20, 0x0

    add-int/lit8 v7, v7, 0x0

    .line 216
    iget-object v9, v2, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->array:[J

    array-length v12, v9

    if-gt v7, v12, :cond_894

    :goto_891
    move/from16 v24, v4

    goto :goto_8c1

    .line 217
    :cond_894
    array-length v12, v9

    if-nez v12, :cond_8a2

    const/16 v15, 0xa

    .line 218
    invoke-static {v7, v15}, Ljava/lang/Math;->max(II)I

    move-result v7

    new-array v7, v7, [J

    iput-object v7, v2, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->array:[J

    goto :goto_891

    :cond_8a2
    const/16 v15, 0xa

    .line 219
    array-length v9, v9

    :goto_8a5
    if-ge v9, v7, :cond_8b7

    move/from16 v24, v4

    move/from16 v25, v7

    const/4 v4, 0x2

    const/4 v7, 0x1

    const/4 v12, 0x3

    .line 220
    invoke-static {v9, v12, v4, v7, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v9

    move/from16 v4, v24

    move/from16 v7, v25

    goto :goto_8a5

    :cond_8b7
    move/from16 v24, v4

    .line 221
    iget-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->array:[J

    invoke-static {v4, v9}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    iput-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->array:[J

    :goto_8c1
    move/from16 v4, v24

    :goto_8c3
    if-ge v4, v8, :cond_8cf

    .line 222
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v9

    invoke-virtual {v2, v9, v10}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 v4, v4, 0x8

    goto :goto_8c3

    :cond_8cf
    if-ne v4, v8, :cond_8d3

    :goto_8d1
    goto/16 :goto_828

    .line 223
    :cond_8d3
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 224
    :cond_8d8
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_8dd
    const/4 v12, 0x1

    if-ne v15, v12, :cond_85d

    .line 225
    move-object v2, v7

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 226
    invoke-static {v3, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 v4, v13, 0x8

    :goto_8ec
    if-ge v4, v5, :cond_828

    .line 227
    invoke-static {v3, v4, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v7

    .line 228
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v1, v8, :cond_8f8

    goto/16 :goto_828

    .line 229
    :cond_8f8
    invoke-static {v3, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    add-int/lit8 v4, v7, 0x8

    goto :goto_8ec

    :pswitch_902
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move-object/from16 v6, p6

    move-object v7, v5

    move/from16 v1, v23

    const/4 v2, 0x2

    move/from16 v5, p4

    move-object/from16 v23, v12

    if-ne v15, v2, :cond_933

    .line 230
    move-object v2, v7

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 231
    invoke-static {v3, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 232
    iget v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v7, v4

    :goto_91f
    if-ge v4, v7, :cond_92b

    .line 233
    invoke-static {v3, v4, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 234
    iget v8, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v2, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    goto :goto_91f

    :cond_92b
    if-ne v4, v7, :cond_92e

    goto :goto_8d1

    .line 235
    :cond_92e
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_933
    if-nez v15, :cond_85d

    move-object v2, v3

    move v4, v5

    move-object v5, v7

    move v3, v13

    .line 236
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    move v9, v1

    move v1, v4

    move-object v3, v2

    move-object v2, v6

    move v4, v5

    goto/16 :goto_6c6

    :pswitch_944
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v1, p4

    move-object/from16 v2, p6

    move/from16 v9, v23

    const/4 v4, 0x2

    move-object/from16 v23, v12

    if-ne v15, v4, :cond_974

    .line 237
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 238
    invoke-static {v3, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 239
    iget v6, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int/2addr v6, v4

    :goto_95f
    if-ge v4, v6, :cond_96b

    .line 240
    invoke-static {v3, v4, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 241
    iget-wide v7, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v5, v7, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    goto :goto_95f

    :cond_96b
    if-ne v4, v6, :cond_96f

    :goto_96d
    goto/16 :goto_6c6

    .line 242
    :cond_96f
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_974
    if-nez v15, :cond_73e

    .line 243
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 244
    invoke-static {v3, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 245
    iget-wide v6, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v5, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    :goto_981
    if-ge v4, v1, :cond_6c6

    .line 246
    invoke-static {v3, v4, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 247
    iget v7, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v9, v7, :cond_98d

    goto/16 :goto_6c6

    .line 248
    :cond_98d
    invoke-static {v3, v6, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 249
    iget-wide v6, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-virtual {v5, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    goto :goto_981

    :pswitch_997
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v1, p4

    move-object/from16 v2, p6

    move/from16 v9, v23

    const/4 v4, 0x2

    move-object/from16 v23, v12

    if-ne v15, v4, :cond_a10

    .line 250
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;

    .line 251
    invoke-static {v3, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 252
    iget v6, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v7, v4, v6

    .line 253
    array-length v8, v3

    if-gt v7, v8, :cond_a0b

    .line 254
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 255
    div-int/lit8 v6, v6, 0x4

    const/16 v20, 0x0

    add-int/lit8 v6, v6, 0x0

    .line 256
    iget-object v8, v5, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->array:[F

    array-length v10, v8

    if-gt v6, v10, :cond_9c7

    :goto_9c4
    move/from16 v24, v4

    goto :goto_9f0

    .line 257
    :cond_9c7
    array-length v10, v8

    if-nez v10, :cond_9d5

    const/16 v15, 0xa

    .line 258
    invoke-static {v6, v15}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-array v6, v6, [F

    iput-object v6, v5, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->array:[F

    goto :goto_9c4

    :cond_9d5
    const/16 v15, 0xa

    .line 259
    array-length v8, v8

    :goto_9d8
    if-ge v8, v6, :cond_9e6

    move/from16 v24, v4

    const/4 v4, 0x1

    const/4 v10, 0x2

    const/4 v12, 0x3

    .line 260
    invoke-static {v8, v12, v10, v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v8

    move/from16 v4, v24

    goto :goto_9d8

    :cond_9e6
    move/from16 v24, v4

    .line 261
    iget-object v4, v5, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->array:[F

    invoke-static {v4, v8}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v4

    iput-object v4, v5, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->array:[F

    :goto_9f0
    move/from16 v4, v24

    :goto_9f2
    if-ge v4, v7, :cond_a02

    .line 262
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 263
    invoke-virtual {v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 v4, v4, 0x4

    goto :goto_9f2

    :cond_a02
    if-ne v4, v7, :cond_a06

    goto/16 :goto_96d

    .line 264
    :cond_a06
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 265
    :cond_a0b
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_a10
    const/4 v4, 0x5

    if-ne v15, v4, :cond_73e

    .line 266
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;

    .line 267
    invoke-static {v3, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 268
    invoke-virtual {v5, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 v4, v13, 0x4

    :goto_a22
    if-ge v4, v1, :cond_6c6

    .line 269
    invoke-static {v3, v4, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 270
    iget v7, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v9, v7, :cond_a2e

    goto/16 :goto_6c6

    .line 271
    :cond_a2e
    invoke-static {v3, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 272
    invoke-virtual {v5, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->addFloat(F)V

    add-int/lit8 v4, v6, 0x4

    goto :goto_a22

    :pswitch_a3c
    move/from16 v1, v31

    move/from16 v31, v13

    move v13, v1

    move-object/from16 v3, p2

    move/from16 v1, p4

    move-object/from16 v2, p6

    move/from16 v9, v23

    const/4 v4, 0x2

    move-object/from16 v23, v12

    if-ne v15, v4, :cond_ab6

    .line 273
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;

    .line 274
    invoke-static {v3, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 275
    iget v6, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    add-int v7, v4, v6

    .line 276
    array-length v8, v3

    if-gt v7, v8, :cond_ab1

    .line 277
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 278
    div-int/lit8 v6, v6, 0x8

    const/16 v20, 0x0

    add-int/lit8 v6, v6, 0x0

    .line 279
    iget-object v8, v5, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->array:[D

    array-length v10, v8

    if-gt v6, v10, :cond_a6c

    :goto_a69
    move/from16 v17, v4

    goto :goto_a95

    .line 280
    :cond_a6c
    array-length v10, v8

    if-nez v10, :cond_a7a

    const/16 v15, 0xa

    .line 281
    invoke-static {v6, v15}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-array v6, v6, [D

    iput-object v6, v5, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->array:[D

    goto :goto_a69

    :cond_a7a
    const/16 v15, 0xa

    .line 282
    array-length v8, v8

    :goto_a7d
    if-ge v8, v6, :cond_a8b

    move/from16 v17, v4

    const/4 v4, 0x1

    const/4 v10, 0x2

    const/4 v12, 0x3

    .line 283
    invoke-static {v8, v12, v10, v4, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(IIIII)I

    move-result v8

    move/from16 v4, v17

    goto :goto_a7d

    :cond_a8b
    move/from16 v17, v4

    .line 284
    iget-object v4, v5, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->array:[D

    invoke-static {v4, v8}, Ljava/util/Arrays;->copyOf([DI)[D

    move-result-object v4

    iput-object v4, v5, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->array:[D

    :goto_a95
    move/from16 v4, v17

    :goto_a97
    if-ge v4, v7, :cond_aa9

    .line 285
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v24

    invoke-static/range {v24 .. v25}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v10

    .line 286
    invoke-virtual {v5, v10, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 v4, v4, 0x8

    move-object/from16 v11, p1

    goto :goto_a97

    :cond_aa9
    if-ne v4, v7, :cond_aac

    goto :goto_ae4

    .line 287
    :cond_aac
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 288
    :cond_ab1
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_ab6
    const/4 v12, 0x1

    const/16 v20, 0x0

    if-ne v15, v12, :cond_ae3

    .line 289
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;

    .line 290
    invoke-static {v3, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v6

    .line 291
    invoke-virtual {v5, v6, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 v4, v13, 0x8

    :goto_aca
    if-ge v4, v1, :cond_ae4

    .line 292
    invoke-static {v3, v4, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 293
    iget v7, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-eq v9, v7, :cond_ad5

    goto :goto_ae4

    .line 294
    :cond_ad5
    invoke-static {v3, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v7

    .line 295
    invoke-virtual {v5, v7, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->addDouble(D)V

    add-int/lit8 v4, v6, 0x8

    goto :goto_aca

    :cond_ae3
    :goto_ae3
    move v4, v13

    :cond_ae4
    :goto_ae4
    if-eq v4, v13, :cond_af9

    move v5, v1

    move-object v6, v2

    move/from16 v17, v9

    move v8, v14

    move/from16 v11, v21

    move/from16 v9, v22

    move-object/from16 v12, v23

    move-object/from16 v1, v27

    move/from16 v7, v31

    move-object/from16 v2, p1

    goto/16 :goto_1e

    :cond_af9
    move-object/from16 v11, p1

    move/from16 v10, p5

    move-object v7, v2

    move v1, v9

    :goto_aff
    move v8, v14

    move/from16 v9, v22

    move/from16 v12, v31

    goto/16 :goto_e3e

    :cond_b06
    move v9, v1

    move-object/from16 v27, v2

    move-object/from16 v23, v12

    move/from16 v31, v13

    const/16 v20, 0x0

    move/from16 v1, p4

    move-object/from16 v2, p6

    move v13, v3

    move-object/from16 v3, p2

    const/16 v10, 0x32

    if-ne v7, v10, :cond_c1b

    const/4 v10, 0x2

    if-ne v15, v10, :cond_c12

    .line 296
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 297
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v11, p1

    .line 298
    invoke-virtual {v4, v11, v5, v6}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    .line 299
    iget-object v10, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 300
    move-object v10, v8

    check-cast v10, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    invoke-virtual {v10}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->isMutable()Z

    move-result v10

    if-nez v10, :cond_b44

    .line 301
    sget-object v10, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 302
    invoke-virtual {v10}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    move-result-object v10

    .line 303
    invoke-static {v10, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 304
    invoke-virtual {v4, v11, v5, v6, v10}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v8, v10

    .line 305
    :cond_b44
    check-cast v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 306
    iget-object v7, v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->metadata:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;

    .line 307
    check-cast v8, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 308
    invoke-static {v3, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 309
    iget v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-ltz v5, :cond_c0d

    sub-int v6, v1, v4

    if-gt v5, v6, :cond_c0d

    add-int v10, v4, v5

    .line 310
    iget-object v5, v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    iget-object v12, v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    move-object v15, v5

    move-object v5, v12

    :goto_b5e
    if-ge v4, v10, :cond_be2

    add-int/lit8 v6, v4, 0x1

    .line 311
    aget-byte v4, v3, v4

    if-gez v4, :cond_b6c

    .line 312
    invoke-static {v4, v3, v6, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v6

    .line 313
    iget v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    :cond_b6c
    ushr-int/lit8 v1, v4, 0x3

    and-int/lit8 v2, v4, 0x7

    const/4 v3, 0x1

    if-eq v1, v3, :cond_bb1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_b81

    move/from16 v1, p4

    move-object/from16 v2, p6

    move-object/from16 v17, v12

    move v12, v3

    move-object/from16 v3, p2

    goto/16 :goto_bdd

    .line 314
    :cond_b81
    iget-object v1, v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v1

    if-ne v2, v1, :cond_ba7

    .line 315
    iget-object v4, v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 316
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    move-object/from16 v1, p2

    move v2, v6

    move-object/from16 v17, v12

    move-object/from16 v6, p6

    move v12, v3

    move/from16 v3, p4

    .line 317
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->decodeMapEntryValue([BIILcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 318
    iget-object v5, v6, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    move-object/from16 v3, p2

    move/from16 v1, p4

    move-object v2, v6

    :goto_ba4
    move-object/from16 v12, v17

    goto :goto_b5e

    :cond_ba7
    move-object/from16 v17, v12

    move v12, v3

    move-object/from16 v3, p2

    move/from16 v1, p4

    move-object/from16 v2, p6

    goto :goto_bdd

    :cond_bb1
    move v1, v6

    move-object/from16 v17, v12

    const/4 v12, 0x2

    move-object/from16 v6, p6

    .line 319
    iget-object v3, v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->keyType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v3

    if-ne v2, v3, :cond_bd7

    .line 320
    iget-object v4, v7, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->keyType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    move-object v2, v5

    const/4 v5, 0x0

    move/from16 v3, p4

    move-object v15, v2

    move v2, v1

    move-object/from16 v1, p2

    .line 321
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->decodeMapEntryValue([BIILcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move v2, v3

    move-object v3, v1

    move v1, v2

    move-object v2, v6

    .line 322
    iget-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    move-object v12, v15

    move-object v15, v5

    move-object v5, v12

    goto :goto_ba4

    :cond_bd7
    move-object/from16 v3, p2

    move-object v2, v6

    move v6, v1

    move/from16 v1, p4

    .line 323
    :goto_bdd
    invoke-static {v4, v3, v6, v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->skipField(I[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    goto :goto_ba4

    :cond_be2
    if-ne v4, v10, :cond_c08

    .line 324
    invoke-virtual {v8, v15, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v10, v13, :cond_bfc

    move v5, v1

    move-object v6, v2

    move/from16 v17, v9

    move v4, v10

    move-object v2, v11

    move v8, v14

    move/from16 v11, v21

    move/from16 v9, v22

    move-object/from16 v12, v23

    move-object/from16 v1, v27

    move/from16 v7, v31

    goto/16 :goto_1e

    :cond_bfc
    move-object v7, v2

    move v1, v9

    move v4, v10

    move v8, v14

    move/from16 v9, v22

    move/from16 v12, v31

    move/from16 v10, p5

    goto/16 :goto_e3e

    .line 325
    :cond_c08
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 326
    :cond_c0d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_c12
    move-object/from16 v11, p1

    :goto_c14
    move/from16 v10, p5

    move-object v7, v2

    move v1, v9

    move v4, v13

    goto/16 :goto_aff

    :cond_c1b
    move-object/from16 v11, p1

    const/4 v12, 0x2

    .line 327
    sget-object v10, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    add-int/lit8 v17, v14, 0x2

    .line 328
    aget v17, v23, v17

    const v18, 0xfffff

    and-int v12, v17, v18

    int-to-long v1, v12

    packed-switch v7, :pswitch_data_f18

    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move v9, v14

    move/from16 v12, v31

    goto/16 :goto_e22

    :pswitch_c37
    const/4 v12, 0x3

    if-ne v15, v12, :cond_c5b

    move/from16 v12, v31

    .line 329
    invoke-virtual {v0, v11, v12, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    and-int/lit8 v2, v9, -0x8

    or-int/lit8 v6, v2, 0x4

    .line 330
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v4, v13

    .line 331
    invoke-static/range {v1 .. v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 332
    invoke-virtual {v0, v11, v12, v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    move v8, v4

    move/from16 p3, v9

    :goto_c57
    move v9, v14

    move v4, v2

    goto/16 :goto_e23

    :cond_c5b
    move/from16 v12, v31

    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    :cond_c62
    :goto_c62
    move v9, v14

    goto/16 :goto_e22

    :pswitch_c65
    move-object/from16 v7, p6

    move v4, v13

    move/from16 v12, v31

    if-nez v15, :cond_c8b

    .line 333
    invoke-static {v3, v4, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    move/from16 p3, v8

    move v13, v9

    .line 334
    iget-wide v8, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v10, v11, v5, v6, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 335
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v8, v4

    move v9, v14

    move/from16 v4, p3

    move/from16 p3, v13

    goto/16 :goto_e23

    :cond_c8b
    move v8, v4

    move/from16 p3, v9

    goto :goto_c62

    :pswitch_c8f
    move-object/from16 v7, p6

    move v4, v13

    move/from16 v12, v31

    move v13, v9

    if-nez v15, :cond_cb5

    .line 336
    invoke-static {v3, v4, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 337
    iget v9, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v11, v5, v6, v9}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 338
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_cab
    move/from16 p3, v8

    move v8, v4

    move/from16 v4, p3

    move/from16 p3, v13

    :goto_cb2
    move v9, v14

    goto/16 :goto_e23

    :cond_cb5
    move v8, v4

    :cond_cb6
    move/from16 p3, v13

    goto :goto_c62

    :pswitch_cb9
    move-object/from16 v7, p6

    move v4, v13

    move/from16 v12, v31

    move v13, v9

    if-nez v15, :cond_cb5

    .line 339
    invoke-static {v3, v4, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 340
    iget v9, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    .line 341
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getEnumFieldVerifier(I)V

    .line 342
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v11, v5, v6, v9}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 343
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_cab

    :pswitch_cd5
    move-object/from16 v7, p6

    move v4, v13

    move/from16 v12, v31

    move v13, v9

    const/4 v9, 0x2

    if-ne v15, v9, :cond_cb5

    .line 344
    invoke-static {v3, v4, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeBytes([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v8

    .line 345
    iget-object v9, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v10, v11, v5, v6, v9}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 346
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_cab

    :pswitch_ceb
    move-object/from16 v7, p6

    move v4, v13

    move/from16 v12, v31

    move v13, v9

    const/4 v9, 0x2

    if-ne v15, v9, :cond_cb5

    .line 347
    invoke-virtual {v0, v11, v12, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 348
    invoke-virtual {v0, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    move-result-object v2

    move/from16 v5, p4

    move-object v6, v7

    .line 349
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 350
    invoke-virtual {v0, v11, v12, v14, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    move v8, v4

    move/from16 p3, v13

    goto/16 :goto_c57

    :pswitch_d0b
    move-object/from16 v7, p6

    move/from16 p3, v8

    move v8, v13

    move/from16 v12, v31

    move v13, v9

    const/4 v9, 0x2

    if-ne v15, v9, :cond_cb6

    .line 351
    invoke-static {v3, v8, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v9

    .line 352
    iget v15, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    if-nez v15, :cond_d24

    .line 353
    invoke-virtual {v10, v11, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move/from16 p3, v13

    goto :goto_d47

    :cond_d24
    and-int v4, p3, v24

    if-eqz v4, :cond_d3a

    add-int v4, v9, v15

    move/from16 p3, v13

    .line 354
    sget-object v13, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 355
    invoke-virtual {v13, v3, v9, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->partialIsValidUtf8([BII)I

    move-result v4

    if-nez v4, :cond_d35

    goto :goto_d3c

    .line 356
    :cond_d35
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_d3a
    move/from16 p3, v13

    .line 357
    :goto_d3c
    new-instance v4, Ljava/lang/String;

    sget-object v13, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v3, v9, v15, v13}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 358
    invoke-virtual {v10, v11, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/2addr v9, v15

    .line 359
    :goto_d47
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v4, v9

    goto/16 :goto_cb2

    :pswitch_d4d
    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move/from16 v12, v31

    if-nez v15, :cond_c62

    .line 360
    invoke-static {v3, v8, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    move v9, v14

    .line 361
    iget-wide v13, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    cmp-long v13, v13, v25

    if-eqz v13, :cond_d64

    const/16 v32, 0x1

    goto :goto_d66

    :cond_d64
    move/from16 v32, v20

    :goto_d66
    invoke-static/range {v32 .. v32}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v10, v11, v5, v6, v13}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 362
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_e23

    :pswitch_d72
    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move v9, v14

    move/from16 v12, v31

    const/4 v4, 0x5

    if-ne v15, v4, :cond_e22

    .line 363
    invoke-static {v3, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v10, v11, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v4, v8, 0x4

    .line 364
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_e23

    :pswitch_d8f
    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move v9, v14

    move/from16 v12, v31

    const/4 v4, 0x1

    if-ne v15, v4, :cond_e22

    .line 365
    invoke-static {v3, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v10, v11, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v4, v8, 0x8

    .line 366
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_e23

    :pswitch_dac
    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move v9, v14

    move/from16 v12, v31

    if-nez v15, :cond_e22

    .line 367
    invoke-static {v3, v8, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint32([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 368
    iget v13, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v10, v11, v5, v6, v13}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 369
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_e23

    :pswitch_dc7
    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move v9, v14

    move/from16 v12, v31

    if-nez v15, :cond_e22

    .line 370
    invoke-static {v3, v8, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeVarint64([BILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    .line 371
    iget-wide v13, v7, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v10, v11, v5, v6, v13}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 372
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_e23

    :pswitch_de2
    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move v9, v14

    move/from16 v12, v31

    const/4 v4, 0x5

    if-ne v15, v4, :cond_e22

    .line 373
    invoke-static {v3, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 374
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v10, v11, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v4, v8, 0x4

    .line 375
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_e23

    :pswitch_e02
    move-object/from16 v7, p6

    move/from16 p3, v9

    move v8, v13

    move v9, v14

    move/from16 v12, v31

    const/4 v4, 0x1

    if-ne v15, v4, :cond_e22

    .line 376
    invoke-static {v3, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v13

    .line 377
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v10, v11, v5, v6, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    add-int/lit8 v4, v8, 0x8

    .line 378
    invoke-virtual {v10, v11, v1, v2, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_e23

    :cond_e22
    :goto_e22
    move v4, v8

    :goto_e23
    if-eq v4, v8, :cond_e37

    move/from16 v17, p3

    move/from16 v5, p4

    move-object v6, v7

    move v8, v9

    move-object v2, v11

    move v7, v12

    move/from16 v11, v21

    move/from16 v9, v22

    move-object/from16 v12, v23

    move-object/from16 v1, v27

    goto/16 :goto_1e

    :cond_e37
    move/from16 v1, p3

    move/from16 v10, p5

    move v8, v9

    move/from16 v9, v22

    :goto_e3e
    if-ne v1, v10, :cond_e4b

    if-eqz v10, :cond_e4b

    move/from16 v5, p4

    move v2, v1

    :goto_e45
    move/from16 v1, v16

    const v3, 0xfffff

    goto :goto_e7f

    .line 379
    :cond_e4b
    move-object v2, v11

    check-cast v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    iget-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 380
    sget-object v6, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    if-ne v5, v6, :cond_e5a

    .line 381
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    move-result-object v5

    .line 382
    iput-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    :cond_e5a
    move-object v2, v3

    move v3, v4

    move-object v6, v7

    move/from16 v4, p4

    .line 383
    invoke-static/range {v1 .. v6}, Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;Lcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object/from16 v6, p6

    move/from16 v17, v1

    move v5, v4

    move-object v2, v11

    move v7, v12

    move/from16 v11, v21

    move-object/from16 v12, v23

    move-object/from16 v1, v27

    move v4, v3

    move-object/from16 v3, p2

    goto/16 :goto_1e

    :cond_e75
    move/from16 v10, p5

    move-object/from16 v27, v1

    move-object v11, v2

    move/from16 v22, v9

    move/from16 v2, v17

    goto :goto_e45

    :goto_e7f
    if-eq v9, v3, :cond_e87

    int-to-long v6, v9

    move-object/from16 v9, v27

    .line 384
    invoke-virtual {v9, v11, v6, v7, v1}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 385
    :cond_e87
    iget v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->checkInitializedCount:I

    :goto_e89
    iget v3, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->repeatedFieldOffsetStart:I

    if-ge v1, v3, :cond_e98

    .line 386
    iget-object v3, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v1

    const/4 v6, 0x0

    .line 387
    invoke-virtual {v0, v3, v11, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->filterMapUnknownEnumValues(ILjava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_e89

    :cond_e98
    if-nez v10, :cond_ea2

    if-ne v4, v5, :cond_e9d

    goto :goto_ea6

    .line 388
    :cond_e9d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_ea2
    if-gt v4, v5, :cond_ea7

    if-ne v2, v10, :cond_ea7

    :goto_ea6
    return v4

    .line 389
    :cond_ea7
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :pswitch_data_eac
    .packed-switch 0x0
        :pswitch_32f
        :pswitch_30f
        :pswitch_2f0
        :pswitch_2f0
        :pswitch_2cb
        :pswitch_299
        :pswitch_27d
        :pswitch_24b
        :pswitch_1de
        :pswitch_192
        :pswitch_178
        :pswitch_2cb
        :pswitch_15c
        :pswitch_27d
        :pswitch_299
        :pswitch_13a
        :pswitch_107
        :pswitch_c9
    .end packed-switch

    :pswitch_data_ed4
    .packed-switch 0x12
        :pswitch_a3c
        :pswitch_997
        :pswitch_944
        :pswitch_944
        :pswitch_902
        :pswitch_862
        :pswitch_7af
        :pswitch_742
        :pswitch_660
        :pswitch_634
        :pswitch_5c4
        :pswitch_902
        :pswitch_577
        :pswitch_7af
        :pswitch_862
        :pswitch_517
        :pswitch_49e
        :pswitch_a3c
        :pswitch_997
        :pswitch_944
        :pswitch_944
        :pswitch_902
        :pswitch_862
        :pswitch_7af
        :pswitch_742
        :pswitch_902
        :pswitch_577
        :pswitch_7af
        :pswitch_862
        :pswitch_517
        :pswitch_49e
        :pswitch_429
    .end packed-switch

    :pswitch_data_f18
    .packed-switch 0x33
        :pswitch_e02
        :pswitch_de2
        :pswitch_dc7
        :pswitch_dc7
        :pswitch_dac
        :pswitch_d8f
        :pswitch_d72
        :pswitch_d4d
        :pswitch_d0b
        :pswitch_ceb
        :pswitch_cd5
        :pswitch_dac
        :pswitch_cb9
        :pswitch_d72
        :pswitch_d8f
        :pswitch_c8f
        :pswitch_c65
        :pswitch_c37
    .end packed-switch
.end method

.method public final readGroupList(Ljava/lang/Object;JLcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    .registers 8

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {p1, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    iget-object p1, p4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 11
    .line 12
    iget p2, p4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p3, p2, 0x7

    .line 15
    .line 16
    const/4 v0, 0x3

    .line 17
    if-ne p3, v0, :cond_33

    .line 18
    .line 19
    :cond_12
    invoke-interface {p5}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 20
    .line 21
    .line 22
    move-result-object p3

    .line 23
    invoke-virtual {p4, p3, p5, p6}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 24
    .line 25
    .line 26
    invoke-interface {p5, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 33
    .line 34
    .line 35
    move-result p3

    .line 36
    if-nez p3, :cond_32

    .line 37
    .line 38
    iget p3, p4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 39
    .line 40
    if-eqz p3, :cond_2a

    .line 41
    .line 42
    goto :goto_32

    .line 43
    :cond_2a
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 44
    .line 45
    .line 46
    move-result p3

    .line 47
    if-eq p3, p2, :cond_12

    .line 48
    .line 49
    iput p3, p4, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 50
    .line 51
    :cond_32
    :goto_32
    return-void

    .line 52
    :cond_33
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    throw p0
.end method

.method public final readMessageList(Ljava/lang/Object;ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    .registers 8

    .line 1
    const v0, 0xfffff

    .line 2
    .line 3
    .line 4
    and-int/2addr p2, v0

    .line 5
    int-to-long v0, p2

    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iget-object p1, p3, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 16
    .line 17
    iget p2, p3, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 18
    .line 19
    and-int/lit8 v0, p2, 0x7

    .line 20
    .line 21
    const/4 v1, 0x2

    .line 22
    if-ne v0, v1, :cond_38

    .line 23
    .line 24
    :cond_17
    invoke-interface {p4}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {p3, v0, p4, p5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 29
    .line 30
    .line 31
    invoke-interface {p4, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-nez v0, :cond_37

    .line 42
    .line 43
    iget v0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 44
    .line 45
    if-eqz v0, :cond_2f

    .line 46
    .line 47
    goto :goto_37

    .line 48
    :cond_2f
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-eq v0, p2, :cond_17

    .line 53
    .line 54
    iput v0, p3, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 55
    .line 56
    :cond_37
    :goto_37
    return-void

    .line 57
    :cond_38
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    throw p0
.end method

.method public final readString(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V
    .registers 7

    .line 1
    const/high16 v0, 0x20000000

    .line 2
    .line 3
    and-int/2addr v0, p1

    .line 4
    const/4 v1, 0x2

    .line 5
    const v2, 0xfffff

    .line 6
    .line 7
    .line 8
    if-eqz v0, :cond_19

    .line 9
    .line 10
    and-int p0, p1, v2

    .line 11
    .line 12
    int-to-long p0, p0

    .line 13
    invoke-virtual {p2, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 14
    .line 15
    .line 16
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 17
    .line 18
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readStringRequireUtf8()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_19
    iget-boolean p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->lite:Z

    .line 27
    .line 28
    if-eqz p0, :cond_2d

    .line 29
    .line 30
    and-int p0, p1, v2

    .line 31
    .line 32
    int-to-long p0, p0

    .line 33
    invoke-virtual {p2, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 34
    .line 35
    .line 36
    iget-object p2, p2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 37
    .line 38
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2d
    and-int p0, p1, v2

    .line 47
    .line 48
    int-to-long p0, p0

    .line 49
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    invoke-static {p3, p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public final readStringList(ILcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Ljava/lang/Object;)V
    .registers 8

    .line 1
    const/high16 v0, 0x20000000

    .line 2
    .line 3
    and-int/2addr v0, p1

    .line 4
    const/4 v1, 0x0

    .line 5
    const/4 v2, 0x1

    .line 6
    if-eqz v0, :cond_9

    .line 7
    .line 8
    move v0, v2

    .line 9
    goto :goto_a

    .line 10
    :cond_9
    move v0, v1

    .line 11
    :goto_a
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->listFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;

    .line 12
    .line 13
    const v3, 0xfffff

    .line 14
    .line 15
    .line 16
    if-eqz v0, :cond_1e

    .line 17
    .line 18
    and-int/2addr p1, v3

    .line 19
    int-to-long v0, p1

    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    invoke-static {p3, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-virtual {p2, p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readStringListInternal(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Z)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1e
    and-int/2addr p1, v3

    .line 32
    int-to-long v2, p1

    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    invoke-static {p3, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/ListFieldSchemaLite;->mutableListAt(Ljava/lang/Object;J)Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p2, p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readStringListInternal(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Z)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public final setFieldPresent(ILjava/lang/Object;)V
    .registers 7

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p1, p1, 0x2

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    const p1, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p1, p0

    .line 11
    int-to-long v0, p1

    .line 12
    const-wide/32 v2, 0xfffff

    .line 13
    .line 14
    .line 15
    cmp-long p1, v0, v2

    .line 16
    .line 17
    if-nez p1, :cond_13

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    ushr-int/lit8 p0, p0, 0x14

    .line 21
    .line 22
    const/4 p1, 0x1

    .line 23
    shl-int p0, p1, p0

    .line 24
    .line 25
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    or-int/2addr p0, p1

    .line 30
    invoke-static {p2, v0, v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final setOneofPresent(Ljava/lang/Object;II)V
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p3, p3, 0x2

    .line 4
    .line 5
    aget p0, p0, p3

    .line 6
    .line 7
    const p3, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr p0, p3

    .line 11
    int-to-long v0, p0

    .line 12
    invoke-static {p1, v0, v1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final slowPositionForFieldNumber(II)I
    .registers 7

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    div-int/lit8 v0, v0, 0x3

    .line 5
    .line 6
    add-int/lit8 v0, v0, -0x1

    .line 7
    .line 8
    :goto_7
    if-gt p2, v0, :cond_1e

    .line 9
    .line 10
    add-int v1, v0, p2

    .line 11
    .line 12
    ushr-int/lit8 v1, v1, 0x1

    .line 13
    .line 14
    mul-int/lit8 v2, v1, 0x3

    .line 15
    .line 16
    aget v3, p0, v2

    .line 17
    .line 18
    if-ne p1, v3, :cond_14

    .line 19
    .line 20
    return v2

    .line 21
    :cond_14
    if-ge p1, v3, :cond_1a

    .line 22
    .line 23
    add-int/lit8 v1, v1, -0x1

    .line 24
    .line 25
    move v0, v1

    .line 26
    goto :goto_7

    .line 27
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    move p2, v1

    .line 30
    goto :goto_7

    .line 31
    :cond_1e
    const/4 p0, -0x1

    .line 32
    return p0
.end method

.method public final storeMessageField(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p2, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setFieldPresent(ILjava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    .registers 8

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const v2, 0xfffff

    .line 8
    .line 9
    .line 10
    and-int/2addr v1, v2

    .line 11
    int-to-long v1, v1

    .line 12
    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final typeAndOffsetAt(I)I
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 2
    .line 3
    add-int/lit8 p1, p1, 0x1

    .line 4
    .line 5
    aget p0, p0, p1

    .line 6
    .line 7
    return p0
.end method

.method public final writeTo(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V
    .registers 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v6, p2

    .line 6
    .line 7
    iget-object v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->output:Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;

    .line 8
    .line 9
    iget-object v8, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->buffer:[I

    .line 10
    .line 11
    array-length v9, v8

    .line 12
    sget-object v10, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 13
    .line 14
    const v11, 0xfffff

    .line 15
    .line 16
    .line 17
    move v3, v11

    .line 18
    const/4 v2, 0x0

    .line 19
    const/4 v4, 0x0

    .line 20
    :goto_13
    if-ge v2, v9, :cond_5e5

    .line 21
    .line 22
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    aget v13, v8, v2

    .line 27
    .line 28
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->type(I)I

    .line 29
    .line 30
    .line 31
    move-result v14

    .line 32
    const/16 v15, 0x11

    .line 33
    .line 34
    if-gt v14, v15, :cond_42

    .line 35
    .line 36
    add-int/lit8 v15, v2, 0x2

    .line 37
    .line 38
    aget v15, v8, v15

    .line 39
    .line 40
    const/16 v16, 0x1

    .line 41
    .line 42
    and-int v12, v15, v11

    .line 43
    .line 44
    if-eq v12, v3, :cond_38

    .line 45
    .line 46
    if-ne v12, v11, :cond_31

    .line 47
    .line 48
    const/4 v4, 0x0

    .line 49
    goto :goto_37

    .line 50
    :cond_31
    int-to-long v3, v12

    .line 51
    invoke-virtual {v10, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    move v4, v3

    .line 56
    :goto_37
    move v3, v12

    .line 57
    :cond_38
    ushr-int/lit8 v12, v15, 0x14

    .line 58
    .line 59
    shl-int v12, v16, v12

    .line 60
    .line 61
    move/from16 v19, v12

    .line 62
    .line 63
    move v12, v5

    .line 64
    move/from16 v5, v19

    .line 65
    .line 66
    goto :goto_46

    .line 67
    :cond_42
    const/16 v16, 0x1

    .line 68
    .line 69
    move v12, v5

    .line 70
    const/4 v5, 0x0

    .line 71
    :goto_46
    and-int/2addr v12, v11

    .line 72
    int-to-long v11, v12

    .line 73
    const/16 v17, 0x3f

    .line 74
    .line 75
    const/4 v15, 0x2

    .line 76
    packed-switch v14, :pswitch_data_5f6

    .line 77
    .line 78
    .line 79
    :cond_4e
    :goto_4e
    const/4 v14, 0x0

    .line 80
    goto/16 :goto_5de

    .line 81
    .line 82
    :pswitch_51
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 83
    .line 84
    .line 85
    move-result v5

    .line 86
    if-eqz v5, :cond_4e

    .line 87
    .line 88
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v5

    .line 92
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 93
    .line 94
    .line 95
    move-result-object v11

    .line 96
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 97
    .line 98
    const/4 v12, 0x3

    .line 99
    invoke-virtual {v7, v13, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 100
    .line 101
    .line 102
    invoke-interface {v11, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V

    .line 103
    .line 104
    .line 105
    const/4 v5, 0x4

    .line 106
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 107
    .line 108
    .line 109
    goto :goto_4e

    .line 110
    :pswitch_6d
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 111
    .line 112
    .line 113
    move-result v5

    .line 114
    if-eqz v5, :cond_4e

    .line 115
    .line 116
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 117
    .line 118
    .line 119
    move-result-wide v11

    .line 120
    shl-long v14, v11, v16

    .line 121
    .line 122
    shr-long v11, v11, v17

    .line 123
    .line 124
    xor-long/2addr v11, v14

    .line 125
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 126
    .line 127
    .line 128
    goto :goto_4e

    .line 129
    :pswitch_80
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 130
    .line 131
    .line 132
    move-result v5

    .line 133
    if-eqz v5, :cond_4e

    .line 134
    .line 135
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 136
    .line 137
    .line 138
    move-result v5

    .line 139
    shl-int/lit8 v11, v5, 0x1

    .line 140
    .line 141
    shr-int/lit8 v5, v5, 0x1f

    .line 142
    .line 143
    xor-int/2addr v5, v11

    .line 144
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 145
    .line 146
    .line 147
    goto :goto_4e

    .line 148
    :pswitch_93
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 149
    .line 150
    .line 151
    move-result v5

    .line 152
    if-eqz v5, :cond_4e

    .line 153
    .line 154
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 155
    .line 156
    .line 157
    move-result-wide v11

    .line 158
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 159
    .line 160
    .line 161
    goto :goto_4e

    .line 162
    :pswitch_a1
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 163
    .line 164
    .line 165
    move-result v5

    .line 166
    if-eqz v5, :cond_4e

    .line 167
    .line 168
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 169
    .line 170
    .line 171
    move-result v5

    .line 172
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 173
    .line 174
    .line 175
    goto :goto_4e

    .line 176
    :pswitch_af
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 177
    .line 178
    .line 179
    move-result v5

    .line 180
    if-eqz v5, :cond_4e

    .line 181
    .line 182
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 183
    .line 184
    .line 185
    move-result v5

    .line 186
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 187
    .line 188
    .line 189
    goto :goto_4e

    .line 190
    :pswitch_bd
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 191
    .line 192
    .line 193
    move-result v5

    .line 194
    if-eqz v5, :cond_4e

    .line 195
    .line 196
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 197
    .line 198
    .line 199
    move-result v5

    .line 200
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 201
    .line 202
    .line 203
    goto :goto_4e

    .line 204
    :pswitch_cb
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 205
    .line 206
    .line 207
    move-result v5

    .line 208
    if-eqz v5, :cond_4e

    .line 209
    .line 210
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    move-result-object v5

    .line 214
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 215
    .line 216
    invoke-virtual {v7, v13, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v7, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V

    .line 220
    .line 221
    .line 222
    goto/16 :goto_4e

    .line 223
    .line 224
    :pswitch_df
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 225
    .line 226
    .line 227
    move-result v5

    .line 228
    if-eqz v5, :cond_4e

    .line 229
    .line 230
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    move-result-object v5

    .line 234
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 235
    .line 236
    .line 237
    move-result-object v11

    .line 238
    invoke-virtual {v6, v13, v5, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)V

    .line 239
    .line 240
    .line 241
    goto/16 :goto_4e

    .line 242
    .line 243
    :pswitch_f2
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 244
    .line 245
    .line 246
    move-result v5

    .line 247
    if-eqz v5, :cond_4e

    .line 248
    .line 249
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 250
    .line 251
    .line 252
    move-result-object v5

    .line 253
    instance-of v11, v5, Ljava/lang/String;

    .line 254
    .line 255
    if-eqz v11, :cond_10a

    .line 256
    .line 257
    check-cast v5, Ljava/lang/String;

    .line 258
    .line 259
    invoke-virtual {v7, v13, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 260
    .line 261
    .line 262
    invoke-virtual {v7, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 263
    .line 264
    .line 265
    goto/16 :goto_4e

    .line 266
    .line 267
    :cond_10a
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 268
    .line 269
    invoke-virtual {v7, v13, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 270
    .line 271
    .line 272
    invoke-virtual {v7, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V

    .line 273
    .line 274
    .line 275
    goto/16 :goto_4e

    .line 276
    .line 277
    :pswitch_114
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 278
    .line 279
    .line 280
    move-result v5

    .line 281
    if-eqz v5, :cond_4e

    .line 282
    .line 283
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v5

    .line 287
    check-cast v5, Ljava/lang/Boolean;

    .line 288
    .line 289
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 290
    .line 291
    .line 292
    move-result v5

    .line 293
    const/4 v11, 0x0

    .line 294
    invoke-virtual {v7, v13, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 295
    .line 296
    .line 297
    int-to-byte v5, v5

    .line 298
    invoke-virtual {v7, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 299
    .line 300
    .line 301
    goto/16 :goto_4e

    .line 302
    .line 303
    :pswitch_12e
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 304
    .line 305
    .line 306
    move-result v5

    .line 307
    if-eqz v5, :cond_4e

    .line 308
    .line 309
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 310
    .line 311
    .line 312
    move-result v5

    .line 313
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 314
    .line 315
    .line 316
    goto/16 :goto_4e

    .line 317
    .line 318
    :pswitch_13d
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 319
    .line 320
    .line 321
    move-result v5

    .line 322
    if-eqz v5, :cond_4e

    .line 323
    .line 324
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 325
    .line 326
    .line 327
    move-result-wide v11

    .line 328
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 329
    .line 330
    .line 331
    goto/16 :goto_4e

    .line 332
    .line 333
    :pswitch_14c
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 334
    .line 335
    .line 336
    move-result v5

    .line 337
    if-eqz v5, :cond_4e

    .line 338
    .line 339
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    .line 340
    .line 341
    .line 342
    move-result v5

    .line 343
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 344
    .line 345
    .line 346
    goto/16 :goto_4e

    .line 347
    .line 348
    :pswitch_15b
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 349
    .line 350
    .line 351
    move-result v5

    .line 352
    if-eqz v5, :cond_4e

    .line 353
    .line 354
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 355
    .line 356
    .line 357
    move-result-wide v11

    .line 358
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 359
    .line 360
    .line 361
    goto/16 :goto_4e

    .line 362
    .line 363
    :pswitch_16a
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 364
    .line 365
    .line 366
    move-result v5

    .line 367
    if-eqz v5, :cond_4e

    .line 368
    .line 369
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    .line 370
    .line 371
    .line 372
    move-result-wide v11

    .line 373
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 374
    .line 375
    .line 376
    goto/16 :goto_4e

    .line 377
    .line 378
    :pswitch_179
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 379
    .line 380
    .line 381
    move-result v5

    .line 382
    if-eqz v5, :cond_4e

    .line 383
    .line 384
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 385
    .line 386
    .line 387
    move-result-object v5

    .line 388
    check-cast v5, Ljava/lang/Float;

    .line 389
    .line 390
    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    .line 391
    .line 392
    .line 393
    move-result v5

    .line 394
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 395
    .line 396
    .line 397
    move-result v5

    .line 398
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 399
    .line 400
    .line 401
    goto/16 :goto_4e

    .line 402
    .line 403
    :pswitch_192
    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    .line 404
    .line 405
    .line 406
    move-result v5

    .line 407
    if-eqz v5, :cond_4e

    .line 408
    .line 409
    invoke-static {v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 410
    .line 411
    .line 412
    move-result-object v5

    .line 413
    check-cast v5, Ljava/lang/Double;

    .line 414
    .line 415
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    .line 416
    .line 417
    .line 418
    move-result-wide v11

    .line 419
    invoke-static {v11, v12}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 420
    .line 421
    .line 422
    move-result-wide v11

    .line 423
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 424
    .line 425
    .line 426
    goto/16 :goto_4e

    .line 427
    .line 428
    :pswitch_1ab
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v5

    .line 432
    iget-object v11, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->mapFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldSchemaLite;

    .line 433
    .line 434
    if-eqz v5, :cond_203

    .line 435
    .line 436
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    .line 437
    .line 438
    .line 439
    move-result-object v12

    .line 440
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 441
    .line 442
    .line 443
    check-cast v12, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 444
    .line 445
    iget-object v11, v12, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->metadata:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;

    .line 446
    .line 447
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 448
    .line 449
    invoke-virtual {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->entrySet()Ljava/util/Set;

    .line 450
    .line 451
    .line 452
    move-result-object v5

    .line 453
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 454
    .line 455
    .line 456
    move-result-object v5

    .line 457
    :goto_1c8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 458
    .line 459
    .line 460
    move-result v12

    .line 461
    if-eqz v12, :cond_203

    .line 462
    .line 463
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 464
    .line 465
    .line 466
    move-result-object v12

    .line 467
    check-cast v12, Ljava/util/Map$Entry;

    .line 468
    .line 469
    invoke-virtual {v7, v13, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 470
    .line 471
    .line 472
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 473
    .line 474
    .line 475
    move-result-object v14

    .line 476
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 477
    .line 478
    .line 479
    move-result-object v15

    .line 480
    invoke-static {v11, v14, v15}, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->computeSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    .line 481
    .line 482
    .line 483
    move-result v14

    .line 484
    invoke-virtual {v7, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32NoTag(I)V

    .line 485
    .line 486
    .line 487
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 488
    .line 489
    .line 490
    move-result-object v14

    .line 491
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 492
    .line 493
    .line 494
    move-result-object v12

    .line 495
    iget-object v15, v11, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->keyType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 496
    .line 497
    move/from16 v18, v3

    .line 498
    .line 499
    move/from16 v3, v16

    .line 500
    .line 501
    invoke-static {v7, v15, v3, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->writeElement(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V

    .line 502
    .line 503
    .line 504
    iget-object v3, v11, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 505
    .line 506
    const/4 v14, 0x2

    .line 507
    invoke-static {v7, v3, v14, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->writeElement(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;ILjava/lang/Object;)V

    .line 508
    .line 509
    .line 510
    move v15, v14

    .line 511
    move/from16 v3, v18

    .line 512
    .line 513
    const/16 v16, 0x1

    .line 514
    .line 515
    goto :goto_1c8

    .line 516
    :cond_203
    move/from16 v18, v3

    .line 517
    .line 518
    :cond_205
    :goto_205
    move/from16 v3, v18

    .line 519
    .line 520
    goto/16 :goto_4e

    .line 521
    .line 522
    :pswitch_209
    move/from16 v18, v3

    .line 523
    .line 524
    aget v3, v8, v2

    .line 525
    .line 526
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 527
    .line 528
    .line 529
    move-result-object v5

    .line 530
    check-cast v5, Ljava/util/List;

    .line 531
    .line 532
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 533
    .line 534
    .line 535
    move-result-object v11

    .line 536
    sget-object v12, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 537
    .line 538
    if-eqz v5, :cond_205

    .line 539
    .line 540
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 541
    .line 542
    .line 543
    move-result v12

    .line 544
    if-nez v12, :cond_205

    .line 545
    .line 546
    const/4 v12, 0x0

    .line 547
    :goto_222
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 548
    .line 549
    .line 550
    move-result v13

    .line 551
    if-ge v12, v13, :cond_205

    .line 552
    .line 553
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 554
    .line 555
    .line 556
    move-result-object v13

    .line 557
    check-cast v13, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 558
    .line 559
    const/4 v14, 0x3

    .line 560
    invoke-virtual {v7, v3, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 561
    .line 562
    .line 563
    invoke-interface {v11, v13, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V

    .line 564
    .line 565
    .line 566
    const/4 v13, 0x4

    .line 567
    invoke-virtual {v7, v3, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 568
    .line 569
    .line 570
    add-int/lit8 v12, v12, 0x1

    .line 571
    .line 572
    goto :goto_222

    .line 573
    :pswitch_23c
    move/from16 v18, v3

    .line 574
    .line 575
    aget v3, v8, v2

    .line 576
    .line 577
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 578
    .line 579
    .line 580
    move-result-object v5

    .line 581
    check-cast v5, Ljava/util/List;

    .line 582
    .line 583
    const/4 v13, 0x1

    .line 584
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 585
    .line 586
    .line 587
    goto :goto_205

    .line 588
    :pswitch_24b
    move/from16 v18, v3

    .line 589
    .line 590
    move/from16 v13, v16

    .line 591
    .line 592
    aget v3, v8, v2

    .line 593
    .line 594
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 595
    .line 596
    .line 597
    move-result-object v5

    .line 598
    check-cast v5, Ljava/util/List;

    .line 599
    .line 600
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 601
    .line 602
    .line 603
    goto :goto_205

    .line 604
    :pswitch_25b
    move/from16 v18, v3

    .line 605
    .line 606
    move/from16 v13, v16

    .line 607
    .line 608
    aget v3, v8, v2

    .line 609
    .line 610
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 611
    .line 612
    .line 613
    move-result-object v5

    .line 614
    check-cast v5, Ljava/util/List;

    .line 615
    .line 616
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 617
    .line 618
    .line 619
    goto :goto_205

    .line 620
    :pswitch_26b
    move/from16 v18, v3

    .line 621
    .line 622
    move/from16 v13, v16

    .line 623
    .line 624
    aget v3, v8, v2

    .line 625
    .line 626
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 627
    .line 628
    .line 629
    move-result-object v5

    .line 630
    check-cast v5, Ljava/util/List;

    .line 631
    .line 632
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 633
    .line 634
    .line 635
    goto :goto_205

    .line 636
    :pswitch_27b
    move/from16 v18, v3

    .line 637
    .line 638
    move/from16 v13, v16

    .line 639
    .line 640
    aget v3, v8, v2

    .line 641
    .line 642
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 643
    .line 644
    .line 645
    move-result-object v5

    .line 646
    check-cast v5, Ljava/util/List;

    .line 647
    .line 648
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 649
    .line 650
    .line 651
    goto/16 :goto_205

    .line 652
    .line 653
    :pswitch_28c
    move/from16 v18, v3

    .line 654
    .line 655
    move/from16 v13, v16

    .line 656
    .line 657
    aget v3, v8, v2

    .line 658
    .line 659
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 660
    .line 661
    .line 662
    move-result-object v5

    .line 663
    check-cast v5, Ljava/util/List;

    .line 664
    .line 665
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 666
    .line 667
    .line 668
    goto/16 :goto_205

    .line 669
    .line 670
    :pswitch_29d
    move/from16 v18, v3

    .line 671
    .line 672
    move/from16 v13, v16

    .line 673
    .line 674
    aget v3, v8, v2

    .line 675
    .line 676
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 677
    .line 678
    .line 679
    move-result-object v5

    .line 680
    check-cast v5, Ljava/util/List;

    .line 681
    .line 682
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 683
    .line 684
    .line 685
    goto/16 :goto_205

    .line 686
    .line 687
    :pswitch_2ae
    move/from16 v18, v3

    .line 688
    .line 689
    move/from16 v13, v16

    .line 690
    .line 691
    aget v3, v8, v2

    .line 692
    .line 693
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 694
    .line 695
    .line 696
    move-result-object v5

    .line 697
    check-cast v5, Ljava/util/List;

    .line 698
    .line 699
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 700
    .line 701
    .line 702
    goto/16 :goto_205

    .line 703
    .line 704
    :pswitch_2bf
    move/from16 v18, v3

    .line 705
    .line 706
    move/from16 v13, v16

    .line 707
    .line 708
    aget v3, v8, v2

    .line 709
    .line 710
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 711
    .line 712
    .line 713
    move-result-object v5

    .line 714
    check-cast v5, Ljava/util/List;

    .line 715
    .line 716
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 717
    .line 718
    .line 719
    goto/16 :goto_205

    .line 720
    .line 721
    :pswitch_2d0
    move/from16 v18, v3

    .line 722
    .line 723
    move/from16 v13, v16

    .line 724
    .line 725
    aget v3, v8, v2

    .line 726
    .line 727
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 728
    .line 729
    .line 730
    move-result-object v5

    .line 731
    check-cast v5, Ljava/util/List;

    .line 732
    .line 733
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 734
    .line 735
    .line 736
    goto/16 :goto_205

    .line 737
    .line 738
    :pswitch_2e1
    move/from16 v18, v3

    .line 739
    .line 740
    move/from16 v13, v16

    .line 741
    .line 742
    aget v3, v8, v2

    .line 743
    .line 744
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 745
    .line 746
    .line 747
    move-result-object v5

    .line 748
    check-cast v5, Ljava/util/List;

    .line 749
    .line 750
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 751
    .line 752
    .line 753
    goto/16 :goto_205

    .line 754
    .line 755
    :pswitch_2f2
    move/from16 v18, v3

    .line 756
    .line 757
    move/from16 v13, v16

    .line 758
    .line 759
    aget v3, v8, v2

    .line 760
    .line 761
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 762
    .line 763
    .line 764
    move-result-object v5

    .line 765
    check-cast v5, Ljava/util/List;

    .line 766
    .line 767
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 768
    .line 769
    .line 770
    goto/16 :goto_205

    .line 771
    .line 772
    :pswitch_303
    move/from16 v18, v3

    .line 773
    .line 774
    move/from16 v13, v16

    .line 775
    .line 776
    aget v3, v8, v2

    .line 777
    .line 778
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 779
    .line 780
    .line 781
    move-result-object v5

    .line 782
    check-cast v5, Ljava/util/List;

    .line 783
    .line 784
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 785
    .line 786
    .line 787
    goto/16 :goto_205

    .line 788
    .line 789
    :pswitch_314
    move/from16 v18, v3

    .line 790
    .line 791
    move/from16 v13, v16

    .line 792
    .line 793
    aget v3, v8, v2

    .line 794
    .line 795
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 796
    .line 797
    .line 798
    move-result-object v5

    .line 799
    check-cast v5, Ljava/util/List;

    .line 800
    .line 801
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 802
    .line 803
    .line 804
    goto/16 :goto_205

    .line 805
    .line 806
    :pswitch_325
    move/from16 v18, v3

    .line 807
    .line 808
    aget v3, v8, v2

    .line 809
    .line 810
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 811
    .line 812
    .line 813
    move-result-object v5

    .line 814
    check-cast v5, Ljava/util/List;

    .line 815
    .line 816
    const/4 v13, 0x0

    .line 817
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 818
    .line 819
    .line 820
    :goto_333
    move v14, v13

    .line 821
    move/from16 v3, v18

    .line 822
    .line 823
    goto/16 :goto_5de

    .line 824
    .line 825
    :pswitch_338
    move/from16 v18, v3

    .line 826
    .line 827
    const/4 v13, 0x0

    .line 828
    aget v3, v8, v2

    .line 829
    .line 830
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 831
    .line 832
    .line 833
    move-result-object v5

    .line 834
    check-cast v5, Ljava/util/List;

    .line 835
    .line 836
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 837
    .line 838
    .line 839
    goto :goto_333

    .line 840
    :pswitch_347
    move/from16 v18, v3

    .line 841
    .line 842
    const/4 v13, 0x0

    .line 843
    aget v3, v8, v2

    .line 844
    .line 845
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 846
    .line 847
    .line 848
    move-result-object v5

    .line 849
    check-cast v5, Ljava/util/List;

    .line 850
    .line 851
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 852
    .line 853
    .line 854
    goto :goto_333

    .line 855
    :pswitch_356
    move/from16 v18, v3

    .line 856
    .line 857
    const/4 v13, 0x0

    .line 858
    aget v3, v8, v2

    .line 859
    .line 860
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 861
    .line 862
    .line 863
    move-result-object v5

    .line 864
    check-cast v5, Ljava/util/List;

    .line 865
    .line 866
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 867
    .line 868
    .line 869
    goto :goto_333

    .line 870
    :pswitch_365
    move/from16 v18, v3

    .line 871
    .line 872
    const/4 v13, 0x0

    .line 873
    aget v3, v8, v2

    .line 874
    .line 875
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 876
    .line 877
    .line 878
    move-result-object v5

    .line 879
    check-cast v5, Ljava/util/List;

    .line 880
    .line 881
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 882
    .line 883
    .line 884
    goto :goto_333

    .line 885
    :pswitch_374
    move/from16 v18, v3

    .line 886
    .line 887
    const/4 v13, 0x0

    .line 888
    aget v3, v8, v2

    .line 889
    .line 890
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 891
    .line 892
    .line 893
    move-result-object v5

    .line 894
    check-cast v5, Ljava/util/List;

    .line 895
    .line 896
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 897
    .line 898
    .line 899
    goto :goto_333

    .line 900
    :pswitch_383
    move/from16 v18, v3

    .line 901
    .line 902
    aget v3, v8, v2

    .line 903
    .line 904
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 905
    .line 906
    .line 907
    move-result-object v5

    .line 908
    check-cast v5, Ljava/util/List;

    .line 909
    .line 910
    sget-object v11, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 911
    .line 912
    if-eqz v5, :cond_205

    .line 913
    .line 914
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 915
    .line 916
    .line 917
    move-result v11

    .line 918
    if-nez v11, :cond_205

    .line 919
    .line 920
    const/4 v11, 0x0

    .line 921
    :goto_398
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 922
    .line 923
    .line 924
    move-result v12

    .line 925
    if-ge v11, v12, :cond_205

    .line 926
    .line 927
    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 928
    .line 929
    .line 930
    move-result-object v12

    .line 931
    check-cast v12, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 932
    .line 933
    const/4 v14, 0x2

    .line 934
    invoke-virtual {v7, v3, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 935
    .line 936
    .line 937
    invoke-virtual {v7, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V

    .line 938
    .line 939
    .line 940
    add-int/lit8 v11, v11, 0x1

    .line 941
    .line 942
    goto :goto_398

    .line 943
    :pswitch_3ae
    move/from16 v18, v3

    .line 944
    .line 945
    aget v3, v8, v2

    .line 946
    .line 947
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 948
    .line 949
    .line 950
    move-result-object v5

    .line 951
    check-cast v5, Ljava/util/List;

    .line 952
    .line 953
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 954
    .line 955
    .line 956
    move-result-object v11

    .line 957
    sget-object v12, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 958
    .line 959
    if-eqz v5, :cond_205

    .line 960
    .line 961
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 962
    .line 963
    .line 964
    move-result v12

    .line 965
    if-nez v12, :cond_205

    .line 966
    .line 967
    const/4 v12, 0x0

    .line 968
    :goto_3c7
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 969
    .line 970
    .line 971
    move-result v13

    .line 972
    if-ge v12, v13, :cond_205

    .line 973
    .line 974
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 975
    .line 976
    .line 977
    move-result-object v13

    .line 978
    invoke-virtual {v6, v3, v13, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)V

    .line 979
    .line 980
    .line 981
    add-int/lit8 v12, v12, 0x1

    .line 982
    .line 983
    goto :goto_3c7

    .line 984
    :pswitch_3d7
    move/from16 v18, v3

    .line 985
    .line 986
    aget v3, v8, v2

    .line 987
    .line 988
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 989
    .line 990
    .line 991
    move-result-object v5

    .line 992
    check-cast v5, Ljava/util/List;

    .line 993
    .line 994
    sget-object v11, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->GENERATED_MESSAGE_CLASS:Ljava/lang/Class;

    .line 995
    .line 996
    if-eqz v5, :cond_205

    .line 997
    .line 998
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 999
    .line 1000
    .line 1001
    move-result v11

    .line 1002
    if-nez v11, :cond_205

    .line 1003
    .line 1004
    const/4 v11, 0x0

    .line 1005
    :goto_3ec
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 1006
    .line 1007
    .line 1008
    move-result v12

    .line 1009
    if-ge v11, v12, :cond_205

    .line 1010
    .line 1011
    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1012
    .line 1013
    .line 1014
    move-result-object v12

    .line 1015
    check-cast v12, Ljava/lang/String;

    .line 1016
    .line 1017
    const/4 v14, 0x2

    .line 1018
    invoke-virtual {v7, v3, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1019
    .line 1020
    .line 1021
    invoke-virtual {v7, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 1022
    .line 1023
    .line 1024
    add-int/lit8 v11, v11, 0x1

    .line 1025
    .line 1026
    goto :goto_3ec

    .line 1027
    :pswitch_402
    move/from16 v18, v3

    .line 1028
    .line 1029
    aget v3, v8, v2

    .line 1030
    .line 1031
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1032
    .line 1033
    .line 1034
    move-result-object v5

    .line 1035
    check-cast v5, Ljava/util/List;

    .line 1036
    .line 1037
    const/4 v13, 0x0

    .line 1038
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1039
    .line 1040
    .line 1041
    goto/16 :goto_333

    .line 1042
    .line 1043
    :pswitch_412
    move/from16 v18, v3

    .line 1044
    .line 1045
    const/4 v13, 0x0

    .line 1046
    aget v3, v8, v2

    .line 1047
    .line 1048
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1049
    .line 1050
    .line 1051
    move-result-object v5

    .line 1052
    check-cast v5, Ljava/util/List;

    .line 1053
    .line 1054
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1055
    .line 1056
    .line 1057
    goto/16 :goto_333

    .line 1058
    .line 1059
    :pswitch_422
    move/from16 v18, v3

    .line 1060
    .line 1061
    const/4 v13, 0x0

    .line 1062
    aget v3, v8, v2

    .line 1063
    .line 1064
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v5

    .line 1068
    check-cast v5, Ljava/util/List;

    .line 1069
    .line 1070
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1071
    .line 1072
    .line 1073
    goto/16 :goto_333

    .line 1074
    .line 1075
    :pswitch_432
    move/from16 v18, v3

    .line 1076
    .line 1077
    const/4 v13, 0x0

    .line 1078
    aget v3, v8, v2

    .line 1079
    .line 1080
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1081
    .line 1082
    .line 1083
    move-result-object v5

    .line 1084
    check-cast v5, Ljava/util/List;

    .line 1085
    .line 1086
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1087
    .line 1088
    .line 1089
    goto/16 :goto_333

    .line 1090
    .line 1091
    :pswitch_442
    move/from16 v18, v3

    .line 1092
    .line 1093
    const/4 v13, 0x0

    .line 1094
    aget v3, v8, v2

    .line 1095
    .line 1096
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1097
    .line 1098
    .line 1099
    move-result-object v5

    .line 1100
    check-cast v5, Ljava/util/List;

    .line 1101
    .line 1102
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1103
    .line 1104
    .line 1105
    goto/16 :goto_333

    .line 1106
    .line 1107
    :pswitch_452
    move/from16 v18, v3

    .line 1108
    .line 1109
    const/4 v13, 0x0

    .line 1110
    aget v3, v8, v2

    .line 1111
    .line 1112
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v5

    .line 1116
    check-cast v5, Ljava/util/List;

    .line 1117
    .line 1118
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1119
    .line 1120
    .line 1121
    goto/16 :goto_333

    .line 1122
    .line 1123
    :pswitch_462
    move/from16 v18, v3

    .line 1124
    .line 1125
    const/4 v13, 0x0

    .line 1126
    aget v3, v8, v2

    .line 1127
    .line 1128
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1129
    .line 1130
    .line 1131
    move-result-object v5

    .line 1132
    check-cast v5, Ljava/util/List;

    .line 1133
    .line 1134
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1135
    .line 1136
    .line 1137
    goto/16 :goto_333

    .line 1138
    .line 1139
    :pswitch_472
    move/from16 v18, v3

    .line 1140
    .line 1141
    const/4 v13, 0x0

    .line 1142
    aget v3, v8, v2

    .line 1143
    .line 1144
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1145
    .line 1146
    .line 1147
    move-result-object v5

    .line 1148
    check-cast v5, Ljava/util/List;

    .line 1149
    .line 1150
    invoke-static {v3, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;Z)V

    .line 1151
    .line 1152
    .line 1153
    goto/16 :goto_333

    .line 1154
    .line 1155
    :pswitch_482
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1156
    .line 1157
    .line 1158
    move-result v5

    .line 1159
    if-eqz v5, :cond_4e

    .line 1160
    .line 1161
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1162
    .line 1163
    .line 1164
    move-result-object v5

    .line 1165
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 1166
    .line 1167
    .line 1168
    move-result-object v11

    .line 1169
    check-cast v5, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;

    .line 1170
    .line 1171
    const/4 v14, 0x3

    .line 1172
    invoke-virtual {v7, v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1173
    .line 1174
    .line 1175
    invoke-interface {v11, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V

    .line 1176
    .line 1177
    .line 1178
    const/4 v5, 0x4

    .line 1179
    invoke-virtual {v7, v13, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1180
    .line 1181
    .line 1182
    goto/16 :goto_4e

    .line 1183
    .line 1184
    :pswitch_49f
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1185
    .line 1186
    .line 1187
    move-result v5

    .line 1188
    if-eqz v5, :cond_4b3

    .line 1189
    .line 1190
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1191
    .line 1192
    .line 1193
    move-result-wide v11

    .line 1194
    const/16 v16, 0x1

    .line 1195
    .line 1196
    shl-long v14, v11, v16

    .line 1197
    .line 1198
    shr-long v11, v11, v17

    .line 1199
    .line 1200
    xor-long/2addr v11, v14

    .line 1201
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 1202
    .line 1203
    .line 1204
    :cond_4b3
    :goto_4b3
    const/4 v14, 0x0

    .line 1205
    :cond_4b4
    :goto_4b4
    move-object/from16 v0, p0

    .line 1206
    .line 1207
    goto/16 :goto_5de

    .line 1208
    .line 1209
    :pswitch_4b8
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1210
    .line 1211
    .line 1212
    move-result v5

    .line 1213
    if-eqz v5, :cond_4b3

    .line 1214
    .line 1215
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1216
    .line 1217
    .line 1218
    move-result v0

    .line 1219
    shl-int/lit8 v5, v0, 0x1

    .line 1220
    .line 1221
    shr-int/lit8 v0, v0, 0x1f

    .line 1222
    .line 1223
    xor-int/2addr v0, v5

    .line 1224
    invoke-virtual {v7, v13, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1225
    .line 1226
    .line 1227
    goto :goto_4b3

    .line 1228
    :pswitch_4cb
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1229
    .line 1230
    .line 1231
    move-result v5

    .line 1232
    if-eqz v5, :cond_4b3

    .line 1233
    .line 1234
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1235
    .line 1236
    .line 1237
    move-result-wide v11

    .line 1238
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 1239
    .line 1240
    .line 1241
    goto :goto_4b3

    .line 1242
    :pswitch_4d9
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1243
    .line 1244
    .line 1245
    move-result v5

    .line 1246
    if-eqz v5, :cond_4b3

    .line 1247
    .line 1248
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1249
    .line 1250
    .line 1251
    move-result v0

    .line 1252
    invoke-virtual {v7, v13, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 1253
    .line 1254
    .line 1255
    goto :goto_4b3

    .line 1256
    :pswitch_4e7
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1257
    .line 1258
    .line 1259
    move-result v5

    .line 1260
    if-eqz v5, :cond_4b3

    .line 1261
    .line 1262
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1263
    .line 1264
    .line 1265
    move-result v0

    .line 1266
    invoke-virtual {v7, v13, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 1267
    .line 1268
    .line 1269
    goto :goto_4b3

    .line 1270
    :pswitch_4f5
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1271
    .line 1272
    .line 1273
    move-result v5

    .line 1274
    if-eqz v5, :cond_4b3

    .line 1275
    .line 1276
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1277
    .line 1278
    .line 1279
    move-result v0

    .line 1280
    invoke-virtual {v7, v13, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt32(II)V

    .line 1281
    .line 1282
    .line 1283
    goto :goto_4b3

    .line 1284
    :pswitch_503
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1285
    .line 1286
    .line 1287
    move-result v5

    .line 1288
    if-eqz v5, :cond_4b3

    .line 1289
    .line 1290
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1291
    .line 1292
    .line 1293
    move-result-object v0

    .line 1294
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1295
    .line 1296
    const/4 v14, 0x2

    .line 1297
    invoke-virtual {v7, v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1298
    .line 1299
    .line 1300
    invoke-virtual {v7, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V

    .line 1301
    .line 1302
    .line 1303
    goto :goto_4b3

    .line 1304
    :pswitch_517
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1305
    .line 1306
    .line 1307
    move-result v5

    .line 1308
    if-eqz v5, :cond_4e

    .line 1309
    .line 1310
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1311
    .line 1312
    .line 1313
    move-result-object v5

    .line 1314
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 1315
    .line 1316
    .line 1317
    move-result-object v11

    .line 1318
    invoke-virtual {v6, v13, v5, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;->writeMessage(ILjava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)V

    .line 1319
    .line 1320
    .line 1321
    goto/16 :goto_4e

    .line 1322
    .line 1323
    :pswitch_52a
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1324
    .line 1325
    .line 1326
    move-result v5

    .line 1327
    if-eqz v5, :cond_4b3

    .line 1328
    .line 1329
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 1330
    .line 1331
    .line 1332
    move-result-object v0

    .line 1333
    instance-of v5, v0, Ljava/lang/String;

    .line 1334
    .line 1335
    if-eqz v5, :cond_543

    .line 1336
    .line 1337
    check-cast v0, Ljava/lang/String;

    .line 1338
    .line 1339
    const/4 v14, 0x2

    .line 1340
    invoke-virtual {v7, v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1341
    .line 1342
    .line 1343
    invoke-virtual {v7, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeStringNoTag(Ljava/lang/String;)V

    .line 1344
    .line 1345
    .line 1346
    goto/16 :goto_4b3

    .line 1347
    .line 1348
    :cond_543
    const/4 v14, 0x2

    .line 1349
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 1350
    .line 1351
    invoke-virtual {v7, v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1352
    .line 1353
    .line 1354
    invoke-virtual {v7, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeBytesNoTag(Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;)V

    .line 1355
    .line 1356
    .line 1357
    goto/16 :goto_4b3

    .line 1358
    .line 1359
    :pswitch_54e
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1360
    .line 1361
    .line 1362
    move-result v5

    .line 1363
    if-eqz v5, :cond_4b3

    .line 1364
    .line 1365
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 1366
    .line 1367
    invoke-virtual {v0, v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getBoolean(Ljava/lang/Object;J)Z

    .line 1368
    .line 1369
    .line 1370
    move-result v0

    .line 1371
    const/4 v14, 0x0

    .line 1372
    invoke-virtual {v7, v13, v14}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeTag(II)V

    .line 1373
    .line 1374
    .line 1375
    int-to-byte v0, v0

    .line 1376
    invoke-virtual {v7, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->write(B)V

    .line 1377
    .line 1378
    .line 1379
    goto/16 :goto_4b4

    .line 1380
    .line 1381
    :pswitch_564
    const/4 v14, 0x0

    .line 1382
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1383
    .line 1384
    .line 1385
    move-result v5

    .line 1386
    if-eqz v5, :cond_4b4

    .line 1387
    .line 1388
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1389
    .line 1390
    .line 1391
    move-result v0

    .line 1392
    invoke-virtual {v7, v13, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 1393
    .line 1394
    .line 1395
    goto/16 :goto_4b4

    .line 1396
    .line 1397
    :pswitch_574
    const/4 v14, 0x0

    .line 1398
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1399
    .line 1400
    .line 1401
    move-result v5

    .line 1402
    if-eqz v5, :cond_4b4

    .line 1403
    .line 1404
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1405
    .line 1406
    .line 1407
    move-result-wide v11

    .line 1408
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 1409
    .line 1410
    .line 1411
    goto/16 :goto_4b4

    .line 1412
    .line 1413
    :pswitch_584
    const/4 v14, 0x0

    .line 1414
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1415
    .line 1416
    .line 1417
    move-result v5

    .line 1418
    if-eqz v5, :cond_4b4

    .line 1419
    .line 1420
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 1421
    .line 1422
    .line 1423
    move-result v0

    .line 1424
    invoke-virtual {v7, v13, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeInt32(II)V

    .line 1425
    .line 1426
    .line 1427
    goto/16 :goto_4b4

    .line 1428
    .line 1429
    :pswitch_594
    const/4 v14, 0x0

    .line 1430
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1431
    .line 1432
    .line 1433
    move-result v5

    .line 1434
    if-eqz v5, :cond_4b4

    .line 1435
    .line 1436
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1437
    .line 1438
    .line 1439
    move-result-wide v11

    .line 1440
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 1441
    .line 1442
    .line 1443
    goto/16 :goto_4b4

    .line 1444
    .line 1445
    :pswitch_5a4
    const/4 v14, 0x0

    .line 1446
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1447
    .line 1448
    .line 1449
    move-result v5

    .line 1450
    if-eqz v5, :cond_4b4

    .line 1451
    .line 1452
    invoke-virtual {v10, v1, v11, v12}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 1453
    .line 1454
    .line 1455
    move-result-wide v11

    .line 1456
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeUInt64(IJ)V

    .line 1457
    .line 1458
    .line 1459
    goto/16 :goto_4b4

    .line 1460
    .line 1461
    :pswitch_5b4
    const/4 v14, 0x0

    .line 1462
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1463
    .line 1464
    .line 1465
    move-result v5

    .line 1466
    if-eqz v5, :cond_4b4

    .line 1467
    .line 1468
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 1469
    .line 1470
    invoke-virtual {v0, v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getFloat(Ljava/lang/Object;J)F

    .line 1471
    .line 1472
    .line 1473
    move-result v0

    .line 1474
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    .line 1475
    .line 1476
    .line 1477
    move-result v0

    .line 1478
    invoke-virtual {v7, v13, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed32(II)V

    .line 1479
    .line 1480
    .line 1481
    goto/16 :goto_4b4

    .line 1482
    .line 1483
    :pswitch_5ca
    const/4 v14, 0x0

    .line 1484
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    .line 1485
    .line 1486
    .line 1487
    move-result v5

    .line 1488
    if-eqz v5, :cond_5de

    .line 1489
    .line 1490
    sget-object v5, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 1491
    .line 1492
    invoke-virtual {v5, v1, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->getDouble(Ljava/lang/Object;J)D

    .line 1493
    .line 1494
    .line 1495
    move-result-wide v11

    .line 1496
    invoke-static {v11, v12}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 1497
    .line 1498
    .line 1499
    move-result-wide v11

    .line 1500
    invoke-virtual {v7, v13, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->writeFixed64(IJ)V

    .line 1501
    .line 1502
    .line 1503
    :cond_5de
    :goto_5de
    add-int/lit8 v2, v2, 0x3

    .line 1504
    .line 1505
    const v11, 0xfffff

    .line 1506
    .line 1507
    .line 1508
    goto/16 :goto_13

    .line 1509
    .line 1510
    :cond_5e5
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 1511
    .line 1512
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 1513
    .line 1514
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1515
    .line 1516
    .line 1517
    move-object v0, v1

    .line 1518
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1519
    .line 1520
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 1521
    .line 1522
    invoke-virtual {v0, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->writeTo(Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V

    .line 1523
    .line 1524
    .line 1525
    return-void

    .line 1526
    nop

    :pswitch_data_5f6
    .packed-switch 0x0
        :pswitch_5ca
        :pswitch_5b4
        :pswitch_5a4
        :pswitch_594
        :pswitch_584
        :pswitch_574
        :pswitch_564
        :pswitch_54e
        :pswitch_52a
        :pswitch_517
        :pswitch_503
        :pswitch_4f5
        :pswitch_4e7
        :pswitch_4d9
        :pswitch_4cb
        :pswitch_4b8
        :pswitch_49f
        :pswitch_482
        :pswitch_472
        :pswitch_462
        :pswitch_452
        :pswitch_442
        :pswitch_432
        :pswitch_422
        :pswitch_412
        :pswitch_402
        :pswitch_3d7
        :pswitch_3ae
        :pswitch_383
        :pswitch_374
        :pswitch_365
        :pswitch_356
        :pswitch_347
        :pswitch_338
        :pswitch_325
        :pswitch_314
        :pswitch_303
        :pswitch_2f2
        :pswitch_2e1
        :pswitch_2d0
        :pswitch_2bf
        :pswitch_2ae
        :pswitch_29d
        :pswitch_28c
        :pswitch_27b
        :pswitch_26b
        :pswitch_25b
        :pswitch_24b
        :pswitch_23c
        :pswitch_209
        :pswitch_1ab
        :pswitch_192
        :pswitch_179
        :pswitch_16a
        :pswitch_15b
        :pswitch_14c
        :pswitch_13d
        :pswitch_12e
        :pswitch_114
        :pswitch_f2
        :pswitch_df
        :pswitch_cb
        :pswitch_bd
        :pswitch_af
        :pswitch_a1
        :pswitch_93
        :pswitch_80
        :pswitch_6d
        :pswitch_51
    .end packed-switch
.end method
