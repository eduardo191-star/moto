.class public final enum Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;
.super Ljava/lang/Enum;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BASAL_BODY_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BASAL_METABOLIC_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BLOOD_GLUCOSE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BLOOD_PRESSURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BODY_FAT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BODY_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BODY_WATER_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum BONE_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum CERVICAL_MUCUS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum DATA_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum HEART_RATE_VARIABILITY_RMSSD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum HEIGHT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum INTERMENSTRUAL_BLEEDING:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum LEAN_BODY_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum MENSTRUATION_FLOW:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum OVULATION_TEST:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum OXYGEN_SATURATION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum RESPIRATORY_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum RESTING_HEART_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum SEXUAL_ACTIVITY:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum VO2_MAX:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

.field public static final enum WEIGHT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 26

    .line 1
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 2
    .line 3
    const/16 v0, 0x65

    .line 4
    .line 5
    const-string v2, "BASAL_BODY_TEMPERATURE"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-direct {v1, v2, v3, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 9
    .line 10
    .line 11
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BASAL_BODY_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 12
    .line 13
    new-instance v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    const/16 v4, 0x66

    .line 17
    .line 18
    const-string v5, "BASAL_METABOLIC_RATE"

    .line 19
    .line 20
    invoke-direct {v2, v5, v0, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 21
    .line 22
    .line 23
    sput-object v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BASAL_METABOLIC_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 24
    .line 25
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 26
    .line 27
    const/4 v4, 0x2

    .line 28
    const/16 v5, 0x67

    .line 29
    .line 30
    const-string v6, "BLOOD_GLUCOSE"

    .line 31
    .line 32
    invoke-direct {v0, v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 33
    .line 34
    .line 35
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BLOOD_GLUCOSE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 36
    .line 37
    new-instance v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 38
    .line 39
    const/4 v5, 0x3

    .line 40
    const/16 v6, 0x64

    .line 41
    .line 42
    const-string v7, "BLOOD_PRESSURE"

    .line 43
    .line 44
    invoke-direct {v4, v7, v5, v6}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 45
    .line 46
    .line 47
    sput-object v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BLOOD_PRESSURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 48
    .line 49
    new-instance v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 50
    .line 51
    const/4 v6, 0x4

    .line 52
    const/16 v7, 0x68

    .line 53
    .line 54
    const-string v8, "BODY_FAT"

    .line 55
    .line 56
    invoke-direct {v5, v8, v6, v7}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 57
    .line 58
    .line 59
    sput-object v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BODY_FAT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 60
    .line 61
    new-instance v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 62
    .line 63
    const/4 v7, 0x5

    .line 64
    const/16 v8, 0x69

    .line 65
    .line 66
    const-string v9, "BODY_TEMPERATURE"

    .line 67
    .line 68
    invoke-direct {v6, v9, v7, v8}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 69
    .line 70
    .line 71
    sput-object v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BODY_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 72
    .line 73
    new-instance v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 74
    .line 75
    const/4 v8, 0x6

    .line 76
    const/16 v9, 0x6a

    .line 77
    .line 78
    const-string v10, "BODY_WATER_MASS"

    .line 79
    .line 80
    invoke-direct {v7, v10, v8, v9}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 81
    .line 82
    .line 83
    sput-object v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BODY_WATER_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 84
    .line 85
    new-instance v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 86
    .line 87
    const/4 v9, 0x7

    .line 88
    const/16 v10, 0x6b

    .line 89
    .line 90
    const-string v11, "BONE_MASS"

    .line 91
    .line 92
    invoke-direct {v8, v11, v9, v10}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 93
    .line 94
    .line 95
    sput-object v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BONE_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 96
    .line 97
    new-instance v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 98
    .line 99
    const/16 v10, 0x8

    .line 100
    .line 101
    const/16 v11, 0x6c

    .line 102
    .line 103
    const-string v12, "CERVICAL_MUCUS"

    .line 104
    .line 105
    invoke-direct {v9, v12, v10, v11}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 106
    .line 107
    .line 108
    sput-object v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->CERVICAL_MUCUS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 109
    .line 110
    new-instance v10, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 111
    .line 112
    const/16 v11, 0x9

    .line 113
    .line 114
    const/16 v12, 0x6d

    .line 115
    .line 116
    const-string v13, "HEART_RATE_VARIABILITY_RMSSD"

    .line 117
    .line 118
    invoke-direct {v10, v13, v11, v12}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 119
    .line 120
    .line 121
    sput-object v10, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->HEART_RATE_VARIABILITY_RMSSD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 122
    .line 123
    new-instance v11, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 124
    .line 125
    const/16 v12, 0xa

    .line 126
    .line 127
    const/16 v13, 0x6e

    .line 128
    .line 129
    const-string v14, "HEIGHT"

    .line 130
    .line 131
    invoke-direct {v11, v14, v12, v13}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 132
    .line 133
    .line 134
    sput-object v11, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->HEIGHT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 135
    .line 136
    new-instance v12, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 137
    .line 138
    const/16 v13, 0xb

    .line 139
    .line 140
    const/16 v14, 0x6f

    .line 141
    .line 142
    const-string v15, "INTERMENSTRUAL_BLEEDING"

    .line 143
    .line 144
    invoke-direct {v12, v15, v13, v14}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 145
    .line 146
    .line 147
    sput-object v12, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->INTERMENSTRUAL_BLEEDING:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 148
    .line 149
    new-instance v13, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 150
    .line 151
    const/16 v14, 0xc

    .line 152
    .line 153
    const/16 v15, 0x70

    .line 154
    .line 155
    const-string v3, "LEAN_BODY_MASS"

    .line 156
    .line 157
    invoke-direct {v13, v3, v14, v15}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 158
    .line 159
    .line 160
    sput-object v13, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->LEAN_BODY_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 161
    .line 162
    new-instance v14, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 163
    .line 164
    const/16 v3, 0xd

    .line 165
    .line 166
    const/16 v15, 0x71

    .line 167
    .line 168
    move-object/from16 v17, v0

    .line 169
    .line 170
    const-string v0, "MENSTRUATION_FLOW"

    .line 171
    .line 172
    invoke-direct {v14, v0, v3, v15}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 173
    .line 174
    .line 175
    sput-object v14, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->MENSTRUATION_FLOW:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 176
    .line 177
    new-instance v15, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 178
    .line 179
    const/16 v0, 0xe

    .line 180
    .line 181
    const/16 v3, 0x72

    .line 182
    .line 183
    move-object/from16 v18, v1

    .line 184
    .line 185
    const-string v1, "OVULATION_TEST"

    .line 186
    .line 187
    invoke-direct {v15, v1, v0, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 188
    .line 189
    .line 190
    sput-object v15, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->OVULATION_TEST:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 191
    .line 192
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 193
    .line 194
    const/16 v1, 0xf

    .line 195
    .line 196
    const/16 v3, 0x73

    .line 197
    .line 198
    move-object/from16 v19, v2

    .line 199
    .line 200
    const-string v2, "OXYGEN_SATURATION"

    .line 201
    .line 202
    invoke-direct {v0, v2, v1, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 203
    .line 204
    .line 205
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->OXYGEN_SATURATION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 206
    .line 207
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 208
    .line 209
    const/16 v2, 0x10

    .line 210
    .line 211
    const/16 v3, 0x74

    .line 212
    .line 213
    move-object/from16 v20, v0

    .line 214
    .line 215
    const-string v0, "RESPIRATORY_RATE"

    .line 216
    .line 217
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 218
    .line 219
    .line 220
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->RESPIRATORY_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 221
    .line 222
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 223
    .line 224
    const/16 v2, 0x11

    .line 225
    .line 226
    const/16 v3, 0x75

    .line 227
    .line 228
    move-object/from16 v21, v1

    .line 229
    .line 230
    const-string v1, "RESTING_HEART_RATE"

    .line 231
    .line 232
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 233
    .line 234
    .line 235
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->RESTING_HEART_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 236
    .line 237
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 238
    .line 239
    const/16 v2, 0x12

    .line 240
    .line 241
    const/16 v3, 0x76

    .line 242
    .line 243
    move-object/from16 v22, v0

    .line 244
    .line 245
    const-string v0, "SEXUAL_ACTIVITY"

    .line 246
    .line 247
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 248
    .line 249
    .line 250
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->SEXUAL_ACTIVITY:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 251
    .line 252
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 253
    .line 254
    const/16 v2, 0x13

    .line 255
    .line 256
    const/16 v3, 0x77

    .line 257
    .line 258
    move-object/from16 v23, v1

    .line 259
    .line 260
    const-string v1, "VO2_MAX"

    .line 261
    .line 262
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 263
    .line 264
    .line 265
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->VO2_MAX:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 266
    .line 267
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 268
    .line 269
    const/16 v2, 0x14

    .line 270
    .line 271
    const/16 v3, 0x78

    .line 272
    .line 273
    move-object/from16 v24, v0

    .line 274
    .line 275
    const-string v0, "WEIGHT"

    .line 276
    .line 277
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 278
    .line 279
    .line 280
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->WEIGHT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 281
    .line 282
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 283
    .line 284
    const-string v2, "DATA_NOT_SET"

    .line 285
    .line 286
    const/16 v3, 0x15

    .line 287
    .line 288
    move-object/from16 v25, v1

    .line 289
    .line 290
    const/4 v1, 0x0

    .line 291
    invoke-direct {v0, v2, v3, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 292
    .line 293
    .line 294
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->DATA_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 295
    .line 296
    move-object/from16 v3, v17

    .line 297
    .line 298
    move-object/from16 v1, v18

    .line 299
    .line 300
    move-object/from16 v2, v19

    .line 301
    .line 302
    move-object/from16 v16, v20

    .line 303
    .line 304
    move-object/from16 v17, v21

    .line 305
    .line 306
    move-object/from16 v18, v22

    .line 307
    .line 308
    move-object/from16 v19, v23

    .line 309
    .line 310
    move-object/from16 v20, v24

    .line 311
    .line 312
    move-object/from16 v21, v25

    .line 313
    .line 314
    move-object/from16 v22, v0

    .line 315
    .line 316
    filled-new-array/range {v1 .. v22}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 317
    .line 318
    .line 319
    move-result-object v0

    .line 320
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 321
    .line 322
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 8
    .line 9
    return-object v0
.end method
