.class public final synthetic Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_9ae

    .line 4
    .line 5
    .line 6
    check-cast p1, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;

    .line 7
    .line 8
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample$Builder;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;->getPower()D

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 17
    .line 18
    .line 19
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 20
    .line 21
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;

    .line 22
    .line 23
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;->-$$Nest$msetPower(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;D)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;->getEpochMillis()J

    .line 27
    .line 28
    .line 29
    move-result-wide v0

    .line 30
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 31
    .line 32
    .line 33
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 34
    .line 35
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;

    .line 36
    .line 37
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;->-$$Nest$msetEpochMillis(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;J)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;

    .line 45
    .line 46
    return-object p0

    .line 47
    :pswitch_2e
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;

    .line 48
    .line 49
    new-instance p0, Landroid/health/connect/internal/datatypes/SpeedRecordInternal$SpeedRecordSample;

    .line 50
    .line 51
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;->getSpeed()D

    .line 52
    .line 53
    .line 54
    move-result-wide v0

    .line 55
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;->getEpochMillis()J

    .line 56
    .line 57
    .line 58
    move-result-wide v2

    .line 59
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/health/connect/internal/datatypes/SpeedRecordInternal$SpeedRecordSample;-><init>(DJ)V

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_3e
    check-cast p1, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;

    .line 64
    .line 65
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample$Builder;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;->getRevolutionsPerMinute()D

    .line 70
    .line 71
    .line 72
    move-result-wide v0

    .line 73
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 74
    .line 75
    .line 76
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 77
    .line 78
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;

    .line 79
    .line 80
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;->-$$Nest$msetRevolutionsPerMinute(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;D)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;->getEpochMillis()J

    .line 84
    .line 85
    .line 86
    move-result-wide v0

    .line 87
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 88
    .line 89
    .line 90
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;

    .line 93
    .line 94
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;->-$$Nest$msetEpochMillis(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;J)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;

    .line 102
    .line 103
    return-object p0

    .line 104
    :pswitch_67
    check-cast p1, Landroid/health/connect/internal/datatypes/SpeedRecordInternal$SpeedRecordSample;

    .line 105
    .line 106
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample$Builder;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SpeedRecordInternal$SpeedRecordSample;->getSpeed()D

    .line 111
    .line 112
    .line 113
    move-result-wide v0

    .line 114
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 115
    .line 116
    .line 117
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 118
    .line 119
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;

    .line 120
    .line 121
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;->-$$Nest$msetSpeed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;D)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SpeedRecordInternal$SpeedRecordSample;->getEpochMillis()J

    .line 125
    .line 126
    .line 127
    move-result-wide v0

    .line 128
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 129
    .line 130
    .line 131
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 132
    .line 133
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;

    .line 134
    .line 135
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;->-$$Nest$msetEpochMillis(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;J)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$SpeedSample;

    .line 143
    .line 144
    return-object p0

    .line 145
    :pswitch_90
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;

    .line 146
    .line 147
    new-instance p0, Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 148
    .line 149
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/SleepStageInternal;-><init>()V

    .line 150
    .line 151
    .line 152
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;->getStartTime()J

    .line 153
    .line 154
    .line 155
    move-result-wide v0

    .line 156
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;->getEndTime()J

    .line 161
    .line 162
    .line 163
    move-result-wide v0

    .line 164
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 165
    .line 166
    .line 167
    move-result-object p0

    .line 168
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;->getStageType()I

    .line 169
    .line 170
    .line 171
    move-result p1

    .line 172
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->setStageType(I)Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 173
    .line 174
    .line 175
    move-result-object p0

    .line 176
    return-object p0

    .line 177
    :pswitch_b0
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 178
    .line 179
    new-instance p0, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 180
    .line 181
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;-><init>()V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->getStartTime()J

    .line 185
    .line 186
    .line 187
    move-result-wide v0

    .line 188
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->getEndTime()J

    .line 193
    .line 194
    .line 195
    move-result-wide v1

    .line 196
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 197
    .line 198
    .line 199
    move-result-object v0

    .line 200
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->getSegmentType()I

    .line 201
    .line 202
    .line 203
    move-result v1

    .line 204
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSegmentType(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->getRepetitionsCount()I

    .line 209
    .line 210
    .line 211
    move-result v1

    .line 212
    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRepetitionsCount(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 213
    .line 214
    .line 215
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    .line 216
    .line 217
    .line 218
    move-result v0

    .line 219
    if-eqz v0, :cond_103

    .line 220
    .line 221
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->hasWeight()Z

    .line 222
    .line 223
    .line 224
    move-result v0

    .line 225
    if-eqz v0, :cond_e9

    .line 226
    .line 227
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->getWeight()D

    .line 228
    .line 229
    .line 230
    move-result-wide v0

    .line 231
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setWeightGrams(D)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 232
    .line 233
    .line 234
    :cond_e9
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->hasSetIndex()Z

    .line 235
    .line 236
    .line 237
    move-result v0

    .line 238
    if-eqz v0, :cond_f6

    .line 239
    .line 240
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->getSetIndex()I

    .line 241
    .line 242
    .line 243
    move-result v0

    .line 244
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSetIndex(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 245
    .line 246
    .line 247
    :cond_f6
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->hasRateOfPerceivedExertion()Z

    .line 248
    .line 249
    .line 250
    move-result v0

    .line 251
    if-eqz v0, :cond_103

    .line 252
    .line 253
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->getRateOfPerceivedExertion()F

    .line 254
    .line 255
    .line 256
    move-result p1

    .line 257
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 258
    .line 259
    .line 260
    :cond_103
    return-object p0

    .line 261
    :pswitch_104
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;

    .line 262
    .line 263
    new-instance p0, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 264
    .line 265
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;-><init>()V

    .line 266
    .line 267
    .line 268
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;->getStartTime()J

    .line 269
    .line 270
    .line 271
    move-result-wide v0

    .line 272
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 273
    .line 274
    .line 275
    move-result-object p0

    .line 276
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;->getEndTime()J

    .line 277
    .line 278
    .line 279
    move-result-wide v0

    .line 280
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 281
    .line 282
    .line 283
    move-result-object p0

    .line 284
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;->getLength()D

    .line 285
    .line 286
    .line 287
    move-result-wide v0

    .line 288
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->setLength(D)Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 289
    .line 290
    .line 291
    move-result-object p0

    .line 292
    return-object p0

    .line 293
    :pswitch_124
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 294
    .line 295
    new-instance p0, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 296
    .line 297
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;-><init>()V

    .line 298
    .line 299
    .line 300
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->getTime()J

    .line 301
    .line 302
    .line 303
    move-result-wide v0

    .line 304
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setTime(J)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 305
    .line 306
    .line 307
    move-result-object p0

    .line 308
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->getLatitude()D

    .line 309
    .line 310
    .line 311
    move-result-wide v0

    .line 312
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setLatitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 313
    .line 314
    .line 315
    move-result-object p0

    .line 316
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->getLongitude()D

    .line 317
    .line 318
    .line 319
    move-result-wide v0

    .line 320
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setLongitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 321
    .line 322
    .line 323
    move-result-object p0

    .line 324
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->getHorizontalAccuracy()D

    .line 325
    .line 326
    .line 327
    move-result-wide v0

    .line 328
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setHorizontalAccuracy(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 329
    .line 330
    .line 331
    move-result-object p0

    .line 332
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->getVerticalAccuracy()D

    .line 333
    .line 334
    .line 335
    move-result-wide v0

    .line 336
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setVerticalAccuracy(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 337
    .line 338
    .line 339
    move-result-object p0

    .line 340
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->getAltitude()D

    .line 341
    .line 342
    .line 343
    move-result-wide v0

    .line 344
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setAltitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 345
    .line 346
    .line 347
    move-result-object p0

    .line 348
    return-object p0

    .line 349
    :pswitch_15c
    check-cast p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal;

    .line 350
    .line 351
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;

    .line 352
    .line 353
    if-eqz p0, :cond_1a8

    .line 354
    .line 355
    check-cast p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;

    .line 356
    .line 357
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 358
    .line 359
    .line 360
    move-result-object p0

    .line 361
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal$Builder;

    .line 362
    .line 363
    .line 364
    move-result-object v0

    .line 365
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;->getMinPower()Landroid/health/connect/datatypes/units/Power;

    .line 366
    .line 367
    .line 368
    move-result-object v1

    .line 369
    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Power;->getInWatts()D

    .line 370
    .line 371
    .line 372
    move-result-wide v1

    .line 373
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 374
    .line 375
    .line 376
    iget-object v3, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 377
    .line 378
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;

    .line 379
    .line 380
    invoke-static {v3, v1, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;->-$$Nest$msetMinPower(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;D)V

    .line 381
    .line 382
    .line 383
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;->getMaxPower()Landroid/health/connect/datatypes/units/Power;

    .line 384
    .line 385
    .line 386
    move-result-object p1

    .line 387
    invoke-virtual {p1}, Landroid/health/connect/datatypes/units/Power;->getInWatts()D

    .line 388
    .line 389
    .line 390
    move-result-wide v1

    .line 391
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 392
    .line 393
    .line 394
    iget-object p1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 395
    .line 396
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;

    .line 397
    .line 398
    invoke-static {p1, v1, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;->-$$Nest$msetMaxPower(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;D)V

    .line 399
    .line 400
    .line 401
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 402
    .line 403
    .line 404
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 405
    .line 406
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 407
    .line 408
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;

    .line 413
    .line 414
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetPowerGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;)V

    .line 415
    .line 416
    .line 417
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 418
    .line 419
    .line 420
    move-result-object p0

    .line 421
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 422
    .line 423
    goto/16 :goto_32d

    .line 424
    .line 425
    :cond_1a8
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;

    .line 426
    .line 427
    if-eqz p0, :cond_1f2

    .line 428
    .line 429
    check-cast p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;

    .line 430
    .line 431
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 432
    .line 433
    .line 434
    move-result-object p0

    .line 435
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal$Builder;

    .line 436
    .line 437
    .line 438
    move-result-object v0

    .line 439
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;->getMinSpeed()Landroid/health/connect/datatypes/units/Velocity;

    .line 440
    .line 441
    .line 442
    move-result-object v1

    .line 443
    invoke-virtual {v1}, Landroid/health/connect/datatypes/units/Velocity;->getInMetersPerSecond()D

    .line 444
    .line 445
    .line 446
    move-result-wide v1

    .line 447
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 448
    .line 449
    .line 450
    iget-object v3, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 451
    .line 452
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;

    .line 453
    .line 454
    invoke-static {v3, v1, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;->-$$Nest$msetMinSpeed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;D)V

    .line 455
    .line 456
    .line 457
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;->getMaxSpeed()Landroid/health/connect/datatypes/units/Velocity;

    .line 458
    .line 459
    .line 460
    move-result-object p1

    .line 461
    invoke-virtual {p1}, Landroid/health/connect/datatypes/units/Velocity;->getInMetersPerSecond()D

    .line 462
    .line 463
    .line 464
    move-result-wide v1

    .line 465
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 466
    .line 467
    .line 468
    iget-object p1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 469
    .line 470
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;

    .line 471
    .line 472
    invoke-static {p1, v1, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;->-$$Nest$msetMaxSpeed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;D)V

    .line 473
    .line 474
    .line 475
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 476
    .line 477
    .line 478
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 479
    .line 480
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 481
    .line 482
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 483
    .line 484
    .line 485
    move-result-object v0

    .line 486
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;

    .line 487
    .line 488
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetSpeedGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;)V

    .line 489
    .line 490
    .line 491
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 492
    .line 493
    .line 494
    move-result-object p0

    .line 495
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 496
    .line 497
    goto/16 :goto_32d

    .line 498
    .line 499
    :cond_1f2
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;

    .line 500
    .line 501
    if-eqz p0, :cond_234

    .line 502
    .line 503
    check-cast p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;

    .line 504
    .line 505
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 506
    .line 507
    .line 508
    move-result-object p0

    .line 509
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal$Builder;

    .line 510
    .line 511
    .line 512
    move-result-object v0

    .line 513
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;->getMinRpm()D

    .line 514
    .line 515
    .line 516
    move-result-wide v1

    .line 517
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 518
    .line 519
    .line 520
    iget-object v3, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 521
    .line 522
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;

    .line 523
    .line 524
    invoke-static {v3, v1, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;->-$$Nest$msetMinRpm(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;D)V

    .line 525
    .line 526
    .line 527
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;->getMaxRpm()D

    .line 528
    .line 529
    .line 530
    move-result-wide v1

    .line 531
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 532
    .line 533
    .line 534
    iget-object p1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 535
    .line 536
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;

    .line 537
    .line 538
    invoke-static {p1, v1, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;->-$$Nest$msetMaxRpm(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;D)V

    .line 539
    .line 540
    .line 541
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 542
    .line 543
    .line 544
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 545
    .line 546
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 547
    .line 548
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 549
    .line 550
    .line 551
    move-result-object v0

    .line 552
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;

    .line 553
    .line 554
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetCadenceGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;)V

    .line 555
    .line 556
    .line 557
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 558
    .line 559
    .line 560
    move-result-object p0

    .line 561
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 562
    .line 563
    goto/16 :goto_32d

    .line 564
    .line 565
    :cond_234
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;

    .line 566
    .line 567
    if-eqz p0, :cond_276

    .line 568
    .line 569
    check-cast p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;

    .line 570
    .line 571
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 572
    .line 573
    .line 574
    move-result-object p0

    .line 575
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal$Builder;

    .line 576
    .line 577
    .line 578
    move-result-object v0

    .line 579
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;->getMinBpm()I

    .line 580
    .line 581
    .line 582
    move-result v1

    .line 583
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 584
    .line 585
    .line 586
    iget-object v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 587
    .line 588
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;

    .line 589
    .line 590
    invoke-static {v2, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;->-$$Nest$msetMinBpm(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;I)V

    .line 591
    .line 592
    .line 593
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;->getMaxBpm()I

    .line 594
    .line 595
    .line 596
    move-result p1

    .line 597
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 598
    .line 599
    .line 600
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 601
    .line 602
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;

    .line 603
    .line 604
    invoke-static {v1, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;->-$$Nest$msetMaxBpm(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;I)V

    .line 605
    .line 606
    .line 607
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 608
    .line 609
    .line 610
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 611
    .line 612
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 613
    .line 614
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 615
    .line 616
    .line 617
    move-result-object v0

    .line 618
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;

    .line 619
    .line 620
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetHeartRateGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;)V

    .line 621
    .line 622
    .line 623
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 624
    .line 625
    .line 626
    move-result-object p0

    .line 627
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 628
    .line 629
    goto/16 :goto_32d

    .line 630
    .line 631
    :cond_276
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;

    .line 632
    .line 633
    if-eqz p0, :cond_2ae

    .line 634
    .line 635
    check-cast p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;

    .line 636
    .line 637
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 638
    .line 639
    .line 640
    move-result-object p0

    .line 641
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal$Builder;

    .line 642
    .line 643
    .line 644
    move-result-object v0

    .line 645
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;->getMass()Landroid/health/connect/datatypes/units/Mass;

    .line 646
    .line 647
    .line 648
    move-result-object p1

    .line 649
    invoke-virtual {p1}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    .line 650
    .line 651
    .line 652
    move-result-wide v1

    .line 653
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 654
    .line 655
    .line 656
    iget-object p1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 657
    .line 658
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;

    .line 659
    .line 660
    invoke-static {p1, v1, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;->-$$Nest$msetMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;D)V

    .line 661
    .line 662
    .line 663
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 664
    .line 665
    .line 666
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 667
    .line 668
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 669
    .line 670
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 671
    .line 672
    .line 673
    move-result-object v0

    .line 674
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;

    .line 675
    .line 676
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetWeightGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;)V

    .line 677
    .line 678
    .line 679
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 680
    .line 681
    .line 682
    move-result-object p0

    .line 683
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 684
    .line 685
    goto/16 :goto_32d

    .line 686
    .line 687
    :cond_2ae
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;

    .line 688
    .line 689
    if-eqz p0, :cond_2e1

    .line 690
    .line 691
    check-cast p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;

    .line 692
    .line 693
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 694
    .line 695
    .line 696
    move-result-object p0

    .line 697
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal$Builder;

    .line 698
    .line 699
    .line 700
    move-result-object v0

    .line 701
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;->getRpe()I

    .line 702
    .line 703
    .line 704
    move-result p1

    .line 705
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 706
    .line 707
    .line 708
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 709
    .line 710
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;

    .line 711
    .line 712
    invoke-static {v1, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;->-$$Nest$msetRpe(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;I)V

    .line 713
    .line 714
    .line 715
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 716
    .line 717
    .line 718
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 719
    .line 720
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 721
    .line 722
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 723
    .line 724
    .line 725
    move-result-object v0

    .line 726
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;

    .line 727
    .line 728
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetRateOfPerceivedExertionGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;)V

    .line 729
    .line 730
    .line 731
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 732
    .line 733
    .line 734
    move-result-object p0

    .line 735
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 736
    .line 737
    goto :goto_32d

    .line 738
    :cond_2e1
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$AmrapGoalInternal;

    .line 739
    .line 740
    if-eqz p0, :cond_2fe

    .line 741
    .line 742
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 743
    .line 744
    .line 745
    move-result-object p0

    .line 746
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$AmrapGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$AmrapGoal;

    .line 747
    .line 748
    .line 749
    move-result-object p1

    .line 750
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 751
    .line 752
    .line 753
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 754
    .line 755
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 756
    .line 757
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetAmrapGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$AmrapGoal;)V

    .line 758
    .line 759
    .line 760
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 761
    .line 762
    .line 763
    move-result-object p0

    .line 764
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 765
    .line 766
    goto :goto_32d

    .line 767
    :cond_2fe
    instance-of p0, p1, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$UnknownGoalInternal;

    .line 768
    .line 769
    if-eqz p0, :cond_31b

    .line 770
    .line 771
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$Builder;

    .line 772
    .line 773
    .line 774
    move-result-object p0

    .line 775
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$UnknownGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$UnknownGoal;

    .line 776
    .line 777
    .line 778
    move-result-object p1

    .line 779
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 780
    .line 781
    .line 782
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 783
    .line 784
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 785
    .line 786
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->-$$Nest$msetUnknownGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$UnknownGoal;)V

    .line 787
    .line 788
    .line 789
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 790
    .line 791
    .line 792
    move-result-object p0

    .line 793
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 794
    .line 795
    goto :goto_32d

    .line 796
    :cond_31b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 797
    .line 798
    .line 799
    move-result-object p0

    .line 800
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 801
    .line 802
    .line 803
    move-result-object p0

    .line 804
    const-string p1, "Unknown performance goal type "

    .line 805
    .line 806
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 807
    .line 808
    .line 809
    move-result-object p0

    .line 810
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 811
    .line 812
    .line 813
    const/4 p0, 0x0

    .line 814
    :goto_32d
    return-object p0

    .line 815
    :pswitch_32e
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;

    .line 816
    .line 817
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getGoalCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$GoalCase;

    .line 818
    .line 819
    .line 820
    move-result-object p0

    .line 821
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 822
    .line 823
    .line 824
    move-result p0

    .line 825
    packed-switch p0, :pswitch_data_9e4

    .line 826
    .line 827
    .line 828
    new-instance p0, Ljava/lang/RuntimeException;

    .line 829
    .line 830
    const/4 p1, 0x0

    .line 831
    invoke-direct {p0, p1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 832
    .line 833
    .line 834
    throw p0

    .line 835
    :pswitch_342
    sget-object p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$UnknownGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$UnknownGoalInternal;

    .line 836
    .line 837
    goto/16 :goto_3d2

    .line 838
    .line 839
    :pswitch_346
    sget-object p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$AmrapGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$AmrapGoalInternal;

    .line 840
    .line 841
    goto/16 :goto_3d2

    .line 842
    .line 843
    :pswitch_34a
    new-instance p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;

    .line 844
    .line 845
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getRateOfPerceivedExertionGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;

    .line 846
    .line 847
    .line 848
    move-result-object p1

    .line 849
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$RateOfPerceivedExertionGoal;->getRpe()I

    .line 850
    .line 851
    .line 852
    move-result p1

    .line 853
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;-><init>(I)V

    .line 854
    .line 855
    .line 856
    goto/16 :goto_3d2

    .line 857
    .line 858
    :pswitch_359
    new-instance p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;

    .line 859
    .line 860
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getWeightGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;

    .line 861
    .line 862
    .line 863
    move-result-object p1

    .line 864
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$WeightGoal;->getMass()D

    .line 865
    .line 866
    .line 867
    move-result-wide v0

    .line 868
    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    .line 869
    .line 870
    .line 871
    move-result-object p1

    .line 872
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Mass;)V

    .line 873
    .line 874
    .line 875
    goto :goto_3d2

    .line 876
    :pswitch_36b
    new-instance p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;

    .line 877
    .line 878
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getHeartRateGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;

    .line 879
    .line 880
    .line 881
    move-result-object v0

    .line 882
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;->getMinBpm()I

    .line 883
    .line 884
    .line 885
    move-result v0

    .line 886
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getHeartRateGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;

    .line 887
    .line 888
    .line 889
    move-result-object p1

    .line 890
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$HeartRateGoal;->getMaxBpm()I

    .line 891
    .line 892
    .line 893
    move-result p1

    .line 894
    invoke-direct {p0, v0, p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;-><init>(II)V

    .line 895
    .line 896
    .line 897
    goto :goto_3d2

    .line 898
    :pswitch_381
    new-instance p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;

    .line 899
    .line 900
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getCadenceGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;

    .line 901
    .line 902
    .line 903
    move-result-object v0

    .line 904
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;->getMinRpm()D

    .line 905
    .line 906
    .line 907
    move-result-wide v0

    .line 908
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getCadenceGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;

    .line 909
    .line 910
    .line 911
    move-result-object p1

    .line 912
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$CadenceGoal;->getMaxRpm()D

    .line 913
    .line 914
    .line 915
    move-result-wide v2

    .line 916
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;-><init>(DD)V

    .line 917
    .line 918
    .line 919
    goto :goto_3d2

    .line 920
    :pswitch_397
    new-instance p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;

    .line 921
    .line 922
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getSpeedGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;

    .line 923
    .line 924
    .line 925
    move-result-object v0

    .line 926
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;->getMinSpeed()D

    .line 927
    .line 928
    .line 929
    move-result-wide v0

    .line 930
    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Velocity;->fromMetersPerSecond(D)Landroid/health/connect/datatypes/units/Velocity;

    .line 931
    .line 932
    .line 933
    move-result-object v0

    .line 934
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getSpeedGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;

    .line 935
    .line 936
    .line 937
    move-result-object p1

    .line 938
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$SpeedGoal;->getMaxSpeed()D

    .line 939
    .line 940
    .line 941
    move-result-wide v1

    .line 942
    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Velocity;->fromMetersPerSecond(D)Landroid/health/connect/datatypes/units/Velocity;

    .line 943
    .line 944
    .line 945
    move-result-object p1

    .line 946
    invoke-direct {p0, v0, p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Velocity;Landroid/health/connect/datatypes/units/Velocity;)V

    .line 947
    .line 948
    .line 949
    goto :goto_3d2

    .line 950
    :pswitch_3b5
    new-instance p0, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;

    .line 951
    .line 952
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getPowerGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;

    .line 953
    .line 954
    .line 955
    move-result-object v0

    .line 956
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;->getMinPower()D

    .line 957
    .line 958
    .line 959
    move-result-wide v0

    .line 960
    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Power;->fromWatts(D)Landroid/health/connect/datatypes/units/Power;

    .line 961
    .line 962
    .line 963
    move-result-object v0

    .line 964
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal;->getPowerGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;

    .line 965
    .line 966
    .line 967
    move-result-object p1

    .line 968
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExercisePerformanceGoal$PowerGoal;->getMaxPower()D

    .line 969
    .line 970
    .line 971
    move-result-wide v1

    .line 972
    invoke-static {v1, v2}, Landroid/health/connect/datatypes/units/Power;->fromWatts(D)Landroid/health/connect/datatypes/units/Power;

    .line 973
    .line 974
    .line 975
    move-result-object p1

    .line 976
    invoke-direct {p0, v0, p1}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Power;Landroid/health/connect/datatypes/units/Power;)V

    .line 977
    .line 978
    .line 979
    :goto_3d2
    return-object p0

    .line 980
    :pswitch_3d3
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;

    .line 981
    .line 982
    new-instance p0, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;

    .line 983
    .line 984
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->getExerciseType()I

    .line 985
    .line 986
    .line 987
    move-result v0

    .line 988
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->getExerciseCategory()I

    .line 989
    .line 990
    .line 991
    move-result v1

    .line 992
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->getCompletionGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 993
    .line 994
    .line 995
    move-result-object v2

    .line 996
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getGoalCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$GoalCase;

    .line 997
    .line 998
    .line 999
    move-result-object v3

    .line 1000
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    .line 1001
    .line 1002
    .line 1003
    move-result v3

    .line 1004
    packed-switch v3, :pswitch_data_9fa

    .line 1005
    .line 1006
    .line 1007
    new-instance p0, Ljava/lang/RuntimeException;

    .line 1008
    .line 1009
    const/4 p1, 0x0

    .line 1010
    invoke-direct {p0, p1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1011
    .line 1012
    .line 1013
    throw p0

    .line 1014
    :pswitch_3f5
    sget-object v2, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnknownGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnknownGoalInternal;

    .line 1015
    .line 1016
    goto/16 :goto_480

    .line 1017
    .line 1018
    :pswitch_3f9
    sget-object v2, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnspecifiedGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnspecifiedGoalInternal;

    .line 1019
    .line 1020
    goto/16 :goto_480

    .line 1021
    .line 1022
    :pswitch_3fd
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;

    .line 1023
    .line 1024
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getDistanceWithVariableRestGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v4

    .line 1028
    invoke-virtual {v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->getDistance()D

    .line 1029
    .line 1030
    .line 1031
    move-result-wide v4

    .line 1032
    invoke-static {v4, v5}, Landroid/health/connect/datatypes/units/Length;->fromMeters(D)Landroid/health/connect/datatypes/units/Length;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v4

    .line 1036
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getDistanceWithVariableRestGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 1037
    .line 1038
    .line 1039
    move-result-object v2

    .line 1040
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->getDuration()J

    .line 1041
    .line 1042
    .line 1043
    move-result-wide v5

    .line 1044
    invoke-static {v5, v6}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    .line 1045
    .line 1046
    .line 1047
    move-result-object v2

    .line 1048
    invoke-direct {v3, v4, v2}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Length;Ljava/time/Duration;)V

    .line 1049
    .line 1050
    .line 1051
    :goto_41a
    move-object v2, v3

    .line 1052
    goto :goto_480

    .line 1053
    :pswitch_41c
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;

    .line 1054
    .line 1055
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getActiveCaloriesBurnedGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;

    .line 1056
    .line 1057
    .line 1058
    move-result-object v2

    .line 1059
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;->getActiveCalories()D

    .line 1060
    .line 1061
    .line 1062
    move-result-wide v4

    .line 1063
    invoke-static {v4, v5}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    .line 1064
    .line 1065
    .line 1066
    move-result-object v2

    .line 1067
    invoke-direct {v3, v2}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Energy;)V

    .line 1068
    .line 1069
    .line 1070
    goto :goto_41a

    .line 1071
    :pswitch_42e
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;

    .line 1072
    .line 1073
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getTotalCaloriesBurnedGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;

    .line 1074
    .line 1075
    .line 1076
    move-result-object v2

    .line 1077
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;->getTotalCalories()D

    .line 1078
    .line 1079
    .line 1080
    move-result-wide v4

    .line 1081
    invoke-static {v4, v5}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    .line 1082
    .line 1083
    .line 1084
    move-result-object v2

    .line 1085
    invoke-direct {v3, v2}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Energy;)V

    .line 1086
    .line 1087
    .line 1088
    goto :goto_41a

    .line 1089
    :pswitch_440
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;

    .line 1090
    .line 1091
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getRepetitionsGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;

    .line 1092
    .line 1093
    .line 1094
    move-result-object v2

    .line 1095
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;->getRepetitions()I

    .line 1096
    .line 1097
    .line 1098
    move-result v2

    .line 1099
    invoke-direct {v3, v2}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;-><init>(I)V

    .line 1100
    .line 1101
    .line 1102
    goto :goto_41a

    .line 1103
    :pswitch_44e
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;

    .line 1104
    .line 1105
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getDurationGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;

    .line 1106
    .line 1107
    .line 1108
    move-result-object v2

    .line 1109
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;->getDuration()J

    .line 1110
    .line 1111
    .line 1112
    move-result-wide v4

    .line 1113
    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    .line 1114
    .line 1115
    .line 1116
    move-result-object v2

    .line 1117
    invoke-direct {v3, v2}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;-><init>(Ljava/time/Duration;)V

    .line 1118
    .line 1119
    .line 1120
    goto :goto_41a

    .line 1121
    :pswitch_460
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;

    .line 1122
    .line 1123
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getStepsGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;

    .line 1124
    .line 1125
    .line 1126
    move-result-object v2

    .line 1127
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;->getSteps()I

    .line 1128
    .line 1129
    .line 1130
    move-result v2

    .line 1131
    invoke-direct {v3, v2}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;-><init>(I)V

    .line 1132
    .line 1133
    .line 1134
    goto :goto_41a

    .line 1135
    :pswitch_46e
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;

    .line 1136
    .line 1137
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->getDistanceGoal()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;

    .line 1138
    .line 1139
    .line 1140
    move-result-object v2

    .line 1141
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;->getDistance()D

    .line 1142
    .line 1143
    .line 1144
    move-result-wide v4

    .line 1145
    invoke-static {v4, v5}, Landroid/health/connect/datatypes/units/Length;->fromMeters(D)Landroid/health/connect/datatypes/units/Length;

    .line 1146
    .line 1147
    .line 1148
    move-result-object v2

    .line 1149
    invoke-direct {v3, v2}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Length;)V

    .line 1150
    .line 1151
    .line 1152
    goto :goto_41a

    .line 1153
    :goto_480
    invoke-direct {p0, v0, v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;-><init>(IILandroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal;)V

    .line 1154
    .line 1155
    .line 1156
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->hasDescription()Z

    .line 1157
    .line 1158
    .line 1159
    move-result v0

    .line 1160
    if-eqz v0, :cond_490

    .line 1161
    .line 1162
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->getDescription()Ljava/lang/String;

    .line 1163
    .line 1164
    .line 1165
    move-result-object v0

    .line 1166
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->setDescription(Ljava/lang/String;)V

    .line 1167
    .line 1168
    .line 1169
    :cond_490
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->getPerformanceGoalList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 1170
    .line 1171
    .line 1172
    move-result-object p1

    .line 1173
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1174
    .line 1175
    .line 1176
    move-result-object p1

    .line 1177
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1178
    .line 1179
    const/16 v1, 0x10

    .line 1180
    .line 1181
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1182
    .line 1183
    .line 1184
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1185
    .line 1186
    .line 1187
    move-result-object p1

    .line 1188
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1189
    .line 1190
    .line 1191
    move-result-object p1

    .line 1192
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->setPerformanceGoals(Ljava/util/List;)V

    .line 1193
    .line 1194
    .line 1195
    return-object p0

    .line 1196
    :pswitch_4ab
    check-cast p1, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;

    .line 1197
    .line 1198
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$Builder;

    .line 1199
    .line 1200
    .line 1201
    move-result-object p0

    .line 1202
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getExerciseType()I

    .line 1203
    .line 1204
    .line 1205
    move-result v0

    .line 1206
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1207
    .line 1208
    .line 1209
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1210
    .line 1211
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;

    .line 1212
    .line 1213
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->-$$Nest$msetExerciseType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;I)V

    .line 1214
    .line 1215
    .line 1216
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getExerciseCategory()I

    .line 1217
    .line 1218
    .line 1219
    move-result v0

    .line 1220
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1221
    .line 1222
    .line 1223
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1224
    .line 1225
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;

    .line 1226
    .line 1227
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->-$$Nest$msetExerciseCategory(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;I)V

    .line 1228
    .line 1229
    .line 1230
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getDescription()Ljava/lang/String;

    .line 1231
    .line 1232
    .line 1233
    move-result-object v0

    .line 1234
    if-eqz v0, :cond_4e1

    .line 1235
    .line 1236
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getDescription()Ljava/lang/String;

    .line 1237
    .line 1238
    .line 1239
    move-result-object v0

    .line 1240
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1241
    .line 1242
    .line 1243
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1244
    .line 1245
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;

    .line 1246
    .line 1247
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->-$$Nest$msetDescription(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;Ljava/lang/String;)V

    .line 1248
    .line 1249
    .line 1250
    :cond_4e1
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getCompletionGoal()Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal;

    .line 1251
    .line 1252
    .line 1253
    move-result-object v0

    .line 1254
    if-eqz v0, :cond_6d3

    .line 1255
    .line 1256
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getCompletionGoal()Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v0

    .line 1260
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;

    .line 1261
    .line 1262
    if-eqz v1, :cond_523

    .line 1263
    .line 1264
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;

    .line 1265
    .line 1266
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1267
    .line 1268
    .line 1269
    move-result-object v1

    .line 1270
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal$Builder;

    .line 1271
    .line 1272
    .line 1273
    move-result-object v2

    .line 1274
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;->getDistance()Landroid/health/connect/datatypes/units/Length;

    .line 1275
    .line 1276
    .line 1277
    move-result-object v0

    .line 1278
    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    .line 1279
    .line 1280
    .line 1281
    move-result-wide v3

    .line 1282
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1283
    .line 1284
    .line 1285
    iget-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1286
    .line 1287
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;

    .line 1288
    .line 1289
    invoke-static {v0, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;->-$$Nest$msetDistance(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;D)V

    .line 1290
    .line 1291
    .line 1292
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1293
    .line 1294
    .line 1295
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1296
    .line 1297
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1298
    .line 1299
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1300
    .line 1301
    .line 1302
    move-result-object v2

    .line 1303
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;

    .line 1304
    .line 1305
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetDistanceGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceGoal;)V

    .line 1306
    .line 1307
    .line 1308
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1309
    .line 1310
    .line 1311
    move-result-object v0

    .line 1312
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1313
    .line 1314
    goto/16 :goto_6b5

    .line 1315
    .line 1316
    :cond_523
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;

    .line 1317
    .line 1318
    if-eqz v1, :cond_557

    .line 1319
    .line 1320
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;

    .line 1321
    .line 1322
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1323
    .line 1324
    .line 1325
    move-result-object v1

    .line 1326
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal$Builder;

    .line 1327
    .line 1328
    .line 1329
    move-result-object v2

    .line 1330
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;->getSteps()I

    .line 1331
    .line 1332
    .line 1333
    move-result v0

    .line 1334
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1335
    .line 1336
    .line 1337
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1338
    .line 1339
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;

    .line 1340
    .line 1341
    invoke-static {v3, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;->-$$Nest$msetSteps(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;I)V

    .line 1342
    .line 1343
    .line 1344
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1345
    .line 1346
    .line 1347
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1348
    .line 1349
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1350
    .line 1351
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1352
    .line 1353
    .line 1354
    move-result-object v2

    .line 1355
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;

    .line 1356
    .line 1357
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetStepsGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$StepsGoal;)V

    .line 1358
    .line 1359
    .line 1360
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1361
    .line 1362
    .line 1363
    move-result-object v0

    .line 1364
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1365
    .line 1366
    goto/16 :goto_6b5

    .line 1367
    .line 1368
    :cond_557
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;

    .line 1369
    .line 1370
    if-eqz v1, :cond_58f

    .line 1371
    .line 1372
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;

    .line 1373
    .line 1374
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1375
    .line 1376
    .line 1377
    move-result-object v1

    .line 1378
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal$Builder;

    .line 1379
    .line 1380
    .line 1381
    move-result-object v2

    .line 1382
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;->getDuration()Ljava/time/Duration;

    .line 1383
    .line 1384
    .line 1385
    move-result-object v0

    .line 1386
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 1387
    .line 1388
    .line 1389
    move-result-wide v3

    .line 1390
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1391
    .line 1392
    .line 1393
    iget-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1394
    .line 1395
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;

    .line 1396
    .line 1397
    invoke-static {v0, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;->-$$Nest$msetDuration(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;J)V

    .line 1398
    .line 1399
    .line 1400
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1401
    .line 1402
    .line 1403
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1404
    .line 1405
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1406
    .line 1407
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1408
    .line 1409
    .line 1410
    move-result-object v2

    .line 1411
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;

    .line 1412
    .line 1413
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetDurationGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DurationGoal;)V

    .line 1414
    .line 1415
    .line 1416
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1417
    .line 1418
    .line 1419
    move-result-object v0

    .line 1420
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1421
    .line 1422
    goto/16 :goto_6b5

    .line 1423
    .line 1424
    :cond_58f
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;

    .line 1425
    .line 1426
    if-eqz v1, :cond_5c3

    .line 1427
    .line 1428
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;

    .line 1429
    .line 1430
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1431
    .line 1432
    .line 1433
    move-result-object v1

    .line 1434
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal$Builder;

    .line 1435
    .line 1436
    .line 1437
    move-result-object v2

    .line 1438
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;->getReps()I

    .line 1439
    .line 1440
    .line 1441
    move-result v0

    .line 1442
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1443
    .line 1444
    .line 1445
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1446
    .line 1447
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;

    .line 1448
    .line 1449
    invoke-static {v3, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;->-$$Nest$msetRepetitions(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;I)V

    .line 1450
    .line 1451
    .line 1452
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1453
    .line 1454
    .line 1455
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1456
    .line 1457
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1458
    .line 1459
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1460
    .line 1461
    .line 1462
    move-result-object v2

    .line 1463
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;

    .line 1464
    .line 1465
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetRepetitionsGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$RepetitionsGoal;)V

    .line 1466
    .line 1467
    .line 1468
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1469
    .line 1470
    .line 1471
    move-result-object v0

    .line 1472
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1473
    .line 1474
    goto/16 :goto_6b5

    .line 1475
    .line 1476
    :cond_5c3
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;

    .line 1477
    .line 1478
    if-eqz v1, :cond_5fb

    .line 1479
    .line 1480
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;

    .line 1481
    .line 1482
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1483
    .line 1484
    .line 1485
    move-result-object v1

    .line 1486
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal$Builder;

    .line 1487
    .line 1488
    .line 1489
    move-result-object v2

    .line 1490
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;->getTotalCalories()Landroid/health/connect/datatypes/units/Energy;

    .line 1491
    .line 1492
    .line 1493
    move-result-object v0

    .line 1494
    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Energy;->getInCalories()D

    .line 1495
    .line 1496
    .line 1497
    move-result-wide v3

    .line 1498
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1499
    .line 1500
    .line 1501
    iget-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1502
    .line 1503
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;

    .line 1504
    .line 1505
    invoke-static {v0, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;->-$$Nest$msetTotalCalories(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;D)V

    .line 1506
    .line 1507
    .line 1508
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1509
    .line 1510
    .line 1511
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1512
    .line 1513
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1514
    .line 1515
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1516
    .line 1517
    .line 1518
    move-result-object v2

    .line 1519
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;

    .line 1520
    .line 1521
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetTotalCaloriesBurnedGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$TotalCaloriesBurnedGoal;)V

    .line 1522
    .line 1523
    .line 1524
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1525
    .line 1526
    .line 1527
    move-result-object v0

    .line 1528
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1529
    .line 1530
    goto/16 :goto_6b5

    .line 1531
    .line 1532
    :cond_5fb
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;

    .line 1533
    .line 1534
    if-eqz v1, :cond_633

    .line 1535
    .line 1536
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;

    .line 1537
    .line 1538
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1539
    .line 1540
    .line 1541
    move-result-object v1

    .line 1542
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal$Builder;

    .line 1543
    .line 1544
    .line 1545
    move-result-object v2

    .line 1546
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;->getActiveCalories()Landroid/health/connect/datatypes/units/Energy;

    .line 1547
    .line 1548
    .line 1549
    move-result-object v0

    .line 1550
    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Energy;->getInCalories()D

    .line 1551
    .line 1552
    .line 1553
    move-result-wide v3

    .line 1554
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1555
    .line 1556
    .line 1557
    iget-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1558
    .line 1559
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;

    .line 1560
    .line 1561
    invoke-static {v0, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;->-$$Nest$msetActiveCalories(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;D)V

    .line 1562
    .line 1563
    .line 1564
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1565
    .line 1566
    .line 1567
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1568
    .line 1569
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1570
    .line 1571
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1572
    .line 1573
    .line 1574
    move-result-object v2

    .line 1575
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;

    .line 1576
    .line 1577
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetActiveCaloriesBurnedGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$ActiveCaloriesBurnedGoal;)V

    .line 1578
    .line 1579
    .line 1580
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1581
    .line 1582
    .line 1583
    move-result-object v0

    .line 1584
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1585
    .line 1586
    goto/16 :goto_6b5

    .line 1587
    .line 1588
    :cond_633
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;

    .line 1589
    .line 1590
    if-eqz v1, :cond_67c

    .line 1591
    .line 1592
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;

    .line 1593
    .line 1594
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1595
    .line 1596
    .line 1597
    move-result-object v1

    .line 1598
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal$Builder;

    .line 1599
    .line 1600
    .line 1601
    move-result-object v2

    .line 1602
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;->getDistance()Landroid/health/connect/datatypes/units/Length;

    .line 1603
    .line 1604
    .line 1605
    move-result-object v3

    .line 1606
    invoke-virtual {v3}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    .line 1607
    .line 1608
    .line 1609
    move-result-wide v3

    .line 1610
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1611
    .line 1612
    .line 1613
    iget-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1614
    .line 1615
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 1616
    .line 1617
    invoke-static {v5, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->-$$Nest$msetDistance(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;D)V

    .line 1618
    .line 1619
    .line 1620
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;->getDuration()Ljava/time/Duration;

    .line 1621
    .line 1622
    .line 1623
    move-result-object v0

    .line 1624
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 1625
    .line 1626
    .line 1627
    move-result-wide v3

    .line 1628
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1629
    .line 1630
    .line 1631
    iget-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1632
    .line 1633
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 1634
    .line 1635
    invoke-static {v0, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;->-$$Nest$msetDuration(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;J)V

    .line 1636
    .line 1637
    .line 1638
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1639
    .line 1640
    .line 1641
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1642
    .line 1643
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1644
    .line 1645
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1646
    .line 1647
    .line 1648
    move-result-object v2

    .line 1649
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;

    .line 1650
    .line 1651
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetDistanceWithVariableRestGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$DistanceWithVariableRestGoal;)V

    .line 1652
    .line 1653
    .line 1654
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1655
    .line 1656
    .line 1657
    move-result-object v0

    .line 1658
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1659
    .line 1660
    goto :goto_6b5

    .line 1661
    :cond_67c
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnspecifiedGoalInternal;

    .line 1662
    .line 1663
    if-eqz v1, :cond_699

    .line 1664
    .line 1665
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1666
    .line 1667
    .line 1668
    move-result-object v0

    .line 1669
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnspecifiedGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnspecifiedGoal;

    .line 1670
    .line 1671
    .line 1672
    move-result-object v1

    .line 1673
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1674
    .line 1675
    .line 1676
    iget-object v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1677
    .line 1678
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1679
    .line 1680
    invoke-static {v2, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetUnspecifiedGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnspecifiedGoal;)V

    .line 1681
    .line 1682
    .line 1683
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1684
    .line 1685
    .line 1686
    move-result-object v0

    .line 1687
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1688
    .line 1689
    goto :goto_6b5

    .line 1690
    :cond_699
    instance-of v1, v0, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnknownGoalInternal;

    .line 1691
    .line 1692
    if-eqz v1, :cond_6c0

    .line 1693
    .line 1694
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$Builder;

    .line 1695
    .line 1696
    .line 1697
    move-result-object v0

    .line 1698
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnknownGoal;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnknownGoal;

    .line 1699
    .line 1700
    .line 1701
    move-result-object v1

    .line 1702
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1703
    .line 1704
    .line 1705
    iget-object v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1706
    .line 1707
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1708
    .line 1709
    invoke-static {v2, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;->-$$Nest$msetUnknownGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal$UnknownGoal;)V

    .line 1710
    .line 1711
    .line 1712
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1713
    .line 1714
    .line 1715
    move-result-object v0

    .line 1716
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;

    .line 1717
    .line 1718
    :goto_6b5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1719
    .line 1720
    .line 1721
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1722
    .line 1723
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;

    .line 1724
    .line 1725
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->-$$Nest$msetCompletionGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep$ExerciseCompletionGoal;)V

    .line 1726
    .line 1727
    .line 1728
    goto :goto_6d3

    .line 1729
    :cond_6c0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1730
    .line 1731
    .line 1732
    move-result-object p0

    .line 1733
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 1734
    .line 1735
    .line 1736
    move-result-object p0

    .line 1737
    const-string p1, "Unknown completion goal type "

    .line 1738
    .line 1739
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1740
    .line 1741
    .line 1742
    move-result-object p0

    .line 1743
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1744
    .line 1745
    .line 1746
    const/4 p0, 0x0

    .line 1747
    goto :goto_700

    .line 1748
    :cond_6d3
    :goto_6d3
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getPerformanceGoals()Ljava/util/List;

    .line 1749
    .line 1750
    .line 1751
    move-result-object v0

    .line 1752
    if-eqz v0, :cond_6fa

    .line 1753
    .line 1754
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getPerformanceGoals()Ljava/util/List;

    .line 1755
    .line 1756
    .line 1757
    move-result-object p1

    .line 1758
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1759
    .line 1760
    .line 1761
    move-result-object p1

    .line 1762
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1763
    .line 1764
    const/16 v1, 0x11

    .line 1765
    .line 1766
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1767
    .line 1768
    .line 1769
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1770
    .line 1771
    .line 1772
    move-result-object p1

    .line 1773
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1774
    .line 1775
    .line 1776
    move-result-object p1

    .line 1777
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1778
    .line 1779
    .line 1780
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1781
    .line 1782
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;

    .line 1783
    .line 1784
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;->-$$Nest$maddAllPerformanceGoal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;Ljava/lang/Iterable;)V

    .line 1785
    .line 1786
    .line 1787
    :cond_6fa
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1788
    .line 1789
    .line 1790
    move-result-object p0

    .line 1791
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$PlannedExerciseStep;

    .line 1792
    .line 1793
    :goto_700
    return-object p0

    .line 1794
    :pswitch_701
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;

    .line 1795
    .line 1796
    new-instance p0, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;

    .line 1797
    .line 1798
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;->getRate()D

    .line 1799
    .line 1800
    .line 1801
    move-result-wide v0

    .line 1802
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;->getEpochMillis()J

    .line 1803
    .line 1804
    .line 1805
    move-result-wide v2

    .line 1806
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;-><init>(DJ)V

    .line 1807
    .line 1808
    .line 1809
    return-object p0

    .line 1810
    :pswitch_711
    check-cast p1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    .line 1811
    .line 1812
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample$Builder;

    .line 1813
    .line 1814
    .line 1815
    move-result-object p0

    .line 1816
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mTemperatureDeltaInCelsius()D

    .line 1817
    .line 1818
    .line 1819
    move-result-wide v0

    .line 1820
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1821
    .line 1822
    .line 1823
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1824
    .line 1825
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;

    .line 1826
    .line 1827
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;->-$$Nest$msetTemperatureDeltaInCelsius(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;D)V

    .line 1828
    .line 1829
    .line 1830
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;->mEpochMillis()J

    .line 1831
    .line 1832
    .line 1833
    move-result-wide v0

    .line 1834
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1835
    .line 1836
    .line 1837
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1838
    .line 1839
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;

    .line 1840
    .line 1841
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;->-$$Nest$msetEpochMillis(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;J)V

    .line 1842
    .line 1843
    .line 1844
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1845
    .line 1846
    .line 1847
    move-result-object p0

    .line 1848
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;

    .line 1849
    .line 1850
    return-object p0

    .line 1851
    :pswitch_73a
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;

    .line 1852
    .line 1853
    new-instance p0, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;

    .line 1854
    .line 1855
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;->getTemperatureDeltaInCelsius()D

    .line 1856
    .line 1857
    .line 1858
    move-result-wide v0

    .line 1859
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$SkinTemperatureDeltaSample;->getEpochMillis()J

    .line 1860
    .line 1861
    .line 1862
    move-result-wide v2

    .line 1863
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal$SkinTemperatureDeltaSample;-><init>(DJ)V

    .line 1864
    .line 1865
    .line 1866
    return-object p0

    .line 1867
    :pswitch_74a
    check-cast p1, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;

    .line 1868
    .line 1869
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample$Builder;

    .line 1870
    .line 1871
    .line 1872
    move-result-object p0

    .line 1873
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->getRate()D

    .line 1874
    .line 1875
    .line 1876
    move-result-wide v0

    .line 1877
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1878
    .line 1879
    .line 1880
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1881
    .line 1882
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;

    .line 1883
    .line 1884
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;->-$$Nest$msetRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;D)V

    .line 1885
    .line 1886
    .line 1887
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal$StepsCadenceRecordSample;->getEpochMillis()J

    .line 1888
    .line 1889
    .line 1890
    move-result-wide v0

    .line 1891
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1892
    .line 1893
    .line 1894
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1895
    .line 1896
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;

    .line 1897
    .line 1898
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;->-$$Nest$msetEpochMillis(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;J)V

    .line 1899
    .line 1900
    .line 1901
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1902
    .line 1903
    .line 1904
    move-result-object p0

    .line 1905
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$StepsCadenceSample;

    .line 1906
    .line 1907
    return-object p0

    .line 1908
    :pswitch_773
    check-cast p1, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;

    .line 1909
    .line 1910
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock$Builder;

    .line 1911
    .line 1912
    .line 1913
    move-result-object p0

    .line 1914
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->getRepetitions()I

    .line 1915
    .line 1916
    .line 1917
    move-result v0

    .line 1918
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1919
    .line 1920
    .line 1921
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1922
    .line 1923
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;

    .line 1924
    .line 1925
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->-$$Nest$msetRepetitions(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;I)V

    .line 1926
    .line 1927
    .line 1928
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->getExerciseSteps()Ljava/util/List;

    .line 1929
    .line 1930
    .line 1931
    move-result-object v0

    .line 1932
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1933
    .line 1934
    .line 1935
    move-result-object v0

    .line 1936
    new-instance v1, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1937
    .line 1938
    const/16 v2, 0xe

    .line 1939
    .line 1940
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1941
    .line 1942
    .line 1943
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1944
    .line 1945
    .line 1946
    move-result-object v0

    .line 1947
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1948
    .line 1949
    .line 1950
    move-result-object v0

    .line 1951
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1952
    .line 1953
    .line 1954
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1955
    .line 1956
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;

    .line 1957
    .line 1958
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->-$$Nest$maddAllStep(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;Ljava/lang/Iterable;)V

    .line 1959
    .line 1960
    .line 1961
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->getDescription()Ljava/lang/String;

    .line 1962
    .line 1963
    .line 1964
    move-result-object v0

    .line 1965
    if-eqz v0, :cond_7bc

    .line 1966
    .line 1967
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->getDescription()Ljava/lang/String;

    .line 1968
    .line 1969
    .line 1970
    move-result-object p1

    .line 1971
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1972
    .line 1973
    .line 1974
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1975
    .line 1976
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;

    .line 1977
    .line 1978
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->-$$Nest$msetDescription(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;Ljava/lang/String;)V

    .line 1979
    .line 1980
    .line 1981
    :cond_7bc
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1982
    .line 1983
    .line 1984
    move-result-object p0

    .line 1985
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;

    .line 1986
    .line 1987
    return-object p0

    .line 1988
    :pswitch_7c3
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;

    .line 1989
    .line 1990
    new-instance p0, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;

    .line 1991
    .line 1992
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->getRepetitions()I

    .line 1993
    .line 1994
    .line 1995
    move-result v0

    .line 1996
    invoke-direct {p0, v0}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;-><init>(I)V

    .line 1997
    .line 1998
    .line 1999
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->hasDescription()Z

    .line 2000
    .line 2001
    .line 2002
    move-result v0

    .line 2003
    if-eqz v0, :cond_7db

    .line 2004
    .line 2005
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->getDescription()Ljava/lang/String;

    .line 2006
    .line 2007
    .line 2008
    move-result-object v0

    .line 2009
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->setDescription(Ljava/lang/String;)V

    .line 2010
    .line 2011
    .line 2012
    :cond_7db
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$PlannedExerciseBlock;->getStepList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 2013
    .line 2014
    .line 2015
    move-result-object p1

    .line 2016
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 2017
    .line 2018
    .line 2019
    move-result-object p1

    .line 2020
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 2021
    .line 2022
    const/16 v1, 0xf

    .line 2023
    .line 2024
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 2025
    .line 2026
    .line 2027
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 2028
    .line 2029
    .line 2030
    move-result-object p1

    .line 2031
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 2032
    .line 2033
    .line 2034
    move-result-object p1

    .line 2035
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->setExerciseSteps(Ljava/util/List;)V

    .line 2036
    .line 2037
    .line 2038
    return-object p0

    .line 2039
    :pswitch_7f6
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;

    .line 2040
    .line 2041
    new-instance p0, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;

    .line 2042
    .line 2043
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;->getRevolutionsPerMinute()D

    .line 2044
    .line 2045
    .line 2046
    move-result-wide v0

    .line 2047
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$CyclingPedalingCadenceSample;->getEpochMillis()J

    .line 2048
    .line 2049
    .line 2050
    move-result-wide v2

    .line 2051
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal$CyclingPedalingCadenceRecordSample;-><init>(DJ)V

    .line 2052
    .line 2053
    .line 2054
    return-object p0

    .line 2055
    :pswitch_806
    check-cast p1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 2056
    .line 2057
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample$Builder;

    .line 2058
    .line 2059
    .line 2060
    move-result-object p0

    .line 2061
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getBeatsPerMinute()I

    .line 2062
    .line 2063
    .line 2064
    move-result v0

    .line 2065
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2066
    .line 2067
    .line 2068
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2069
    .line 2070
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;

    .line 2071
    .line 2072
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;->-$$Nest$msetBeatsPerMinute(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;I)V

    .line 2073
    .line 2074
    .line 2075
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;->getEpochMillis()J

    .line 2076
    .line 2077
    .line 2078
    move-result-wide v0

    .line 2079
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2080
    .line 2081
    .line 2082
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2083
    .line 2084
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;

    .line 2085
    .line 2086
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;->-$$Nest$msetEpochMillis(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;J)V

    .line 2087
    .line 2088
    .line 2089
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2090
    .line 2091
    .line 2092
    move-result-object p0

    .line 2093
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;

    .line 2094
    .line 2095
    return-object p0

    .line 2096
    :pswitch_82f
    check-cast p1, Landroid/health/connect/internal/datatypes/SleepStageInternal;

    .line 2097
    .line 2098
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage$Builder;

    .line 2099
    .line 2100
    .line 2101
    move-result-object p0

    .line 2102
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->getStartTime()J

    .line 2103
    .line 2104
    .line 2105
    move-result-wide v0

    .line 2106
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2107
    .line 2108
    .line 2109
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2110
    .line 2111
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;

    .line 2112
    .line 2113
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;->-$$Nest$msetStartTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;J)V

    .line 2114
    .line 2115
    .line 2116
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->getEndTime()J

    .line 2117
    .line 2118
    .line 2119
    move-result-wide v0

    .line 2120
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2121
    .line 2122
    .line 2123
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2124
    .line 2125
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;

    .line 2126
    .line 2127
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;->-$$Nest$msetEndTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;J)V

    .line 2128
    .line 2129
    .line 2130
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepStageInternal;->getStageType()I

    .line 2131
    .line 2132
    .line 2133
    move-result p1

    .line 2134
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2135
    .line 2136
    .line 2137
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2138
    .line 2139
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;

    .line 2140
    .line 2141
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;->-$$Nest$msetStageType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;I)V

    .line 2142
    .line 2143
    .line 2144
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2145
    .line 2146
    .line 2147
    move-result-object p0

    .line 2148
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$SleepStage;

    .line 2149
    .line 2150
    return-object p0

    .line 2151
    :pswitch_866
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 2152
    .line 2153
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment$Builder;

    .line 2154
    .line 2155
    .line 2156
    move-result-object p0

    .line 2157
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getStartTime()J

    .line 2158
    .line 2159
    .line 2160
    move-result-wide v0

    .line 2161
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2162
    .line 2163
    .line 2164
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2165
    .line 2166
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2167
    .line 2168
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->-$$Nest$msetStartTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;J)V

    .line 2169
    .line 2170
    .line 2171
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getEndTime()J

    .line 2172
    .line 2173
    .line 2174
    move-result-wide v0

    .line 2175
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2176
    .line 2177
    .line 2178
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2179
    .line 2180
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2181
    .line 2182
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->-$$Nest$msetEndTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;J)V

    .line 2183
    .line 2184
    .line 2185
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getSegmentType()I

    .line 2186
    .line 2187
    .line 2188
    move-result v0

    .line 2189
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2190
    .line 2191
    .line 2192
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2193
    .line 2194
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2195
    .line 2196
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->-$$Nest$msetSegmentType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;I)V

    .line 2197
    .line 2198
    .line 2199
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getRepetitionsCount()I

    .line 2200
    .line 2201
    .line 2202
    move-result v0

    .line 2203
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2204
    .line 2205
    .line 2206
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2207
    .line 2208
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2209
    .line 2210
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->-$$Nest$msetRepetitionsCount(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;I)V

    .line 2211
    .line 2212
    .line 2213
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    .line 2214
    .line 2215
    .line 2216
    move-result v0

    .line 2217
    if-eqz v0, :cond_8ee

    .line 2218
    .line 2219
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getWeightGrams()Ljava/lang/Double;

    .line 2220
    .line 2221
    .line 2222
    move-result-object v0

    .line 2223
    if-eqz v0, :cond_8c2

    .line 2224
    .line 2225
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getWeightGrams()Ljava/lang/Double;

    .line 2226
    .line 2227
    .line 2228
    move-result-object v0

    .line 2229
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    .line 2230
    .line 2231
    .line 2232
    move-result-wide v0

    .line 2233
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2234
    .line 2235
    .line 2236
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2237
    .line 2238
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2239
    .line 2240
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->-$$Nest$msetWeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;D)V

    .line 2241
    .line 2242
    .line 2243
    :cond_8c2
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getSetIndex()I

    .line 2244
    .line 2245
    .line 2246
    move-result v0

    .line 2247
    const/4 v1, -0x1

    .line 2248
    if-eq v0, v1, :cond_8d7

    .line 2249
    .line 2250
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getSetIndex()I

    .line 2251
    .line 2252
    .line 2253
    move-result v0

    .line 2254
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2255
    .line 2256
    .line 2257
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2258
    .line 2259
    check-cast v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2260
    .line 2261
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->-$$Nest$msetSetIndex(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;I)V

    .line 2262
    .line 2263
    .line 2264
    :cond_8d7
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getRateOfPerceivedExertion()F

    .line 2265
    .line 2266
    .line 2267
    move-result v0

    .line 2268
    const/4 v1, 0x1

    .line 2269
    cmpl-float v0, v0, v1

    .line 2270
    .line 2271
    if-eqz v0, :cond_8ee

    .line 2272
    .line 2273
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->getRateOfPerceivedExertion()F

    .line 2274
    .line 2275
    .line 2276
    move-result p1

    .line 2277
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2278
    .line 2279
    .line 2280
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2281
    .line 2282
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2283
    .line 2284
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;->-$$Nest$msetRateOfPerceivedExertion(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;F)V

    .line 2285
    .line 2286
    .line 2287
    :cond_8ee
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2288
    .line 2289
    .line 2290
    move-result-object p0

    .line 2291
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseSegment;

    .line 2292
    .line 2293
    return-object p0

    .line 2294
    :pswitch_8f5
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 2295
    .line 2296
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap$Builder;

    .line 2297
    .line 2298
    .line 2299
    move-result-object p0

    .line 2300
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->getStartTime()J

    .line 2301
    .line 2302
    .line 2303
    move-result-wide v0

    .line 2304
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2305
    .line 2306
    .line 2307
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2308
    .line 2309
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;

    .line 2310
    .line 2311
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;->-$$Nest$msetStartTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;J)V

    .line 2312
    .line 2313
    .line 2314
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->getEndTime()J

    .line 2315
    .line 2316
    .line 2317
    move-result-wide v0

    .line 2318
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2319
    .line 2320
    .line 2321
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2322
    .line 2323
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;

    .line 2324
    .line 2325
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;->-$$Nest$msetEndTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;J)V

    .line 2326
    .line 2327
    .line 2328
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->getLength()D

    .line 2329
    .line 2330
    .line 2331
    move-result-wide v0

    .line 2332
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2333
    .line 2334
    .line 2335
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2336
    .line 2337
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;

    .line 2338
    .line 2339
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;->-$$Nest$msetLength(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;D)V

    .line 2340
    .line 2341
    .line 2342
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2343
    .line 2344
    .line 2345
    move-result-object p0

    .line 2346
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseLap;

    .line 2347
    .line 2348
    return-object p0

    .line 2349
    :pswitch_92c
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 2350
    .line 2351
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location$Builder;

    .line 2352
    .line 2353
    .line 2354
    move-result-object p0

    .line 2355
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->getTime()J

    .line 2356
    .line 2357
    .line 2358
    move-result-wide v0

    .line 2359
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2360
    .line 2361
    .line 2362
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2363
    .line 2364
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2365
    .line 2366
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->-$$Nest$msetTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;J)V

    .line 2367
    .line 2368
    .line 2369
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->getLatitude()D

    .line 2370
    .line 2371
    .line 2372
    move-result-wide v0

    .line 2373
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2374
    .line 2375
    .line 2376
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2377
    .line 2378
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2379
    .line 2380
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->-$$Nest$msetLatitude(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V

    .line 2381
    .line 2382
    .line 2383
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->getLongitude()D

    .line 2384
    .line 2385
    .line 2386
    move-result-wide v0

    .line 2387
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2388
    .line 2389
    .line 2390
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2391
    .line 2392
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2393
    .line 2394
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->-$$Nest$msetLongitude(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V

    .line 2395
    .line 2396
    .line 2397
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->getHorizontalAccuracy()D

    .line 2398
    .line 2399
    .line 2400
    move-result-wide v0

    .line 2401
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2402
    .line 2403
    .line 2404
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2405
    .line 2406
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2407
    .line 2408
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->-$$Nest$msetHorizontalAccuracy(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V

    .line 2409
    .line 2410
    .line 2411
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->getVerticalAccuracy()D

    .line 2412
    .line 2413
    .line 2414
    move-result-wide v0

    .line 2415
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2416
    .line 2417
    .line 2418
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2419
    .line 2420
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2421
    .line 2422
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->-$$Nest$msetVerticalAccuracy(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V

    .line 2423
    .line 2424
    .line 2425
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->getAltitude()D

    .line 2426
    .line 2427
    .line 2428
    move-result-wide v0

    .line 2429
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2430
    .line 2431
    .line 2432
    iget-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2433
    .line 2434
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2435
    .line 2436
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;->-$$Nest$msetAltitude(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;D)V

    .line 2437
    .line 2438
    .line 2439
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2440
    .line 2441
    .line 2442
    move-result-object p0

    .line 2443
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Location;

    .line 2444
    .line 2445
    return-object p0

    .line 2446
    :pswitch_98d
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;

    .line 2447
    .line 2448
    new-instance p0, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;

    .line 2449
    .line 2450
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;->getBeatsPerMinute()I

    .line 2451
    .line 2452
    .line 2453
    move-result v0

    .line 2454
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$HeartRateSample;->getEpochMillis()J

    .line 2455
    .line 2456
    .line 2457
    move-result-wide v1

    .line 2458
    invoke-direct {p0, v0, v1, v2}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal$HeartRateSample;-><init>(IJ)V

    .line 2459
    .line 2460
    .line 2461
    return-object p0

    .line 2462
    :pswitch_99d
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;

    .line 2463
    .line 2464
    new-instance p0, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;

    .line 2465
    .line 2466
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;->getPower()D

    .line 2467
    .line 2468
    .line 2469
    move-result-wide v0

    .line 2470
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$PowerSample;->getEpochMillis()J

    .line 2471
    .line 2472
    .line 2473
    move-result-wide v2

    .line 2474
    invoke-direct {p0, v0, v1, v2, v3}, Landroid/health/connect/internal/datatypes/PowerRecordInternal$PowerRecordSample;-><init>(DJ)V

    .line 2475
    .line 2476
    .line 2477
    return-object p0

    .line 2478
    nop

    .line 2479
    :pswitch_data_9ae
    .packed-switch 0x0
        :pswitch_99d
        :pswitch_98d
        :pswitch_92c
        :pswitch_8f5
        :pswitch_866
        :pswitch_82f
        :pswitch_806
        :pswitch_7f6
        :pswitch_7c3
        :pswitch_773
        :pswitch_74a
        :pswitch_73a
        :pswitch_711
        :pswitch_701
        :pswitch_4ab
        :pswitch_3d3
        :pswitch_32e
        :pswitch_15c
        :pswitch_124
        :pswitch_104
        :pswitch_b0
        :pswitch_90
        :pswitch_67
        :pswitch_3e
        :pswitch_2e
    .end packed-switch

    .line 2480
    .line 2481
    .line 2482
    .line 2483
    .line 2484
    .line 2485
    .line 2486
    .line 2487
    .line 2488
    .line 2489
    .line 2490
    .line 2491
    .line 2492
    .line 2493
    .line 2494
    .line 2495
    .line 2496
    .line 2497
    .line 2498
    .line 2499
    .line 2500
    .line 2501
    .line 2502
    .line 2503
    .line 2504
    .line 2505
    .line 2506
    .line 2507
    .line 2508
    .line 2509
    .line 2510
    .line 2511
    .line 2512
    .line 2513
    .line 2514
    .line 2515
    .line 2516
    .line 2517
    .line 2518
    .line 2519
    .line 2520
    .line 2521
    .line 2522
    .line 2523
    .line 2524
    .line 2525
    .line 2526
    .line 2527
    .line 2528
    .line 2529
    .line 2530
    .line 2531
    .line 2532
    .line 2533
    :pswitch_data_9e4
    .packed-switch 0x0
        :pswitch_3b5
        :pswitch_397
        :pswitch_381
        :pswitch_36b
        :pswitch_359
        :pswitch_34a
        :pswitch_346
        :pswitch_342
        :pswitch_342
    .end packed-switch

    .line 2534
    .line 2535
    .line 2536
    .line 2537
    .line 2538
    .line 2539
    .line 2540
    .line 2541
    .line 2542
    .line 2543
    .line 2544
    .line 2545
    .line 2546
    .line 2547
    .line 2548
    .line 2549
    .line 2550
    .line 2551
    .line 2552
    .line 2553
    .line 2554
    .line 2555
    :pswitch_data_9fa
    .packed-switch 0x0
        :pswitch_46e
        :pswitch_460
        :pswitch_44e
        :pswitch_440
        :pswitch_42e
        :pswitch_41c
        :pswitch_3fd
        :pswitch_3f9
        :pswitch_3f5
        :pswitch_3f5
    .end packed-switch
.end method
