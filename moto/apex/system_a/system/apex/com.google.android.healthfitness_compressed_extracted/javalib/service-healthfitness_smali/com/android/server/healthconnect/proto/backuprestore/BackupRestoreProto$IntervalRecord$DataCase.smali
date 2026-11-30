.class public final enum Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;
.super Ljava/lang/Enum;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;",
        ">;"
    }
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum ACTIVE_CALORIES_BURNED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum ACTIVITY_INTENSITY:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum ALCOHOL_CONSUMPTION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum CYCLING_PEDALING_CADENCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum DATA_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum DISTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum ELEVATION_GAINED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum EXERCISE_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum FLOORS_CLIMBED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum HEART_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum HYDRATION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum MENSTRUAL_CYCLE_PHASE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum MENSTRUATION_PERIOD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum MINDFULNESS_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum NICOTINE_INTAKE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum NUTRITION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum PLANNED_EXERCISE_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum POWER:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum SKIN_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum SLEEP_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum SPEED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum STEPS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum STEPS_CADENCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum SYMPTOMS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum TOTAL_CALORIES_BURNED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

.field public static final enum WHEELCHAIR_PUSHES:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 30

    .line 1
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 2
    .line 3
    const/16 v0, 0x65

    .line 4
    .line 5
    const-string v2, "ACTIVE_CALORIES_BURNED"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-direct {v1, v2, v3, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 9
    .line 10
    .line 11
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ACTIVE_CALORIES_BURNED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 12
    .line 13
    new-instance v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    const/16 v4, 0x66

    .line 17
    .line 18
    const-string v5, "ACTIVITY_INTENSITY"

    .line 19
    .line 20
    invoke-direct {v2, v5, v0, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 21
    .line 22
    .line 23
    sput-object v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ACTIVITY_INTENSITY:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 24
    .line 25
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 26
    .line 27
    const/4 v4, 0x2

    .line 28
    const/16 v5, 0x7b

    .line 29
    .line 30
    const-string v6, "ALCOHOL_CONSUMPTION"

    .line 31
    .line 32
    invoke-direct {v0, v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 33
    .line 34
    .line 35
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ALCOHOL_CONSUMPTION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 36
    .line 37
    new-instance v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 38
    .line 39
    const/4 v5, 0x3

    .line 40
    const/16 v6, 0x67

    .line 41
    .line 42
    const-string v7, "CYCLING_PEDALING_CADENCE"

    .line 43
    .line 44
    invoke-direct {v4, v7, v5, v6}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 45
    .line 46
    .line 47
    sput-object v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->CYCLING_PEDALING_CADENCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 48
    .line 49
    new-instance v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 50
    .line 51
    const/4 v6, 0x4

    .line 52
    const/16 v7, 0x68

    .line 53
    .line 54
    const-string v8, "DISTANCE"

    .line 55
    .line 56
    invoke-direct {v5, v8, v6, v7}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 57
    .line 58
    .line 59
    sput-object v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->DISTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 60
    .line 61
    new-instance v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 62
    .line 63
    const/4 v7, 0x5

    .line 64
    const/16 v8, 0x69

    .line 65
    .line 66
    const-string v9, "ELEVATION_GAINED"

    .line 67
    .line 68
    invoke-direct {v6, v9, v7, v8}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 69
    .line 70
    .line 71
    sput-object v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ELEVATION_GAINED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 72
    .line 73
    new-instance v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 74
    .line 75
    const/4 v8, 0x6

    .line 76
    const/16 v9, 0x6a

    .line 77
    .line 78
    const-string v10, "EXERCISE_SESSION"

    .line 79
    .line 80
    invoke-direct {v7, v10, v8, v9}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 81
    .line 82
    .line 83
    sput-object v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->EXERCISE_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 84
    .line 85
    new-instance v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 86
    .line 87
    const/4 v9, 0x7

    .line 88
    const/16 v10, 0x6b

    .line 89
    .line 90
    const-string v11, "FLOORS_CLIMBED"

    .line 91
    .line 92
    invoke-direct {v8, v11, v9, v10}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 93
    .line 94
    .line 95
    sput-object v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->FLOORS_CLIMBED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 96
    .line 97
    new-instance v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 98
    .line 99
    const/16 v10, 0x8

    .line 100
    .line 101
    const/16 v11, 0x6c

    .line 102
    .line 103
    const-string v12, "HEART_RATE"

    .line 104
    .line 105
    invoke-direct {v9, v12, v10, v11}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 106
    .line 107
    .line 108
    sput-object v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->HEART_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 109
    .line 110
    new-instance v10, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 111
    .line 112
    const/16 v11, 0x9

    .line 113
    .line 114
    const/16 v12, 0x6d

    .line 115
    .line 116
    const-string v13, "HYDRATION"

    .line 117
    .line 118
    invoke-direct {v10, v13, v11, v12}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 119
    .line 120
    .line 121
    sput-object v10, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->HYDRATION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 122
    .line 123
    new-instance v11, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 124
    .line 125
    const/16 v12, 0xa

    .line 126
    .line 127
    const/16 v13, 0x7c

    .line 128
    .line 129
    const-string v14, "MENSTRUAL_CYCLE_PHASE"

    .line 130
    .line 131
    invoke-direct {v11, v14, v12, v13}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 132
    .line 133
    .line 134
    sput-object v11, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->MENSTRUAL_CYCLE_PHASE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 135
    .line 136
    new-instance v12, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 137
    .line 138
    const/16 v13, 0xb

    .line 139
    .line 140
    const/16 v14, 0x6e

    .line 141
    .line 142
    const-string v15, "MENSTRUATION_PERIOD"

    .line 143
    .line 144
    invoke-direct {v12, v15, v13, v14}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 145
    .line 146
    .line 147
    sput-object v12, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->MENSTRUATION_PERIOD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 148
    .line 149
    new-instance v13, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 150
    .line 151
    const/16 v14, 0xc

    .line 152
    .line 153
    const/16 v15, 0x6f

    .line 154
    .line 155
    const-string v3, "MINDFULNESS_SESSION"

    .line 156
    .line 157
    invoke-direct {v13, v3, v14, v15}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 158
    .line 159
    .line 160
    sput-object v13, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->MINDFULNESS_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 161
    .line 162
    new-instance v14, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 163
    .line 164
    const/16 v3, 0xd

    .line 165
    .line 166
    const/16 v15, 0x79

    .line 167
    .line 168
    move-object/from16 v17, v0

    .line 169
    .line 170
    const-string v0, "NICOTINE_INTAKE"

    .line 171
    .line 172
    invoke-direct {v14, v0, v3, v15}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 173
    .line 174
    .line 175
    sput-object v14, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->NICOTINE_INTAKE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 176
    .line 177
    new-instance v15, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 178
    .line 179
    const/16 v0, 0xe

    .line 180
    .line 181
    const/16 v3, 0x70

    .line 182
    .line 183
    move-object/from16 v18, v1

    .line 184
    .line 185
    const-string v1, "NUTRITION"

    .line 186
    .line 187
    invoke-direct {v15, v1, v0, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 188
    .line 189
    .line 190
    sput-object v15, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->NUTRITION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 191
    .line 192
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 193
    .line 194
    const/16 v1, 0xf

    .line 195
    .line 196
    const/16 v3, 0x71

    .line 197
    .line 198
    move-object/from16 v19, v2

    .line 199
    .line 200
    const-string v2, "PLANNED_EXERCISE_SESSION"

    .line 201
    .line 202
    invoke-direct {v0, v2, v1, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 203
    .line 204
    .line 205
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->PLANNED_EXERCISE_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 206
    .line 207
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 208
    .line 209
    const/16 v2, 0x10

    .line 210
    .line 211
    const/16 v3, 0x72

    .line 212
    .line 213
    move-object/from16 v20, v0

    .line 214
    .line 215
    const-string v0, "POWER"

    .line 216
    .line 217
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 218
    .line 219
    .line 220
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->POWER:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 221
    .line 222
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 223
    .line 224
    const/16 v2, 0x11

    .line 225
    .line 226
    const/16 v3, 0x73

    .line 227
    .line 228
    move-object/from16 v21, v1

    .line 229
    .line 230
    const-string v1, "SKIN_TEMPERATURE"

    .line 231
    .line 232
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 233
    .line 234
    .line 235
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SKIN_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 236
    .line 237
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 238
    .line 239
    const/16 v2, 0x12

    .line 240
    .line 241
    const/16 v3, 0x74

    .line 242
    .line 243
    move-object/from16 v22, v0

    .line 244
    .line 245
    const-string v0, "SLEEP_SESSION"

    .line 246
    .line 247
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 248
    .line 249
    .line 250
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SLEEP_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 251
    .line 252
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 253
    .line 254
    const/16 v2, 0x13

    .line 255
    .line 256
    const/16 v3, 0x75

    .line 257
    .line 258
    move-object/from16 v23, v1

    .line 259
    .line 260
    const-string v1, "SPEED"

    .line 261
    .line 262
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 263
    .line 264
    .line 265
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SPEED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 266
    .line 267
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 268
    .line 269
    const/16 v2, 0x14

    .line 270
    .line 271
    const/16 v3, 0x64

    .line 272
    .line 273
    move-object/from16 v24, v0

    .line 274
    .line 275
    const-string v0, "STEPS"

    .line 276
    .line 277
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 278
    .line 279
    .line 280
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->STEPS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 281
    .line 282
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 283
    .line 284
    const/16 v2, 0x15

    .line 285
    .line 286
    const/16 v3, 0x76

    .line 287
    .line 288
    move-object/from16 v25, v1

    .line 289
    .line 290
    const-string v1, "STEPS_CADENCE"

    .line 291
    .line 292
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 293
    .line 294
    .line 295
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->STEPS_CADENCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 296
    .line 297
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 298
    .line 299
    const/16 v2, 0x16

    .line 300
    .line 301
    const/16 v3, 0x7a

    .line 302
    .line 303
    move-object/from16 v26, v0

    .line 304
    .line 305
    const-string v0, "SYMPTOMS"

    .line 306
    .line 307
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 308
    .line 309
    .line 310
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SYMPTOMS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 311
    .line 312
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 313
    .line 314
    const/16 v2, 0x17

    .line 315
    .line 316
    const/16 v3, 0x77

    .line 317
    .line 318
    move-object/from16 v27, v1

    .line 319
    .line 320
    const-string v1, "TOTAL_CALORIES_BURNED"

    .line 321
    .line 322
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 323
    .line 324
    .line 325
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->TOTAL_CALORIES_BURNED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 326
    .line 327
    new-instance v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 328
    .line 329
    const/16 v2, 0x18

    .line 330
    .line 331
    const/16 v3, 0x78

    .line 332
    .line 333
    move-object/from16 v28, v0

    .line 334
    .line 335
    const-string v0, "WHEELCHAIR_PUSHES"

    .line 336
    .line 337
    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 338
    .line 339
    .line 340
    sput-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->WHEELCHAIR_PUSHES:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 341
    .line 342
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 343
    .line 344
    const-string v2, "DATA_NOT_SET"

    .line 345
    .line 346
    const/16 v3, 0x19

    .line 347
    .line 348
    move-object/from16 v29, v1

    .line 349
    .line 350
    const/4 v1, 0x0

    .line 351
    invoke-direct {v0, v2, v3, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;-><init>(Ljava/lang/String;II)V

    .line 352
    .line 353
    .line 354
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->DATA_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 355
    .line 356
    move-object/from16 v3, v17

    .line 357
    .line 358
    move-object/from16 v1, v18

    .line 359
    .line 360
    move-object/from16 v2, v19

    .line 361
    .line 362
    move-object/from16 v16, v20

    .line 363
    .line 364
    move-object/from16 v17, v21

    .line 365
    .line 366
    move-object/from16 v18, v22

    .line 367
    .line 368
    move-object/from16 v19, v23

    .line 369
    .line 370
    move-object/from16 v20, v24

    .line 371
    .line 372
    move-object/from16 v21, v25

    .line 373
    .line 374
    move-object/from16 v22, v26

    .line 375
    .line 376
    move-object/from16 v23, v27

    .line 377
    .line 378
    move-object/from16 v24, v28

    .line 379
    .line 380
    move-object/from16 v25, v29

    .line 381
    .line 382
    move-object/from16 v26, v0

    .line 383
    .line 384
    filled-new-array/range {v1 .. v26}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 385
    .line 386
    .line 387
    move-result-object v0

    .line 388
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 389
    .line 390
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->$VALUES:[Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 8
    .line 9
    return-object v0
.end method
