.class public final enum Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;
.super Ljava/lang/Enum;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;",
        ">;",
        "Lcom/android/server/appsearch/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum BASE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum BLOB_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum DISCARD_COMPONENTS:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum DISCARD_DERIVED_FILES:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum DOCUMENT_STORE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum DOCUMENT_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum EMBEDDING_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum EMBEDDING_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum INIT_MARKER_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum INTEGER_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum INTEGER_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum LANGUAGE_SEGMENTER_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum MIGRATE_SCHEMA:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum NORMALIZER_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum OPTIONS_VALIDATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum QUALIFIED_ID_JOIN_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum QUALIFIED_ID_JOIN_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum READ_VERSION_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum RESTORE_INDEX:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum SCHEMA_STORE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum SCHEMA_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum TERM_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum TERM_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

.field public static final enum WRITE_VERSION_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 27

    .line 1
    new-instance v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 2
    .line 3
    const-string v0, "NONE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v1, v0, v2, v2}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 10
    .line 11
    new-instance v2, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 12
    .line 13
    const-string v0, "OPTIONS_VALIDATION"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v2, v0, v3, v3}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v2, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->OPTIONS_VALIDATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 20
    .line 21
    new-instance v3, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 22
    .line 23
    const-string v0, "BASE_DIRECTORY_CREATION"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v3, v0, v4, v4}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sput-object v3, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->BASE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 30
    .line 31
    new-instance v4, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 32
    .line 33
    const-string v0, "INIT_MARKER_FILE"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v4, v0, v5, v5}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 37
    .line 38
    .line 39
    sput-object v4, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->INIT_MARKER_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 40
    .line 41
    new-instance v5, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 42
    .line 43
    const-string v0, "READ_VERSION_FILE"

    .line 44
    .line 45
    const/4 v6, 0x4

    .line 46
    invoke-direct {v5, v0, v6, v6}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 47
    .line 48
    .line 49
    sput-object v5, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->READ_VERSION_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 50
    .line 51
    new-instance v6, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 52
    .line 53
    const-string v0, "MIGRATE_SCHEMA"

    .line 54
    .line 55
    const/4 v7, 0x5

    .line 56
    invoke-direct {v6, v0, v7, v7}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 57
    .line 58
    .line 59
    sput-object v6, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->MIGRATE_SCHEMA:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 60
    .line 61
    new-instance v7, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 62
    .line 63
    const-string v0, "DISCARD_DERIVED_FILES"

    .line 64
    .line 65
    const/4 v8, 0x6

    .line 66
    invoke-direct {v7, v0, v8, v8}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 67
    .line 68
    .line 69
    sput-object v7, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DISCARD_DERIVED_FILES:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 70
    .line 71
    new-instance v8, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 72
    .line 73
    const-string v0, "WRITE_VERSION_FILE"

    .line 74
    .line 75
    const/4 v9, 0x7

    .line 76
    invoke-direct {v8, v0, v9, v9}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 77
    .line 78
    .line 79
    sput-object v8, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->WRITE_VERSION_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 80
    .line 81
    new-instance v9, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 82
    .line 83
    const-string v0, "SCHEMA_STORE_DIRECTORY_CREATION"

    .line 84
    .line 85
    const/16 v10, 0x8

    .line 86
    .line 87
    invoke-direct {v9, v0, v10, v10}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 88
    .line 89
    .line 90
    sput-object v9, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->SCHEMA_STORE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 91
    .line 92
    new-instance v10, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 93
    .line 94
    const-string v0, "SCHEMA_STORE_INSTANTIATION"

    .line 95
    .line 96
    const/16 v11, 0x9

    .line 97
    .line 98
    invoke-direct {v10, v0, v11, v11}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 99
    .line 100
    .line 101
    sput-object v10, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->SCHEMA_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 102
    .line 103
    new-instance v11, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 104
    .line 105
    const-string v0, "LANGUAGE_SEGMENTER_CREATION"

    .line 106
    .line 107
    const/16 v12, 0xa

    .line 108
    .line 109
    invoke-direct {v11, v0, v12, v12}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 110
    .line 111
    .line 112
    sput-object v11, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->LANGUAGE_SEGMENTER_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 113
    .line 114
    new-instance v12, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 115
    .line 116
    const-string v0, "NORMALIZER_CREATION"

    .line 117
    .line 118
    const/16 v13, 0xb

    .line 119
    .line 120
    invoke-direct {v12, v0, v13, v13}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 121
    .line 122
    .line 123
    sput-object v12, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->NORMALIZER_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 124
    .line 125
    new-instance v13, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 126
    .line 127
    const-string v0, "DISCARD_COMPONENTS"

    .line 128
    .line 129
    const/16 v14, 0xc

    .line 130
    .line 131
    invoke-direct {v13, v0, v14, v14}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 132
    .line 133
    .line 134
    sput-object v13, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DISCARD_COMPONENTS:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 135
    .line 136
    new-instance v14, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 137
    .line 138
    const-string v0, "BLOB_STORE_INSTANTIATION"

    .line 139
    .line 140
    const/16 v15, 0xd

    .line 141
    .line 142
    invoke-direct {v14, v0, v15, v15}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 143
    .line 144
    .line 145
    sput-object v14, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->BLOB_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 146
    .line 147
    new-instance v15, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 148
    .line 149
    const-string v0, "DOCUMENT_STORE_DIRECTORY_CREATION"

    .line 150
    .line 151
    move-object/from16 v16, v1

    .line 152
    .line 153
    const/16 v1, 0xe

    .line 154
    .line 155
    invoke-direct {v15, v0, v1, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 156
    .line 157
    .line 158
    sput-object v15, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DOCUMENT_STORE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 159
    .line 160
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 161
    .line 162
    const-string v1, "DOCUMENT_STORE_INSTANTIATION"

    .line 163
    .line 164
    move-object/from16 v17, v2

    .line 165
    .line 166
    const/16 v2, 0xf

    .line 167
    .line 168
    invoke-direct {v0, v1, v2, v2}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 169
    .line 170
    .line 171
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DOCUMENT_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 172
    .line 173
    new-instance v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 174
    .line 175
    const-string v2, "TERM_INDEX_DIRECTORY"

    .line 176
    .line 177
    move-object/from16 v18, v0

    .line 178
    .line 179
    const/16 v0, 0x10

    .line 180
    .line 181
    invoke-direct {v1, v2, v0, v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 182
    .line 183
    .line 184
    sput-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->TERM_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 185
    .line 186
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 187
    .line 188
    const-string v2, "TERM_INDEX_INSTANTIATION"

    .line 189
    .line 190
    move-object/from16 v19, v1

    .line 191
    .line 192
    const/16 v1, 0x11

    .line 193
    .line 194
    invoke-direct {v0, v2, v1, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 195
    .line 196
    .line 197
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->TERM_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 198
    .line 199
    new-instance v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 200
    .line 201
    const-string v2, "INTEGER_INDEX_DIRECTORY"

    .line 202
    .line 203
    move-object/from16 v20, v0

    .line 204
    .line 205
    const/16 v0, 0x12

    .line 206
    .line 207
    invoke-direct {v1, v2, v0, v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 208
    .line 209
    .line 210
    sput-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->INTEGER_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 211
    .line 212
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 213
    .line 214
    const-string v2, "INTEGER_INDEX_INSTANTIATION"

    .line 215
    .line 216
    move-object/from16 v21, v1

    .line 217
    .line 218
    const/16 v1, 0x13

    .line 219
    .line 220
    invoke-direct {v0, v2, v1, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 221
    .line 222
    .line 223
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->INTEGER_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 224
    .line 225
    new-instance v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 226
    .line 227
    const-string v2, "QUALIFIED_ID_JOIN_INDEX_DIRECTORY"

    .line 228
    .line 229
    move-object/from16 v22, v0

    .line 230
    .line 231
    const/16 v0, 0x14

    .line 232
    .line 233
    invoke-direct {v1, v2, v0, v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 234
    .line 235
    .line 236
    sput-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->QUALIFIED_ID_JOIN_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 237
    .line 238
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 239
    .line 240
    const-string v2, "QUALIFIED_ID_JOIN_INDEX_INSTANTIATION"

    .line 241
    .line 242
    move-object/from16 v23, v1

    .line 243
    .line 244
    const/16 v1, 0x15

    .line 245
    .line 246
    invoke-direct {v0, v2, v1, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 247
    .line 248
    .line 249
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->QUALIFIED_ID_JOIN_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 250
    .line 251
    new-instance v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 252
    .line 253
    const-string v2, "EMBEDDING_INDEX_DIRECTORY"

    .line 254
    .line 255
    move-object/from16 v24, v0

    .line 256
    .line 257
    const/16 v0, 0x16

    .line 258
    .line 259
    invoke-direct {v1, v2, v0, v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 260
    .line 261
    .line 262
    sput-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->EMBEDDING_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 263
    .line 264
    new-instance v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 265
    .line 266
    const-string v2, "EMBEDDING_INDEX_INSTANTIATION"

    .line 267
    .line 268
    move-object/from16 v25, v1

    .line 269
    .line 270
    const/16 v1, 0x17

    .line 271
    .line 272
    invoke-direct {v0, v2, v1, v1}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 273
    .line 274
    .line 275
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->EMBEDDING_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 276
    .line 277
    new-instance v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 278
    .line 279
    const-string v2, "RESTORE_INDEX"

    .line 280
    .line 281
    move-object/from16 v26, v0

    .line 282
    .line 283
    const/16 v0, 0x18

    .line 284
    .line 285
    invoke-direct {v1, v2, v0, v0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;-><init>(Ljava/lang/String;II)V

    .line 286
    .line 287
    .line 288
    sput-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->RESTORE_INDEX:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 289
    .line 290
    move-object/from16 v2, v17

    .line 291
    .line 292
    move-object/from16 v17, v19

    .line 293
    .line 294
    move-object/from16 v19, v21

    .line 295
    .line 296
    move-object/from16 v21, v23

    .line 297
    .line 298
    move-object/from16 v23, v25

    .line 299
    .line 300
    move-object/from16 v25, v1

    .line 301
    .line 302
    move-object/from16 v1, v16

    .line 303
    .line 304
    move-object/from16 v16, v18

    .line 305
    .line 306
    move-object/from16 v18, v20

    .line 307
    .line 308
    move-object/from16 v20, v22

    .line 309
    .line 310
    move-object/from16 v22, v24

    .line 311
    .line 312
    move-object/from16 v24, v26

    .line 313
    .line 314
    filled-new-array/range {v1 .. v25}, [Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 315
    .line 316
    .line 317
    move-result-object v0

    .line 318
    sput-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->$VALUES:[Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 319
    .line 320
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static forNumber(I)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;
    .registers 1

    .line 1
    packed-switch p0, :pswitch_data_50

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    return-object p0

    .line 6
    :pswitch_5
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->RESTORE_INDEX:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_8
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->EMBEDDING_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_b
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->EMBEDDING_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_e
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->QUALIFIED_ID_JOIN_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_11
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->QUALIFIED_ID_JOIN_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_14
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->INTEGER_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_17
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->INTEGER_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_1a
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->TERM_INDEX_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_1d
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->TERM_INDEX_DIRECTORY:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_20
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DOCUMENT_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_23
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DOCUMENT_STORE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_26
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->BLOB_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_29
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DISCARD_COMPONENTS:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_2c
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->NORMALIZER_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_2f
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->LANGUAGE_SEGMENTER_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_32
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->SCHEMA_STORE_INSTANTIATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_35
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->SCHEMA_STORE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_38
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->WRITE_VERSION_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_3b
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->DISCARD_DERIVED_FILES:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_3e
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->MIGRATE_SCHEMA:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_41
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->READ_VERSION_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_44
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->INIT_MARKER_FILE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_47
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->BASE_DIRECTORY_CREATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_4a
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->OPTIONS_VALIDATION:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_4d
    sget-object p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->$VALUES:[Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->value:I

    .line 2
    .line 3
    return p0
.end method
