.class public abstract Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final EMPTY_BOOLEAN_ARRAY:[Z

.field public static final EMPTY_BYTES_ARRAY:[[B

.field public static final EMPTY_DOCUMENT_ARRAY:[Landroid/app/appsearch/GenericDocument;

.field public static final EMPTY_DOUBLE_ARRAY:[D

.field public static final EMPTY_EMBEDDING_ARRAY:[Landroid/app/appsearch/EmbeddingVector;

.field public static final EMPTY_LONG_ARRAY:[J

.field public static final EMPTY_STRING_ARRAY:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v1, v0, [Ljava/lang/String;

    .line 3
    .line 4
    sput-object v1, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 5
    .line 6
    new-array v1, v0, [J

    .line 7
    .line 8
    sput-object v1, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_LONG_ARRAY:[J

    .line 9
    .line 10
    new-array v1, v0, [D

    .line 11
    .line 12
    sput-object v1, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_DOUBLE_ARRAY:[D

    .line 13
    .line 14
    new-array v1, v0, [Z

    .line 15
    .line 16
    sput-object v1, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_BOOLEAN_ARRAY:[Z

    .line 17
    .line 18
    const/4 v1, 0x2

    .line 19
    new-array v1, v1, [I

    .line 20
    .line 21
    const/4 v2, 0x1

    .line 22
    aput v0, v1, v2

    .line 23
    .line 24
    aput v0, v1, v0

    .line 25
    .line 26
    sget-object v2, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 27
    .line 28
    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    check-cast v1, [[B

    .line 33
    .line 34
    sput-object v1, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_BYTES_ARRAY:[[B

    .line 35
    .line 36
    new-array v1, v0, [Landroid/app/appsearch/GenericDocument;

    .line 37
    .line 38
    sput-object v1, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_DOCUMENT_ARRAY:[Landroid/app/appsearch/GenericDocument;

    .line 39
    .line 40
    new-array v0, v0, [Landroid/app/appsearch/EmbeddingVector;

    .line 41
    .line 42
    sput-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_EMBEDDING_ARRAY:[Landroid/app/appsearch/EmbeddingVector;

    .line 43
    .line 44
    return-void
.end method

.method public static embeddingVectorToVectorProto(Landroid/app/appsearch/EmbeddingVector;)Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;
    .registers 5

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto$Builder;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const/4 v1, 0x0

    .line 9
    :goto_8
    invoke-virtual {p0}, Landroid/app/appsearch/EmbeddingVector;->getValues()[F

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    array-length v2, v2

    .line 14
    if-ge v1, v2, :cond_22

    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/app/appsearch/EmbeddingVector;->getValues()[F

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    aget v2, v2, v1

    .line 21
    .line 22
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 23
    .line 24
    .line 25
    iget-object v3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 26
    .line 27
    check-cast v3, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 28
    .line 29
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->-$$Nest$maddValues(Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;F)V

    .line 30
    .line 31
    .line 32
    add-int/lit8 v1, v1, 0x1

    .line 33
    .line 34
    goto :goto_8

    .line 35
    :cond_22
    invoke-virtual {p0}, Landroid/app/appsearch/EmbeddingVector;->getModelSignature()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 40
    .line 41
    .line 42
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 45
    .line 46
    invoke-static {v1, p0}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->-$$Nest$msetModelSignature(Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 54
    .line 55
    return-object p0
.end method

.method public static toDocumentProto(Landroid/app/appsearch/GenericDocument;)Lcom/android/server/appsearch/icing/proto/DocumentProto;
    .registers 11

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 13
    .line 14
    .line 15
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 16
    .line 17
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 18
    .line 19
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetUri(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getSchemaType()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 27
    .line 28
    .line 29
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 30
    .line 31
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 32
    .line 33
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getNamespace()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 41
    .line 42
    .line 43
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 44
    .line 45
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 46
    .line 47
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/DocumentProto;Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getScore()I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 55
    .line 56
    .line 57
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 58
    .line 59
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 60
    .line 61
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetScore(Lcom/android/server/appsearch/icing/proto/DocumentProto;I)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getTtlMillis()J

    .line 65
    .line 66
    .line 67
    move-result-wide v1

    .line 68
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 69
    .line 70
    .line 71
    iget-object v3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 72
    .line 73
    check-cast v3, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 74
    .line 75
    invoke-static {v3, v1, v2}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetTtlMs(Lcom/android/server/appsearch/icing/proto/DocumentProto;J)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 79
    .line 80
    .line 81
    move-result-wide v1

    .line 82
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 83
    .line 84
    .line 85
    iget-object v3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 86
    .line 87
    check-cast v3, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 88
    .line 89
    invoke-static {v3, v1, v2}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$msetCreationTimestampMs(Lcom/android/server/appsearch/icing/proto/DocumentProto;J)V

    .line 90
    .line 91
    .line 92
    new-instance v1, Ljava/util/ArrayList;

    .line 93
    .line 94
    invoke-virtual {p0}, Landroid/app/appsearch/GenericDocument;->getPropertyNames()Ljava/util/Set;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 99
    .line 100
    .line 101
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 102
    .line 103
    .line 104
    const/4 v2, 0x0

    .line 105
    move v3, v2

    .line 106
    :goto_69
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 107
    .line 108
    .line 109
    move-result v4

    .line 110
    if-ge v3, v4, :cond_1b3

    .line 111
    .line 112
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v4

    .line 116
    check-cast v4, Ljava/lang/String;

    .line 117
    .line 118
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyProto$Builder;

    .line 119
    .line 120
    .line 121
    move-result-object v5

    .line 122
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 123
    .line 124
    .line 125
    iget-object v6, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 126
    .line 127
    check-cast v6, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 128
    .line 129
    invoke-static {v6, v4}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$msetName(Lcom/android/server/appsearch/icing/proto/PropertyProto;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0, v4}, Landroid/app/appsearch/GenericDocument;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v6

    .line 136
    instance-of v7, v6, [Ljava/lang/String;

    .line 137
    .line 138
    if-eqz v7, :cond_a0

    .line 139
    .line 140
    check-cast v6, [Ljava/lang/String;

    .line 141
    .line 142
    move v4, v2

    .line 143
    :goto_8e
    array-length v7, v6

    .line 144
    if-ge v4, v7, :cond_162

    .line 145
    .line 146
    aget-object v7, v6, v4

    .line 147
    .line 148
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 149
    .line 150
    .line 151
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 152
    .line 153
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 154
    .line 155
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddStringValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    add-int/lit8 v4, v4, 0x1

    .line 159
    .line 160
    goto :goto_8e

    .line 161
    :cond_a0
    instance-of v7, v6, [J

    .line 162
    .line 163
    if-eqz v7, :cond_b9

    .line 164
    .line 165
    check-cast v6, [J

    .line 166
    .line 167
    move v4, v2

    .line 168
    :goto_a7
    array-length v7, v6

    .line 169
    if-ge v4, v7, :cond_162

    .line 170
    .line 171
    aget-wide v7, v6, v4

    .line 172
    .line 173
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 174
    .line 175
    .line 176
    iget-object v9, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 177
    .line 178
    check-cast v9, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 179
    .line 180
    invoke-static {v9, v7, v8}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddInt64Values(Lcom/android/server/appsearch/icing/proto/PropertyProto;J)V

    .line 181
    .line 182
    .line 183
    add-int/lit8 v4, v4, 0x1

    .line 184
    .line 185
    goto :goto_a7

    .line 186
    :cond_b9
    instance-of v7, v6, [D

    .line 187
    .line 188
    if-eqz v7, :cond_d2

    .line 189
    .line 190
    check-cast v6, [D

    .line 191
    .line 192
    move v4, v2

    .line 193
    :goto_c0
    array-length v7, v6

    .line 194
    if-ge v4, v7, :cond_162

    .line 195
    .line 196
    aget-wide v7, v6, v4

    .line 197
    .line 198
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 199
    .line 200
    .line 201
    iget-object v9, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 202
    .line 203
    check-cast v9, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 204
    .line 205
    invoke-static {v9, v7, v8}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddDoubleValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;D)V

    .line 206
    .line 207
    .line 208
    add-int/lit8 v4, v4, 0x1

    .line 209
    .line 210
    goto :goto_c0

    .line 211
    :cond_d2
    instance-of v7, v6, [Z

    .line 212
    .line 213
    if-eqz v7, :cond_eb

    .line 214
    .line 215
    check-cast v6, [Z

    .line 216
    .line 217
    move v4, v2

    .line 218
    :goto_d9
    array-length v7, v6

    .line 219
    if-ge v4, v7, :cond_162

    .line 220
    .line 221
    aget-boolean v7, v6, v4

    .line 222
    .line 223
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 224
    .line 225
    .line 226
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 227
    .line 228
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 229
    .line 230
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddBooleanValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Z)V

    .line 231
    .line 232
    .line 233
    add-int/lit8 v4, v4, 0x1

    .line 234
    .line 235
    goto :goto_d9

    .line 236
    :cond_eb
    instance-of v7, v6, [[B

    .line 237
    .line 238
    if-eqz v7, :cond_10b

    .line 239
    .line 240
    check-cast v6, [[B

    .line 241
    .line 242
    move v4, v2

    .line 243
    :goto_f2
    array-length v7, v6

    .line 244
    if-ge v4, v7, :cond_162

    .line 245
    .line 246
    aget-object v7, v6, v4

    .line 247
    .line 248
    sget-object v8, Lcom/android/server/appsearch/protobuf/ByteString;->EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

    .line 249
    .line 250
    array-length v8, v7

    .line 251
    invoke-static {v7, v2, v8}, Lcom/android/server/appsearch/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/appsearch/protobuf/ByteString;

    .line 252
    .line 253
    .line 254
    move-result-object v7

    .line 255
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 256
    .line 257
    .line 258
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 259
    .line 260
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 261
    .line 262
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddBytesValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Lcom/android/server/appsearch/protobuf/ByteString;)V

    .line 263
    .line 264
    .line 265
    add-int/lit8 v4, v4, 0x1

    .line 266
    .line 267
    goto :goto_f2

    .line 268
    :cond_10b
    instance-of v7, v6, [Landroid/app/appsearch/GenericDocument;

    .line 269
    .line 270
    if-eqz v7, :cond_128

    .line 271
    .line 272
    check-cast v6, [Landroid/app/appsearch/GenericDocument;

    .line 273
    .line 274
    move v4, v2

    .line 275
    :goto_112
    array-length v7, v6

    .line 276
    if-ge v4, v7, :cond_162

    .line 277
    .line 278
    aget-object v7, v6, v4

    .line 279
    .line 280
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->toDocumentProto(Landroid/app/appsearch/GenericDocument;)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 281
    .line 282
    .line 283
    move-result-object v7

    .line 284
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 285
    .line 286
    .line 287
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 288
    .line 289
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 290
    .line 291
    invoke-static {v7, v8}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddDocumentValues(Lcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V

    .line 292
    .line 293
    .line 294
    add-int/lit8 v4, v4, 0x1

    .line 295
    .line 296
    goto :goto_112

    .line 297
    :cond_128
    instance-of v7, v6, [Landroid/app/appsearch/EmbeddingVector;

    .line 298
    .line 299
    if-eqz v7, :cond_145

    .line 300
    .line 301
    check-cast v6, [Landroid/app/appsearch/EmbeddingVector;

    .line 302
    .line 303
    move v4, v2

    .line 304
    :goto_12f
    array-length v7, v6

    .line 305
    if-ge v4, v7, :cond_162

    .line 306
    .line 307
    aget-object v7, v6, v4

    .line 308
    .line 309
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->embeddingVectorToVectorProto(Landroid/app/appsearch/EmbeddingVector;)Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 310
    .line 311
    .line 312
    move-result-object v7

    .line 313
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 314
    .line 315
    .line 316
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 317
    .line 318
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 319
    .line 320
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddVectorValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;)V

    .line 321
    .line 322
    .line 323
    add-int/lit8 v4, v4, 0x1

    .line 324
    .line 325
    goto :goto_12f

    .line 326
    :cond_145
    instance-of v7, v6, [Landroid/app/appsearch/AppSearchBlobHandle;

    .line 327
    .line 328
    if-eqz v7, :cond_176

    .line 329
    .line 330
    check-cast v6, [Landroid/app/appsearch/AppSearchBlobHandle;

    .line 331
    .line 332
    move v4, v2

    .line 333
    :goto_14c
    array-length v7, v6

    .line 334
    if-ge v4, v7, :cond_162

    .line 335
    .line 336
    aget-object v7, v6, v4

    .line 337
    .line 338
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 339
    .line 340
    .line 341
    move-result-object v7

    .line 342
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 343
    .line 344
    .line 345
    iget-object v8, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 346
    .line 347
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 348
    .line 349
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->-$$Nest$maddBlobHandleValues(Lcom/android/server/appsearch/icing/proto/PropertyProto;Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)V

    .line 350
    .line 351
    .line 352
    add-int/lit8 v4, v4, 0x1

    .line 353
    .line 354
    goto :goto_14c

    .line 355
    :cond_162
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 356
    .line 357
    .line 358
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 359
    .line 360
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 361
    .line 362
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 363
    .line 364
    .line 365
    move-result-object v5

    .line 366
    check-cast v5, Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 367
    .line 368
    invoke-static {v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->-$$Nest$maddProperties(Lcom/android/server/appsearch/icing/proto/DocumentProto;Lcom/android/server/appsearch/icing/proto/PropertyProto;)V

    .line 369
    .line 370
    .line 371
    add-int/lit8 v3, v3, 0x1

    .line 372
    .line 373
    goto/16 :goto_69

    .line 374
    .line 375
    :cond_176
    const-string p0, "Property \""

    .line 376
    .line 377
    if-nez v6, :cond_191

    .line 378
    .line 379
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 380
    .line 381
    new-instance v1, Ljava/lang/StringBuilder;

    .line 382
    .line 383
    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 384
    .line 385
    .line 386
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    .line 388
    .line 389
    const-string p0, "\" doesn\'t have any value!"

    .line 390
    .line 391
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    .line 393
    .line 394
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object p0

    .line 398
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 399
    .line 400
    .line 401
    throw v0

    .line 402
    :cond_191
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 403
    .line 404
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 409
    .line 410
    .line 411
    move-result-object v1

    .line 412
    new-instance v2, Ljava/lang/StringBuilder;

    .line 413
    .line 414
    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 415
    .line 416
    .line 417
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    .line 419
    .line 420
    const-string p0, "\" has unsupported value type "

    .line 421
    .line 422
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 423
    .line 424
    .line 425
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 426
    .line 427
    .line 428
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 429
    .line 430
    .line 431
    move-result-object p0

    .line 432
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 433
    .line 434
    .line 435
    throw v0

    .line 436
    :cond_1b3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 437
    .line 438
    .line 439
    move-result-object p0

    .line 440
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 441
    .line 442
    return-object p0
.end method

.method public static toGenericDocument(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/GenericDocument;
    .registers 20

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    invoke-static/range {p0 .. p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->getSchemaMapForPrefix(Ljava/lang/String;)Ljava/util/Map;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    new-instance v4, Landroid/app/appsearch/GenericDocument$Builder;

    .line 21
    .line 22
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getNamespace()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v5

    .line 26
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getUri()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v6

    .line 30
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getSchema()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v7

    .line 34
    invoke-direct {v4, v5, v6, v7}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getScore()I

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    invoke-virtual {v4, v5}, Landroid/app/appsearch/GenericDocument$Builder;->setScore(I)Landroid/app/appsearch/GenericDocument$Builder;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getTtlMs()J

    .line 46
    .line 47
    .line 48
    move-result-wide v5

    .line 49
    invoke-virtual {v4, v5, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setTtlMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getCreationTimestampMs()J

    .line 54
    .line 55
    .line 56
    move-result-wide v5

    .line 57
    invoke-virtual {v4, v5, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    new-instance v5, Ljava/lang/StringBuilder;

    .line 62
    .line 63
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getSchema()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    move-object v6, v2

    .line 81
    check-cast v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 82
    .line 83
    invoke-virtual {v6}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->shouldRetrieveParentInfo()Z

    .line 84
    .line 85
    .line 86
    const/4 v7, 0x0

    .line 87
    :goto_56
    invoke-interface/range {p0 .. p0}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getPropertiesCount()I

    .line 88
    .line 89
    .line 90
    move-result v8

    .line 91
    if-ge v7, v8, :cond_213

    .line 92
    .line 93
    move-object/from16 v8, p0

    .line 94
    .line 95
    invoke-interface {v8, v7}, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyProto;

    .line 96
    .line 97
    .line 98
    move-result-object v9

    .line 99
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getName()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v10

    .line 103
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getStringValuesCount()I

    .line 104
    .line 105
    .line 106
    move-result v11

    .line 107
    if-lez v11, :cond_83

    .line 108
    .line 109
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getStringValuesCount()I

    .line 110
    .line 111
    .line 112
    move-result v11

    .line 113
    new-array v12, v11, [Ljava/lang/String;

    .line 114
    .line 115
    const/4 v13, 0x0

    .line 116
    :goto_73
    if-ge v13, v11, :cond_7e

    .line 117
    .line 118
    invoke-virtual {v9, v13}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getStringValues(I)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v14

    .line 122
    aput-object v14, v12, v13

    .line 123
    .line 124
    add-int/lit8 v13, v13, 0x1

    .line 125
    .line 126
    goto :goto_73

    .line 127
    :cond_7e
    invoke-virtual {v4, v10, v12}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 128
    .line 129
    .line 130
    goto/16 :goto_20d

    .line 131
    .line 132
    :cond_83
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getInt64ValuesCount()I

    .line 133
    .line 134
    .line 135
    move-result v11

    .line 136
    if-lez v11, :cond_a0

    .line 137
    .line 138
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getInt64ValuesCount()I

    .line 139
    .line 140
    .line 141
    move-result v11

    .line 142
    new-array v12, v11, [J

    .line 143
    .line 144
    const/4 v13, 0x0

    .line 145
    :goto_90
    if-ge v13, v11, :cond_9b

    .line 146
    .line 147
    invoke-virtual {v9, v13}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getInt64Values(I)J

    .line 148
    .line 149
    .line 150
    move-result-wide v14

    .line 151
    aput-wide v14, v12, v13

    .line 152
    .line 153
    add-int/lit8 v13, v13, 0x1

    .line 154
    .line 155
    goto :goto_90

    .line 156
    :cond_9b
    invoke-virtual {v4, v10, v12}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 157
    .line 158
    .line 159
    goto/16 :goto_20d

    .line 160
    .line 161
    :cond_a0
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDoubleValuesCount()I

    .line 162
    .line 163
    .line 164
    move-result v11

    .line 165
    if-lez v11, :cond_bd

    .line 166
    .line 167
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDoubleValuesCount()I

    .line 168
    .line 169
    .line 170
    move-result v11

    .line 171
    new-array v12, v11, [D

    .line 172
    .line 173
    const/4 v13, 0x0

    .line 174
    :goto_ad
    if-ge v13, v11, :cond_b8

    .line 175
    .line 176
    invoke-virtual {v9, v13}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDoubleValues(I)D

    .line 177
    .line 178
    .line 179
    move-result-wide v14

    .line 180
    aput-wide v14, v12, v13

    .line 181
    .line 182
    add-int/lit8 v13, v13, 0x1

    .line 183
    .line 184
    goto :goto_ad

    .line 185
    :cond_b8
    invoke-virtual {v4, v10, v12}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDouble(Ljava/lang/String;[D)Landroid/app/appsearch/GenericDocument$Builder;

    .line 186
    .line 187
    .line 188
    goto/16 :goto_20d

    .line 189
    .line 190
    :cond_bd
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBooleanValuesCount()I

    .line 191
    .line 192
    .line 193
    move-result v11

    .line 194
    if-lez v11, :cond_da

    .line 195
    .line 196
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBooleanValuesCount()I

    .line 197
    .line 198
    .line 199
    move-result v11

    .line 200
    new-array v12, v11, [Z

    .line 201
    .line 202
    const/4 v13, 0x0

    .line 203
    :goto_ca
    if-ge v13, v11, :cond_d5

    .line 204
    .line 205
    invoke-virtual {v9, v13}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBooleanValues(I)Z

    .line 206
    .line 207
    .line 208
    move-result v14

    .line 209
    aput-boolean v14, v12, v13

    .line 210
    .line 211
    add-int/lit8 v13, v13, 0x1

    .line 212
    .line 213
    goto :goto_ca

    .line 214
    :cond_d5
    invoke-virtual {v4, v10, v12}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 215
    .line 216
    .line 217
    goto/16 :goto_20d

    .line 218
    .line 219
    :cond_da
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBytesValuesCount()I

    .line 220
    .line 221
    .line 222
    move-result v11

    .line 223
    if-lez v11, :cond_fb

    .line 224
    .line 225
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBytesValuesCount()I

    .line 226
    .line 227
    .line 228
    move-result v11

    .line 229
    new-array v12, v11, [[B

    .line 230
    .line 231
    const/4 v13, 0x0

    .line 232
    :goto_e7
    if-ge v13, v11, :cond_f6

    .line 233
    .line 234
    invoke-virtual {v9, v13}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBytesValues(I)Lcom/android/server/appsearch/protobuf/ByteString;

    .line 235
    .line 236
    .line 237
    move-result-object v14

    .line 238
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/ByteString;->toByteArray()[B

    .line 239
    .line 240
    .line 241
    move-result-object v14

    .line 242
    aput-object v14, v12, v13

    .line 243
    .line 244
    add-int/lit8 v13, v13, 0x1

    .line 245
    .line 246
    goto :goto_e7

    .line 247
    :cond_f6
    invoke-virtual {v4, v10, v12}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 248
    .line 249
    .line 250
    goto/16 :goto_20d

    .line 251
    .line 252
    :cond_fb
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValuesCount()I

    .line 253
    .line 254
    .line 255
    move-result v11

    .line 256
    if-lez v11, :cond_11c

    .line 257
    .line 258
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValuesCount()I

    .line 259
    .line 260
    .line 261
    move-result v11

    .line 262
    new-array v12, v11, [Landroid/app/appsearch/GenericDocument;

    .line 263
    .line 264
    const/4 v13, 0x0

    .line 265
    :goto_108
    if-ge v13, v11, :cond_117

    .line 266
    .line 267
    invoke-virtual {v9, v13}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getDocumentValues(I)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 268
    .line 269
    .line 270
    move-result-object v14

    .line 271
    invoke-static {v14, v0, v1, v2}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->toGenericDocument(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/GenericDocument;

    .line 272
    .line 273
    .line 274
    move-result-object v14

    .line 275
    aput-object v14, v12, v13

    .line 276
    .line 277
    add-int/lit8 v13, v13, 0x1

    .line 278
    .line 279
    goto :goto_108

    .line 280
    :cond_117
    invoke-virtual {v4, v10, v12}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDocument(Ljava/lang/String;[Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 281
    .line 282
    .line 283
    goto/16 :goto_20d

    .line 284
    .line 285
    :cond_11c
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getVectorValuesCount()I

    .line 286
    .line 287
    .line 288
    move-result v11

    .line 289
    if-lez v11, :cond_15d

    .line 290
    .line 291
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getVectorValuesCount()I

    .line 292
    .line 293
    .line 294
    move-result v11

    .line 295
    new-array v12, v11, [Landroid/app/appsearch/EmbeddingVector;

    .line 296
    .line 297
    const/4 v13, 0x0

    .line 298
    :goto_129
    if-ge v13, v11, :cond_158

    .line 299
    .line 300
    invoke-virtual {v9, v13}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getVectorValues(I)Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;

    .line 301
    .line 302
    .line 303
    move-result-object v14

    .line 304
    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    .line 306
    .line 307
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->getValuesCount()I

    .line 308
    .line 309
    .line 310
    move-result v15

    .line 311
    new-array v15, v15, [F

    .line 312
    .line 313
    const/4 v6, 0x0

    .line 314
    :goto_139
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->getValuesCount()I

    .line 315
    .line 316
    .line 317
    move-result v0

    .line 318
    if-ge v6, v0, :cond_148

    .line 319
    .line 320
    invoke-virtual {v14, v6}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->getValues(I)F

    .line 321
    .line 322
    .line 323
    move-result v0

    .line 324
    aput v0, v15, v6

    .line 325
    .line 326
    add-int/lit8 v6, v6, 0x1

    .line 327
    .line 328
    goto :goto_139

    .line 329
    :cond_148
    new-instance v0, Landroid/app/appsearch/EmbeddingVector;

    .line 330
    .line 331
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/PropertyProto$VectorProto;->getModelSignature()Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v6

    .line 335
    invoke-direct {v0, v15, v6}, Landroid/app/appsearch/EmbeddingVector;-><init>([FLjava/lang/String;)V

    .line 336
    .line 337
    .line 338
    aput-object v0, v12, v13

    .line 339
    .line 340
    add-int/lit8 v13, v13, 0x1

    .line 341
    .line 342
    move-object/from16 v0, p1

    .line 343
    .line 344
    goto :goto_129

    .line 345
    :cond_158
    invoke-virtual {v4, v10, v12}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyEmbedding(Ljava/lang/String;[Landroid/app/appsearch/EmbeddingVector;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 346
    .line 347
    .line 348
    goto/16 :goto_20d

    .line 349
    .line 350
    :cond_15d
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBlobHandleValuesCount()I

    .line 351
    .line 352
    .line 353
    move-result v0

    .line 354
    if-lez v0, :cond_19e

    .line 355
    .line 356
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBlobHandleValuesCount()I

    .line 357
    .line 358
    .line 359
    move-result v0

    .line 360
    new-array v6, v0, [Landroid/app/appsearch/AppSearchBlobHandle;

    .line 361
    .line 362
    const/4 v11, 0x0

    .line 363
    :goto_16a
    if-ge v11, v0, :cond_199

    .line 364
    .line 365
    invoke-virtual {v9, v11}, Lcom/android/server/appsearch/icing/proto/PropertyProto;->getBlobHandleValues(I)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 366
    .line 367
    .line 368
    move-result-object v12

    .line 369
    invoke-virtual {v12}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->getNamespace()Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v13

    .line 373
    invoke-static {v13}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 374
    .line 375
    .line 376
    move-result-object v13

    .line 377
    invoke-virtual {v12}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->getDigest()Lcom/android/server/appsearch/protobuf/ByteString;

    .line 378
    .line 379
    .line 380
    move-result-object v14

    .line 381
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/ByteString;->toByteArray()[B

    .line 382
    .line 383
    .line 384
    move-result-object v14

    .line 385
    invoke-static {v13}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v15

    .line 389
    invoke-static {v13}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getDatabaseName(Ljava/lang/String;)Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v13

    .line 393
    invoke-virtual {v12}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->getNamespace()Ljava/lang/String;

    .line 394
    .line 395
    .line 396
    move-result-object v12

    .line 397
    invoke-static {v12}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 398
    .line 399
    .line 400
    move-result-object v12

    .line 401
    invoke-static {v14, v15, v13, v12}, Landroid/app/appsearch/AppSearchBlobHandle;->createWithSha256([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/appsearch/AppSearchBlobHandle;

    .line 402
    .line 403
    .line 404
    move-result-object v12

    .line 405
    aput-object v12, v6, v11

    .line 406
    .line 407
    add-int/lit8 v11, v11, 0x1

    .line 408
    .line 409
    goto :goto_16a

    .line 410
    :cond_199
    invoke-virtual {v4, v10, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBlobHandle(Ljava/lang/String;[Landroid/app/appsearch/AppSearchBlobHandle;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 411
    .line 412
    .line 413
    goto/16 :goto_20d

    .line 414
    .line 415
    :cond_19e
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    .line 417
    .line 418
    move-result-object v0

    .line 419
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 420
    .line 421
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    .line 423
    .line 424
    const/4 v6, 0x0

    .line 425
    :goto_1a8
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getPropertiesCount()I

    .line 426
    .line 427
    .line 428
    move-result v9

    .line 429
    if-ge v6, v9, :cond_1cc

    .line 430
    .line 431
    invoke-virtual {v0, v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 432
    .line 433
    .line 434
    move-result-object v9

    .line 435
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 436
    .line 437
    .line 438
    move-result-object v9

    .line 439
    invoke-virtual {v10, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 440
    .line 441
    .line 442
    move-result v9

    .line 443
    if-eqz v9, :cond_1c9

    .line 444
    .line 445
    invoke-virtual {v0, v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 446
    .line 447
    .line 448
    move-result-object v0

    .line 449
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDataType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 450
    .line 451
    .line 452
    move-result-object v0

    .line 453
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;->getNumber()I

    .line 454
    .line 455
    .line 456
    move-result v0

    .line 457
    goto :goto_1cd

    .line 458
    :cond_1c9
    add-int/lit8 v6, v6, 0x1

    .line 459
    .line 460
    goto :goto_1a8

    .line 461
    :cond_1cc
    const/4 v0, 0x0

    .line 462
    :goto_1cd
    packed-switch v0, :pswitch_data_218

    .line 463
    .line 464
    .line 465
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 466
    .line 467
    new-instance v1, Ljava/lang/StringBuilder;

    .line 468
    .line 469
    const-string v2, "Unknown type of value: "

    .line 470
    .line 471
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 472
    .line 473
    .line 474
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    .line 476
    .line 477
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v1

    .line 481
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 482
    .line 483
    .line 484
    throw v0

    .line 485
    :pswitch_1e4
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_EMBEDDING_ARRAY:[Landroid/app/appsearch/EmbeddingVector;

    .line 486
    .line 487
    invoke-virtual {v4, v10, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyEmbedding(Ljava/lang/String;[Landroid/app/appsearch/EmbeddingVector;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 488
    .line 489
    .line 490
    goto :goto_20d

    .line 491
    :pswitch_1ea
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_DOCUMENT_ARRAY:[Landroid/app/appsearch/GenericDocument;

    .line 492
    .line 493
    invoke-virtual {v4, v10, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDocument(Ljava/lang/String;[Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 494
    .line 495
    .line 496
    goto :goto_20d

    .line 497
    :pswitch_1f0
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_BYTES_ARRAY:[[B

    .line 498
    .line 499
    invoke-virtual {v4, v10, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 500
    .line 501
    .line 502
    goto :goto_20d

    .line 503
    :pswitch_1f6
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_BOOLEAN_ARRAY:[Z

    .line 504
    .line 505
    invoke-virtual {v4, v10, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 506
    .line 507
    .line 508
    goto :goto_20d

    .line 509
    :pswitch_1fc
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_DOUBLE_ARRAY:[D

    .line 510
    .line 511
    invoke-virtual {v4, v10, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDouble(Ljava/lang/String;[D)Landroid/app/appsearch/GenericDocument$Builder;

    .line 512
    .line 513
    .line 514
    goto :goto_20d

    .line 515
    :pswitch_202
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_LONG_ARRAY:[J

    .line 516
    .line 517
    invoke-virtual {v4, v10, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 518
    .line 519
    .line 520
    goto :goto_20d

    .line 521
    :pswitch_208
    sget-object v0, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 522
    .line 523
    invoke-virtual {v4, v10, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 524
    .line 525
    .line 526
    :goto_20d
    add-int/lit8 v7, v7, 0x1

    .line 527
    .line 528
    move-object/from16 v0, p1

    .line 529
    .line 530
    goto/16 :goto_56

    .line 531
    .line 532
    :cond_213
    invoke-virtual {v4}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 533
    .line 534
    .line 535
    move-result-object v0

    .line 536
    return-object v0

    .line 537
    :pswitch_data_218
    .packed-switch 0x1
        :pswitch_208
        :pswitch_202
        :pswitch_1fc
        :pswitch_1f6
        :pswitch_1f0
        :pswitch_1ea
        :pswitch_1e4
    .end packed-switch
.end method
