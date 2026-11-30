.class public Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static getAllInternalDataTypeDescriptors()Ljava/util/List;
    .registers 55
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x2

    .line 6
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 7
    .line 8
    .line 9
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/ActiveCaloriesBurnedRecordHelper;

    .line 10
    .line 11
    invoke-direct {v2, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 12
    .line 13
    .line 14
    iput-object v2, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 15
    .line 16
    const/16 v2, 0x43

    .line 17
    .line 18
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 22
    .line 23
    .line 24
    const/4 v1, 0x1

    .line 25
    iput-boolean v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isActivityIntensityEnabled()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    const/16 v3, 0x2b

    .line 36
    .line 37
    const/16 v4, 0x2a

    .line 38
    .line 39
    if-eqz v0, :cond_3d

    .line 40
    .line 41
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 46
    .line 47
    .line 48
    new-instance v6, Lcom/android/server/healthconnect/fitness/recordhelpers/ActivityIntensityRecordHelper;

    .line 49
    .line 50
    invoke-direct {v6}, Lcom/android/server/healthconnect/fitness/recordhelpers/ActivityIntensityRecordHelper;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object v6, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 54
    .line 55
    const/16 v6, 0x4a

    .line 56
    .line 57
    invoke-static {v0, v6, v3}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    goto :goto_3e

    .line 62
    :cond_3d
    const/4 v0, 0x0

    .line 63
    :goto_3e
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isAlcoholConsumptionEnabled()Z

    .line 64
    .line 65
    .line 66
    move-result v6

    .line 67
    if-eqz v6, :cond_5b

    .line 68
    .line 69
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    const/16 v7, 0x2d

    .line 74
    .line 75
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 76
    .line 77
    .line 78
    new-instance v8, Lcom/android/server/healthconnect/fitness/recordhelpers/AlcoholConsumptionRecordHelper;

    .line 79
    .line 80
    invoke-direct {v8}, Lcom/android/server/healthconnect/fitness/recordhelpers/AlcoholConsumptionRecordHelper;-><init>()V

    .line 81
    .line 82
    .line 83
    iput-object v8, v6, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 84
    .line 85
    const/16 v8, 0x4d

    .line 86
    .line 87
    invoke-static {v6, v8, v7}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 88
    .line 89
    .line 90
    move-result-object v6

    .line 91
    goto :goto_5c

    .line 92
    :cond_5b
    const/4 v6, 0x0

    .line 93
    :goto_5c
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 94
    .line 95
    .line 96
    move-result-object v7

    .line 97
    const/16 v8, 0x14

    .line 98
    .line 99
    invoke-virtual {v7, v8}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 100
    .line 101
    .line 102
    new-instance v9, Lcom/android/server/healthconnect/fitness/recordhelpers/BasalBodyTemperatureRecordHelper;

    .line 103
    .line 104
    invoke-direct {v9, v8}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 105
    .line 106
    .line 107
    iput-object v9, v7, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 108
    .line 109
    const/16 v9, 0x41

    .line 110
    .line 111
    const/4 v10, 0x3

    .line 112
    invoke-static {v7, v9, v10}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 113
    .line 114
    .line 115
    move-result-object v7

    .line 116
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 117
    .line 118
    .line 119
    move-result-object v9

    .line 120
    const/16 v11, 0x10

    .line 121
    .line 122
    invoke-virtual {v9, v11}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 123
    .line 124
    .line 125
    new-instance v12, Lcom/android/server/healthconnect/fitness/recordhelpers/BasalMetabolicRateRecordHelper;

    .line 126
    .line 127
    invoke-direct {v12, v11}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 128
    .line 129
    .line 130
    iput-object v12, v9, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 131
    .line 132
    invoke-virtual {v9, v11}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 133
    .line 134
    .line 135
    const/4 v12, 0x4

    .line 136
    invoke-virtual {v9, v12}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 137
    .line 138
    .line 139
    iput-boolean v1, v9, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mIsDerived:Z

    .line 140
    .line 141
    invoke-virtual {v9}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 142
    .line 143
    .line 144
    move-result-object v9

    .line 145
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 146
    .line 147
    .line 148
    move-result-object v13

    .line 149
    const/16 v14, 0x19

    .line 150
    .line 151
    invoke-virtual {v13, v14}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 152
    .line 153
    .line 154
    new-instance v15, Lcom/android/server/healthconnect/fitness/recordhelpers/BloodGlucoseRecordHelper;

    .line 155
    .line 156
    invoke-direct {v15, v14}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 157
    .line 158
    .line 159
    iput-object v15, v13, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 160
    .line 161
    const/16 v15, 0x11

    .line 162
    .line 163
    const/4 v5, 0x5

    .line 164
    invoke-static {v13, v15, v5}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 165
    .line 166
    .line 167
    move-result-object v13

    .line 168
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 169
    .line 170
    .line 171
    move-result-object v14

    .line 172
    const/16 v4, 0x17

    .line 173
    .line 174
    invoke-virtual {v14, v4}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 175
    .line 176
    .line 177
    new-instance v3, Lcom/android/server/healthconnect/fitness/recordhelpers/BloodPressureRecordHelper;

    .line 178
    .line 179
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 180
    .line 181
    .line 182
    iput-object v3, v14, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 183
    .line 184
    const/16 v3, 0x12

    .line 185
    .line 186
    const/4 v4, 0x6

    .line 187
    invoke-static {v14, v3, v4}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 188
    .line 189
    .line 190
    move-result-object v14

    .line 191
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 192
    .line 193
    .line 194
    move-result-object v3

    .line 195
    invoke-virtual {v3, v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 196
    .line 197
    .line 198
    new-instance v10, Lcom/android/server/healthconnect/fitness/recordhelpers/BodyFatRecordHelper;

    .line 199
    .line 200
    invoke-direct {v10, v15}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 201
    .line 202
    .line 203
    iput-object v10, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 204
    .line 205
    const/16 v10, 0x13

    .line 206
    .line 207
    const/4 v15, 0x7

    .line 208
    invoke-static {v3, v10, v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 209
    .line 210
    .line 211
    move-result-object v3

    .line 212
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 213
    .line 214
    .line 215
    move-result-object v11

    .line 216
    const/16 v5, 0x1d

    .line 217
    .line 218
    invoke-virtual {v11, v5}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 219
    .line 220
    .line 221
    new-instance v12, Lcom/android/server/healthconnect/fitness/recordhelpers/BodyTemperatureRecordHelper;

    .line 222
    .line 223
    invoke-direct {v12, v5}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 224
    .line 225
    .line 226
    iput-object v12, v11, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 227
    .line 228
    const/16 v12, 0x8

    .line 229
    .line 230
    invoke-static {v11, v8, v12}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 231
    .line 232
    .line 233
    move-result-object v11

    .line 234
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 235
    .line 236
    .line 237
    move-result-object v5

    .line 238
    const/16 v8, 0x22

    .line 239
    .line 240
    invoke-virtual {v5, v8}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 241
    .line 242
    .line 243
    new-instance v12, Lcom/android/server/healthconnect/fitness/recordhelpers/BodyWaterMassRecordHelper;

    .line 244
    .line 245
    invoke-direct {v12, v8}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 246
    .line 247
    .line 248
    iput-object v12, v5, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 249
    .line 250
    const/16 v12, 0x40

    .line 251
    .line 252
    const/16 v8, 0x26

    .line 253
    .line 254
    invoke-static {v5, v12, v8}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 255
    .line 256
    .line 257
    move-result-object v5

    .line 258
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 259
    .line 260
    .line 261
    move-result-object v12

    .line 262
    const/16 v8, 0x20

    .line 263
    .line 264
    invoke-virtual {v12, v8}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 265
    .line 266
    .line 267
    new-instance v4, Lcom/android/server/healthconnect/fitness/recordhelpers/BoneMassRecordHelper;

    .line 268
    .line 269
    invoke-direct {v4, v8}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 270
    .line 271
    .line 272
    iput-object v4, v12, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 273
    .line 274
    const/16 v4, 0x15

    .line 275
    .line 276
    const/16 v8, 0x9

    .line 277
    .line 278
    invoke-static {v12, v4, v8}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 279
    .line 280
    .line 281
    move-result-object v12

    .line 282
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 283
    .line 284
    .line 285
    move-result-object v4

    .line 286
    invoke-virtual {v4, v10}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 287
    .line 288
    .line 289
    new-instance v8, Lcom/android/server/healthconnect/fitness/recordhelpers/CervicalMucusRecordHelper;

    .line 290
    .line 291
    invoke-direct {v8, v10}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 292
    .line 293
    .line 294
    iput-object v8, v4, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 295
    .line 296
    const/16 v8, 0x16

    .line 297
    .line 298
    const/16 v10, 0xa

    .line 299
    .line 300
    invoke-static {v4, v8, v10}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 301
    .line 302
    .line 303
    move-result-object v4

    .line 304
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCyclePhasesEnabled()Z

    .line 305
    .line 306
    .line 307
    move-result v37

    .line 308
    if-eqz v37, :cond_14e

    .line 309
    .line 310
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 311
    .line 312
    .line 313
    move-result-object v8

    .line 314
    const/16 v10, 0x2e

    .line 315
    .line 316
    invoke-virtual {v8, v10}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 317
    .line 318
    .line 319
    new-instance v10, Lcom/android/server/healthconnect/fitness/recordhelpers/MenstrualCyclePhaseRecordHelper;

    .line 320
    .line 321
    invoke-direct {v10}, Lcom/android/server/healthconnect/fitness/recordhelpers/MenstrualCyclePhaseRecordHelper;-><init>()V

    .line 322
    .line 323
    .line 324
    iput-object v10, v8, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 325
    .line 326
    const/16 v10, 0x4e

    .line 327
    .line 328
    const/16 v15, 0x2f

    .line 329
    .line 330
    invoke-static {v8, v10, v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 331
    .line 332
    .line 333
    move-result-object v8

    .line 334
    goto :goto_14f

    .line 335
    :cond_14e
    const/4 v8, 0x0

    .line 336
    :goto_14f
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 337
    .line 338
    .line 339
    move-result-object v10

    .line 340
    const/16 v15, 0xc

    .line 341
    .line 342
    invoke-virtual {v10, v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 343
    .line 344
    .line 345
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/CyclingPedalingCadenceRecordHelper;

    .line 346
    .line 347
    invoke-direct {v1, v15}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 348
    .line 349
    .line 350
    iput-object v1, v10, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 351
    .line 352
    const/16 v1, 0x3a

    .line 353
    .line 354
    invoke-virtual {v10, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 355
    .line 356
    .line 357
    const/16 v1, 0xb

    .line 358
    .line 359
    invoke-virtual {v10, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 360
    .line 361
    .line 362
    const/4 v1, 0x1

    .line 363
    iput-boolean v1, v10, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 364
    .line 365
    invoke-virtual {v10}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 366
    .line 367
    .line 368
    move-result-object v10

    .line 369
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 370
    .line 371
    .line 372
    move-result-object v1

    .line 373
    const/4 v15, 0x7

    .line 374
    invoke-virtual {v1, v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 375
    .line 376
    .line 377
    move-object/from16 v39, v0

    .line 378
    .line 379
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/DistanceRecordHelper;

    .line 380
    .line 381
    invoke-direct {v0, v15}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 382
    .line 383
    .line 384
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 385
    .line 386
    const/4 v0, 0x6

    .line 387
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 388
    .line 389
    .line 390
    const/16 v0, 0xc

    .line 391
    .line 392
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 393
    .line 394
    .line 395
    const/4 v0, 0x1

    .line 396
    iput-boolean v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 397
    .line 398
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 399
    .line 400
    .line 401
    move-result-object v1

    .line 402
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 403
    .line 404
    .line 405
    move-result-object v0

    .line 406
    const/4 v15, 0x4

    .line 407
    invoke-virtual {v0, v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 408
    .line 409
    .line 410
    move-object/from16 v44, v1

    .line 411
    .line 412
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/ElevationGainedRecordHelper;

    .line 413
    .line 414
    invoke-direct {v1, v15}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 415
    .line 416
    .line 417
    iput-object v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 418
    .line 419
    const/4 v15, 0x7

    .line 420
    invoke-virtual {v0, v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 421
    .line 422
    .line 423
    const/16 v1, 0xd

    .line 424
    .line 425
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 426
    .line 427
    .line 428
    const/4 v15, 0x1

    .line 429
    iput-boolean v15, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 430
    .line 431
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 432
    .line 433
    .line 434
    move-result-object v0

    .line 435
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 436
    .line 437
    .line 438
    move-result-object v15

    .line 439
    const/16 v1, 0x25

    .line 440
    .line 441
    invoke-virtual {v15, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 442
    .line 443
    .line 444
    move-object/from16 v45, v0

    .line 445
    .line 446
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;

    .line 447
    .line 448
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 449
    .line 450
    .line 451
    iput-object v0, v15, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 452
    .line 453
    const/16 v0, 0xe

    .line 454
    .line 455
    const/4 v1, 0x4

    .line 456
    invoke-static {v15, v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 457
    .line 458
    .line 459
    move-result-object v1

    .line 460
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 461
    .line 462
    .line 463
    move-result-object v15

    .line 464
    const/4 v0, 0x5

    .line 465
    invoke-virtual {v15, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 466
    .line 467
    .line 468
    move-object/from16 v25, v1

    .line 469
    .line 470
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/FloorsClimbedRecordHelper;

    .line 471
    .line 472
    invoke-direct {v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 473
    .line 474
    .line 475
    iput-object v1, v15, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 476
    .line 477
    const/16 v0, 0x8

    .line 478
    .line 479
    invoke-virtual {v15, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 480
    .line 481
    .line 482
    const/16 v0, 0xf

    .line 483
    .line 484
    invoke-virtual {v15, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 485
    .line 486
    .line 487
    const/4 v1, 0x1

    .line 488
    iput-boolean v1, v15, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 489
    .line 490
    invoke-virtual {v15}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 491
    .line 492
    .line 493
    move-result-object v15

    .line 494
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 495
    .line 496
    .line 497
    move-result-object v0

    .line 498
    const/16 v1, 0xb

    .line 499
    .line 500
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 501
    .line 502
    .line 503
    move-object/from16 v41, v2

    .line 504
    .line 505
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/HeartRateRecordHelper;

    .line 506
    .line 507
    invoke-direct {v2, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 508
    .line 509
    .line 510
    iput-object v2, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 511
    .line 512
    const/16 v1, 0x38

    .line 513
    .line 514
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 515
    .line 516
    .line 517
    const/16 v1, 0x10

    .line 518
    .line 519
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 520
    .line 521
    .line 522
    const/4 v1, 0x1

    .line 523
    iput-boolean v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 524
    .line 525
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 526
    .line 527
    .line 528
    move-result-object v0

    .line 529
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 530
    .line 531
    .line 532
    move-result-object v1

    .line 533
    const/16 v2, 0x23

    .line 534
    .line 535
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 536
    .line 537
    .line 538
    move-object/from16 v24, v0

    .line 539
    .line 540
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/HeartRateVariabilityRmssdHelper;

    .line 541
    .line 542
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 543
    .line 544
    .line 545
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 546
    .line 547
    const/16 v0, 0x1f

    .line 548
    .line 549
    const/16 v2, 0x27

    .line 550
    .line 551
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 552
    .line 553
    .line 554
    move-result-object v1

    .line 555
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 556
    .line 557
    .line 558
    move-result-object v0

    .line 559
    const/16 v2, 0x18

    .line 560
    .line 561
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 562
    .line 563
    .line 564
    move-object/from16 v48, v1

    .line 565
    .line 566
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/HeightRecordHelper;

    .line 567
    .line 568
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 569
    .line 570
    .line 571
    iput-object v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 572
    .line 573
    const/16 v1, 0x1c

    .line 574
    .line 575
    const/16 v2, 0x11

    .line 576
    .line 577
    invoke-static {v0, v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 578
    .line 579
    .line 580
    move-result-object v0

    .line 581
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 582
    .line 583
    .line 584
    move-result-object v2

    .line 585
    const/4 v1, 0x3

    .line 586
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 587
    .line 588
    .line 589
    move-object/from16 v22, v0

    .line 590
    .line 591
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/HydrationRecordHelper;

    .line 592
    .line 593
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 594
    .line 595
    .line 596
    iput-object v0, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 597
    .line 598
    const/16 v0, 0x9

    .line 599
    .line 600
    const/16 v1, 0x12

    .line 601
    .line 602
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 603
    .line 604
    .line 605
    move-result-object v2

    .line 606
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 607
    .line 608
    .line 609
    move-result-object v0

    .line 610
    const/16 v1, 0x24

    .line 611
    .line 612
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 613
    .line 614
    .line 615
    move-object/from16 v50, v2

    .line 616
    .line 617
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/IntermenstrualBleedingRecordHelper;

    .line 618
    .line 619
    invoke-direct {v2, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 620
    .line 621
    .line 622
    iput-object v2, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 623
    .line 624
    const/16 v2, 0x46

    .line 625
    .line 626
    const/16 v1, 0x28

    .line 627
    .line 628
    invoke-static {v0, v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 629
    .line 630
    .line 631
    move-result-object v0

    .line 632
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 633
    .line 634
    .line 635
    move-result-object v1

    .line 636
    const/16 v2, 0x1b

    .line 637
    .line 638
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 639
    .line 640
    .line 641
    move-object/from16 v51, v0

    .line 642
    .line 643
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/LeanBodyMassRecordHelper;

    .line 644
    .line 645
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 646
    .line 647
    .line 648
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 649
    .line 650
    const/16 v0, 0x27

    .line 651
    .line 652
    const/16 v2, 0x13

    .line 653
    .line 654
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 655
    .line 656
    .line 657
    move-result-object v1

    .line 658
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 659
    .line 660
    .line 661
    move-result-object v0

    .line 662
    const/16 v2, 0x15

    .line 663
    .line 664
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 665
    .line 666
    .line 667
    move-object/from16 v52, v1

    .line 668
    .line 669
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/MenstruationFlowRecordHelper;

    .line 670
    .line 671
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 672
    .line 673
    .line 674
    iput-object v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 675
    .line 676
    const/16 v1, 0x29

    .line 677
    .line 678
    const/16 v2, 0x14

    .line 679
    .line 680
    invoke-static {v0, v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 681
    .line 682
    .line 683
    move-result-object v0

    .line 684
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 685
    .line 686
    .line 687
    move-result-object v2

    .line 688
    const/16 v1, 0xa

    .line 689
    .line 690
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 691
    .line 692
    .line 693
    move-object/from16 v53, v0

    .line 694
    .line 695
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/MenstruationPeriodRecordHelper;

    .line 696
    .line 697
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 698
    .line 699
    .line 700
    iput-object v0, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 701
    .line 702
    const/16 v0, 0x45

    .line 703
    .line 704
    const/16 v1, 0x29

    .line 705
    .line 706
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 707
    .line 708
    .line 709
    move-result-object v0

    .line 710
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 711
    .line 712
    .line 713
    move-result-object v2

    .line 714
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 715
    .line 716
    .line 717
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/MindfulnessSessionRecordHelper;

    .line 718
    .line 719
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/MindfulnessSessionRecordHelper;-><init>()V

    .line 720
    .line 721
    .line 722
    iput-object v1, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 723
    .line 724
    const/16 v1, 0x49

    .line 725
    .line 726
    move-object/from16 v28, v0

    .line 727
    .line 728
    const/16 v0, 0x25

    .line 729
    .line 730
    invoke-static {v2, v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 731
    .line 732
    .line 733
    move-result-object v0

    .line 734
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isNicotineIntakeEnabled()Z

    .line 735
    .line 736
    .line 737
    move-result v1

    .line 738
    if-eqz v1, :cond_2fe

    .line 739
    .line 740
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 741
    .line 742
    .line 743
    move-result-object v1

    .line 744
    const/16 v2, 0x2b

    .line 745
    .line 746
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 747
    .line 748
    .line 749
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/NicotineIntakeRecordHelper;

    .line 750
    .line 751
    invoke-direct {v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/NicotineIntakeRecordHelper;-><init>()V

    .line 752
    .line 753
    .line 754
    iput-object v2, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 755
    .line 756
    const/16 v2, 0x4b

    .line 757
    .line 758
    move-object/from16 v46, v0

    .line 759
    .line 760
    const/16 v0, 0x2c

    .line 761
    .line 762
    invoke-static {v1, v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 763
    .line 764
    .line 765
    move-result-object v0

    .line 766
    goto :goto_301

    .line 767
    :cond_2fe
    move-object/from16 v46, v0

    .line 768
    .line 769
    const/4 v0, 0x0

    .line 770
    :goto_301
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 771
    .line 772
    .line 773
    move-result-object v1

    .line 774
    const/16 v2, 0x8

    .line 775
    .line 776
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 777
    .line 778
    .line 779
    move-object/from16 v29, v0

    .line 780
    .line 781
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;

    .line 782
    .line 783
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 784
    .line 785
    .line 786
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 787
    .line 788
    const/16 v0, 0xa

    .line 789
    .line 790
    const/16 v2, 0x15

    .line 791
    .line 792
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 793
    .line 794
    .line 795
    move-result-object v0

    .line 796
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 797
    .line 798
    .line 799
    move-result-object v1

    .line 800
    const/16 v2, 0x1e

    .line 801
    .line 802
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 803
    .line 804
    .line 805
    move-object/from16 v34, v0

    .line 806
    .line 807
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/OvulationTestRecordHelper;

    .line 808
    .line 809
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 810
    .line 811
    .line 812
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 813
    .line 814
    const/16 v0, 0x2a

    .line 815
    .line 816
    const/16 v2, 0x16

    .line 817
    .line 818
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 819
    .line 820
    .line 821
    move-result-object v1

    .line 822
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 823
    .line 824
    .line 825
    move-result-object v0

    .line 826
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 827
    .line 828
    .line 829
    move-object/from16 v38, v1

    .line 830
    .line 831
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/OxygenSaturationRecordHelper;

    .line 832
    .line 833
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 834
    .line 835
    .line 836
    iput-object v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 837
    .line 838
    const/16 v1, 0x17

    .line 839
    .line 840
    const/16 v2, 0x2b

    .line 841
    .line 842
    invoke-static {v0, v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 843
    .line 844
    .line 845
    move-result-object v0

    .line 846
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 847
    .line 848
    .line 849
    move-result-object v1

    .line 850
    const/16 v2, 0x28

    .line 851
    .line 852
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 853
    .line 854
    .line 855
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/PlannedExerciseSessionRecordHelper;

    .line 856
    .line 857
    invoke-direct {v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/PlannedExerciseSessionRecordHelper;-><init>()V

    .line 858
    .line 859
    .line 860
    iput-object v2, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 861
    .line 862
    const/16 v2, 0x48

    .line 863
    .line 864
    move-object/from16 v19, v0

    .line 865
    .line 866
    const/16 v0, 0x24

    .line 867
    .line 868
    invoke-static {v1, v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 869
    .line 870
    .line 871
    move-result-object v0

    .line 872
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 873
    .line 874
    .line 875
    move-result-object v1

    .line 876
    const/16 v2, 0xd

    .line 877
    .line 878
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 879
    .line 880
    .line 881
    move-object/from16 v20, v0

    .line 882
    .line 883
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/PowerRecordHelper;

    .line 884
    .line 885
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 886
    .line 887
    .line 888
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 889
    .line 890
    const/16 v0, 0x3c

    .line 891
    .line 892
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 893
    .line 894
    .line 895
    const/16 v0, 0x18

    .line 896
    .line 897
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 898
    .line 899
    .line 900
    const/4 v0, 0x1

    .line 901
    iput-boolean v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 902
    .line 903
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 904
    .line 905
    .line 906
    move-result-object v0

    .line 907
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 908
    .line 909
    .line 910
    move-result-object v1

    .line 911
    const/16 v2, 0x1f

    .line 912
    .line 913
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 914
    .line 915
    .line 916
    move-object/from16 v49, v0

    .line 917
    .line 918
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RespiratoryRateRecordHelper;

    .line 919
    .line 920
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 921
    .line 922
    .line 923
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 924
    .line 925
    const/16 v0, 0x2e

    .line 926
    .line 927
    const/16 v2, 0x19

    .line 928
    .line 929
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 930
    .line 931
    .line 932
    move-result-object v0

    .line 933
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 934
    .line 935
    .line 936
    move-result-object v1

    .line 937
    const/16 v2, 0x21

    .line 938
    .line 939
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 940
    .line 941
    .line 942
    move-object/from16 v17, v0

    .line 943
    .line 944
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RestingHeartRateRecordHelper;

    .line 945
    .line 946
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 947
    .line 948
    .line 949
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 950
    .line 951
    const/16 v0, 0x2f

    .line 952
    .line 953
    const/16 v2, 0x1a

    .line 954
    .line 955
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 956
    .line 957
    .line 958
    move-result-object v0

    .line 959
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 960
    .line 961
    .line 962
    move-result-object v1

    .line 963
    const/16 v2, 0x1c

    .line 964
    .line 965
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 966
    .line 967
    .line 968
    move-object/from16 v54, v0

    .line 969
    .line 970
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SexualActivityRecordHelper;

    .line 971
    .line 972
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 973
    .line 974
    .line 975
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 976
    .line 977
    const/16 v0, 0x30

    .line 978
    .line 979
    const/16 v2, 0x1b

    .line 980
    .line 981
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 982
    .line 983
    .line 984
    move-result-object v0

    .line 985
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 986
    .line 987
    .line 988
    move-result-object v1

    .line 989
    const/16 v2, 0x27

    .line 990
    .line 991
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 992
    .line 993
    .line 994
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/SkinTemperatureRecordHelper;

    .line 995
    .line 996
    invoke-direct {v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/SkinTemperatureRecordHelper;-><init>()V

    .line 997
    .line 998
    .line 999
    iput-object v2, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1000
    .line 1001
    const/16 v2, 0x47

    .line 1002
    .line 1003
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 1004
    .line 1005
    .line 1006
    const/16 v2, 0x23

    .line 1007
    .line 1008
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 1009
    .line 1010
    .line 1011
    const/4 v2, 0x1

    .line 1012
    iput-boolean v2, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 1013
    .line 1014
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1015
    .line 1016
    .line 1017
    move-result-object v1

    .line 1018
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v2

    .line 1022
    move-object/from16 v36, v0

    .line 1023
    .line 1024
    const/16 v0, 0x26

    .line 1025
    .line 1026
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1027
    .line 1028
    .line 1029
    move-object/from16 v31, v1

    .line 1030
    .line 1031
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SleepSessionRecordHelper;

    .line 1032
    .line 1033
    invoke-direct {v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1034
    .line 1035
    .line 1036
    iput-object v1, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1037
    .line 1038
    const/16 v0, 0x2a

    .line 1039
    .line 1040
    const/16 v1, 0xc

    .line 1041
    .line 1042
    invoke-static {v2, v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1043
    .line 1044
    .line 1045
    move-result-object v0

    .line 1046
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1047
    .line 1048
    .line 1049
    move-result-object v1

    .line 1050
    const/16 v2, 0xe

    .line 1051
    .line 1052
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1053
    .line 1054
    .line 1055
    move-object/from16 v18, v0

    .line 1056
    .line 1057
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SpeedRecordHelper;

    .line 1058
    .line 1059
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1060
    .line 1061
    .line 1062
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1063
    .line 1064
    const/16 v0, 0x3d

    .line 1065
    .line 1066
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 1067
    .line 1068
    .line 1069
    const/16 v2, 0x1c

    .line 1070
    .line 1071
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 1072
    .line 1073
    .line 1074
    const/4 v0, 0x1

    .line 1075
    iput-boolean v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 1076
    .line 1077
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v1

    .line 1081
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1082
    .line 1083
    .line 1084
    move-result-object v2

    .line 1085
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1086
    .line 1087
    .line 1088
    move-object/from16 v23, v1

    .line 1089
    .line 1090
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/StepsRecordHelper;

    .line 1091
    .line 1092
    invoke-direct {v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1093
    .line 1094
    .line 1095
    iput-object v1, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1096
    .line 1097
    const/16 v1, 0xd

    .line 1098
    .line 1099
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 1100
    .line 1101
    .line 1102
    const/16 v1, 0x1d

    .line 1103
    .line 1104
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 1105
    .line 1106
    .line 1107
    iput-boolean v0, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 1108
    .line 1109
    invoke-virtual {v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1110
    .line 1111
    .line 1112
    move-result-object v1

    .line 1113
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1114
    .line 1115
    .line 1116
    move-result-object v2

    .line 1117
    const/16 v0, 0xf

    .line 1118
    .line 1119
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1120
    .line 1121
    .line 1122
    move-object/from16 v26, v1

    .line 1123
    .line 1124
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/StepsCadenceRecordHelper;

    .line 1125
    .line 1126
    invoke-direct {v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1127
    .line 1128
    .line 1129
    iput-object v1, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1130
    .line 1131
    const/16 v0, 0x3e

    .line 1132
    .line 1133
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 1134
    .line 1135
    .line 1136
    const/16 v0, 0x1e

    .line 1137
    .line 1138
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 1139
    .line 1140
    .line 1141
    const/4 v0, 0x1

    .line 1142
    iput-boolean v0, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 1143
    .line 1144
    invoke-virtual {v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1145
    .line 1146
    .line 1147
    move-result-object v42

    .line 1148
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1149
    .line 1150
    .line 1151
    move-result-object v1

    .line 1152
    const/16 v2, 0x9

    .line 1153
    .line 1154
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1155
    .line 1156
    .line 1157
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/TotalCaloriesBurnedRecordHelper;

    .line 1158
    .line 1159
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1160
    .line 1161
    .line 1162
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1163
    .line 1164
    const/16 v0, 0x42

    .line 1165
    .line 1166
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdForUuid$1(I)V

    .line 1167
    .line 1168
    .line 1169
    const/16 v2, 0x1f

    .line 1170
    .line 1171
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setLoggingEnum$1(I)V

    .line 1172
    .line 1173
    .line 1174
    const/4 v0, 0x1

    .line 1175
    iput-boolean v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mIsDerived:Z

    .line 1176
    .line 1177
    iput-boolean v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mSupportGranularityLogging:Z

    .line 1178
    .line 1179
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->build()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1180
    .line 1181
    .line 1182
    move-result-object v43

    .line 1183
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1184
    .line 1185
    .line 1186
    move-result-object v0

    .line 1187
    const/16 v1, 0x12

    .line 1188
    .line 1189
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1190
    .line 1191
    .line 1192
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/Vo2MaxRecordHelper;

    .line 1193
    .line 1194
    invoke-direct {v2, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1195
    .line 1196
    .line 1197
    iput-object v2, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1198
    .line 1199
    const/16 v1, 0x33

    .line 1200
    .line 1201
    const/16 v2, 0x20

    .line 1202
    .line 1203
    invoke-static {v0, v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1204
    .line 1205
    .line 1206
    move-result-object v0

    .line 1207
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1208
    .line 1209
    .line 1210
    move-result-object v1

    .line 1211
    const/16 v2, 0x1a

    .line 1212
    .line 1213
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1214
    .line 1215
    .line 1216
    move-object/from16 v21, v0

    .line 1217
    .line 1218
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/WeightRecordHelper;

    .line 1219
    .line 1220
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1221
    .line 1222
    .line 1223
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1224
    .line 1225
    const/16 v0, 0x35

    .line 1226
    .line 1227
    const/16 v2, 0x21

    .line 1228
    .line 1229
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1230
    .line 1231
    .line 1232
    move-result-object v0

    .line 1233
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1234
    .line 1235
    .line 1236
    move-result-object v1

    .line 1237
    const/4 v2, 0x6

    .line 1238
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1239
    .line 1240
    .line 1241
    move-object/from16 v27, v0

    .line 1242
    .line 1243
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/WheelchairPushesRecordHelper;

    .line 1244
    .line 1245
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 1246
    .line 1247
    .line 1248
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1249
    .line 1250
    const/16 v0, 0x3f

    .line 1251
    .line 1252
    const/16 v2, 0x22

    .line 1253
    .line 1254
    invoke-static {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1255
    .line 1256
    .line 1257
    move-result-object v0

    .line 1258
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isSymptomsEnabled()Z

    .line 1259
    .line 1260
    .line 1261
    move-result v1

    .line 1262
    if-eqz v1, :cond_553

    .line 1263
    .line 1264
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->builder()Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v1

    .line 1268
    const/16 v2, 0x2c

    .line 1269
    .line 1270
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->setRecordTypeIdentifier$1(I)V

    .line 1271
    .line 1272
    .line 1273
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper;

    .line 1274
    .line 1275
    invoke-direct {v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper;-><init>()V

    .line 1276
    .line 1277
    .line 1278
    iput-object v2, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 1279
    .line 1280
    const/16 v2, 0x4c

    .line 1281
    .line 1282
    move-object/from16 v30, v0

    .line 1283
    .line 1284
    const/4 v0, 0x1

    .line 1285
    invoke-static {v1, v2, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticOutline0;->m(Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor$Builder;II)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1286
    .line 1287
    .line 1288
    move-result-object v0

    .line 1289
    move-object/from16 v47, v0

    .line 1290
    .line 1291
    move-object/from16 v35, v17

    .line 1292
    .line 1293
    move-object/from16 v17, v45

    .line 1294
    .line 1295
    move-object/from16 v45, v27

    .line 1296
    .line 1297
    move-object/from16 v27, v28

    .line 1298
    .line 1299
    move-object/from16 v28, v46

    .line 1300
    .line 1301
    move-object/from16 v46, v30

    .line 1302
    .line 1303
    move-object v2, v14

    .line 1304
    move-object v14, v8

    .line 1305
    move-object v8, v2

    .line 1306
    move-object/from16 v2, v38

    .line 1307
    .line 1308
    move-object/from16 v38, v31

    .line 1309
    .line 1310
    move-object/from16 v31, v2

    .line 1311
    .line 1312
    move-object/from16 v32, v19

    .line 1313
    .line 1314
    move-object/from16 v33, v20

    .line 1315
    .line 1316
    move-object/from16 v40, v23

    .line 1317
    .line 1318
    move-object/from16 v20, v24

    .line 1319
    .line 1320
    move-object/from16 v37, v36

    .line 1321
    .line 1322
    move-object/from16 v2, v41

    .line 1323
    .line 1324
    move-object/from16 v16, v44

    .line 1325
    .line 1326
    move-object/from16 v23, v50

    .line 1327
    .line 1328
    move-object/from16 v24, v51

    .line 1329
    .line 1330
    move-object/from16 v36, v54

    .line 1331
    .line 1332
    move-object/from16 v19, v15

    .line 1333
    .line 1334
    move-object/from16 v44, v21

    .line 1335
    .line 1336
    move-object/from16 v41, v26

    .line 1337
    .line 1338
    move-object/from16 v21, v48

    .line 1339
    .line 1340
    move-object/from16 v26, v53

    .line 1341
    .line 1342
    move-object v15, v10

    .line 1343
    move-object v10, v11

    .line 1344
    move-object/from16 v30, v34

    .line 1345
    .line 1346
    move-object/from16 v34, v49

    .line 1347
    .line 1348
    :goto_543
    move-object v11, v5

    .line 1349
    move-object v5, v7

    .line 1350
    move-object v7, v13

    .line 1351
    move-object v13, v4

    .line 1352
    move-object v4, v6

    .line 1353
    move-object v6, v9

    .line 1354
    move-object v9, v3

    .line 1355
    move-object/from16 v3, v39

    .line 1356
    .line 1357
    move-object/from16 v39, v18

    .line 1358
    .line 1359
    move-object/from16 v18, v25

    .line 1360
    .line 1361
    move-object/from16 v25, v52

    .line 1362
    .line 1363
    goto :goto_58f

    .line 1364
    :cond_553
    move-object/from16 v35, v17

    .line 1365
    .line 1366
    move-object/from16 v17, v45

    .line 1367
    .line 1368
    const/16 v47, 0x0

    .line 1369
    .line 1370
    move-object/from16 v45, v27

    .line 1371
    .line 1372
    move-object/from16 v27, v28

    .line 1373
    .line 1374
    move-object/from16 v28, v46

    .line 1375
    .line 1376
    move-object/from16 v46, v0

    .line 1377
    .line 1378
    move-object v2, v14

    .line 1379
    move-object v14, v8

    .line 1380
    move-object v8, v2

    .line 1381
    move-object/from16 v2, v38

    .line 1382
    .line 1383
    move-object/from16 v38, v31

    .line 1384
    .line 1385
    move-object/from16 v31, v2

    .line 1386
    .line 1387
    move-object/from16 v32, v19

    .line 1388
    .line 1389
    move-object/from16 v33, v20

    .line 1390
    .line 1391
    move-object/from16 v40, v23

    .line 1392
    .line 1393
    move-object/from16 v20, v24

    .line 1394
    .line 1395
    move-object/from16 v30, v34

    .line 1396
    .line 1397
    move-object/from16 v37, v36

    .line 1398
    .line 1399
    move-object/from16 v2, v41

    .line 1400
    .line 1401
    move-object/from16 v16, v44

    .line 1402
    .line 1403
    move-object/from16 v34, v49

    .line 1404
    .line 1405
    move-object/from16 v23, v50

    .line 1406
    .line 1407
    move-object/from16 v24, v51

    .line 1408
    .line 1409
    move-object/from16 v36, v54

    .line 1410
    .line 1411
    move-object/from16 v19, v15

    .line 1412
    .line 1413
    move-object/from16 v44, v21

    .line 1414
    .line 1415
    move-object/from16 v41, v26

    .line 1416
    .line 1417
    move-object/from16 v21, v48

    .line 1418
    .line 1419
    move-object/from16 v26, v53

    .line 1420
    .line 1421
    move-object v15, v10

    .line 1422
    move-object v10, v11

    .line 1423
    goto :goto_543

    .line 1424
    :goto_58f
    filled-new-array/range {v2 .. v47}, [Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 1425
    .line 1426
    .line 1427
    move-result-object v0

    .line 1428
    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 1429
    .line 1430
    .line 1431
    move-result-object v0

    .line 1432
    new-instance v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptors$$ExternalSyntheticLambda1;

    .line 1433
    .line 1434
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 1435
    .line 1436
    .line 1437
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 1438
    .line 1439
    .line 1440
    move-result-object v0

    .line 1441
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1442
    .line 1443
    .line 1444
    move-result-object v0

    .line 1445
    return-object v0
.end method
