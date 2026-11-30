.class public final synthetic Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;

    .line 2
    .line 3
    check-cast p1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-eqz v0, :cond_f92

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData$Builder;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordProtoConverter:Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    if-nez v2, :cond_28

    .line 37
    .line 38
    const-string v2, ""

    .line 39
    .line 40
    goto :goto_30

    .line 41
    :cond_28
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    :goto_30
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 50
    .line 51
    .line 52
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 53
    .line 54
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 55
    .line 56
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetUuid(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getLastModifiedTime()J

    .line 60
    .line 61
    .line 62
    move-result-wide v2

    .line 63
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 64
    .line 65
    .line 66
    iget-object v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 67
    .line 68
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 69
    .line 70
    invoke-static {v4, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetLastModifiedTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;J)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordVersion()J

    .line 74
    .line 75
    .line 76
    move-result-wide v2

    .line 77
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 78
    .line 79
    .line 80
    iget-object v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 81
    .line 82
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 83
    .line 84
    invoke-static {v4, v2, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetClientRecordVersion(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;J)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceType()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 92
    .line 93
    .line 94
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 95
    .line 96
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 97
    .line 98
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetDeviceType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;I)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordingMethod()I

    .line 102
    .line 103
    .line 104
    move-result v2

    .line 105
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 106
    .line 107
    .line 108
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 109
    .line 110
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 111
    .line 112
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetRecordingMethod(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;I)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getPackageName()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    if-eqz v2, :cond_86

    .line 120
    .line 121
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getPackageName()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 126
    .line 127
    .line 128
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 129
    .line 130
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 131
    .line 132
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetPackageName(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    :cond_86
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    if-eqz v2, :cond_9a

    .line 140
    .line 141
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 146
    .line 147
    .line 148
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 149
    .line 150
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 151
    .line 152
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetClientRecordId(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V

    .line 153
    .line 154
    .line 155
    :cond_9a
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getManufacturer()Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v2

    .line 159
    if-eqz v2, :cond_ae

    .line 160
    .line 161
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getManufacturer()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 166
    .line 167
    .line 168
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 169
    .line 170
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 171
    .line 172
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetManufacturer(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    :cond_ae
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getModel()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v2

    .line 179
    if-eqz v2, :cond_c2

    .line 180
    .line 181
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getModel()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 186
    .line 187
    .line 188
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 189
    .line 190
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 191
    .line 192
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetModel(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    :cond_c2
    instance-of v2, p1, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 196
    .line 197
    if-eqz v2, :cond_b33

    .line 198
    .line 199
    check-cast p1, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 200
    .line 201
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$Builder;

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartTimeInMillis()J

    .line 206
    .line 207
    .line 208
    move-result-wide v3

    .line 209
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 210
    .line 211
    .line 212
    iget-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 213
    .line 214
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 215
    .line 216
    invoke-static {v5, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetStartTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;J)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartZoneOffsetInSeconds()I

    .line 220
    .line 221
    .line 222
    move-result v3

    .line 223
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 224
    .line 225
    .line 226
    iget-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 227
    .line 228
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 229
    .line 230
    invoke-static {v4, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetStartZoneOffset(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;I)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getEndTimeInMillis()J

    .line 234
    .line 235
    .line 236
    move-result-wide v3

    .line 237
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 238
    .line 239
    .line 240
    iget-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 241
    .line 242
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 243
    .line 244
    invoke-static {v5, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetEndTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;J)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getEndZoneOffsetInSeconds()I

    .line 248
    .line 249
    .line 250
    move-result v3

    .line 251
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 252
    .line 253
    .line 254
    iget-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 255
    .line 256
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 257
    .line 258
    invoke-static {v4, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetEndZoneOffset(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;I)V

    .line 259
    .line 260
    .line 261
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 262
    .line 263
    if-eqz v3, :cond_12e

    .line 264
    .line 265
    check-cast p1, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 266
    .line 267
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned$Builder;

    .line 268
    .line 269
    .line 270
    move-result-object v3

    .line 271
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;->getEnergy()D

    .line 272
    .line 273
    .line 274
    move-result-wide v4

    .line 275
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 276
    .line 277
    .line 278
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 279
    .line 280
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;

    .line 281
    .line 282
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;->-$$Nest$msetEnergy(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;D)V

    .line 283
    .line 284
    .line 285
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 286
    .line 287
    .line 288
    move-result-object p1

    .line 289
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;

    .line 290
    .line 291
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 292
    .line 293
    .line 294
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 295
    .line 296
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 297
    .line 298
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetActiveCaloriesBurned(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;)V

    .line 299
    .line 300
    .line 301
    goto/16 :goto_b0e

    .line 302
    .line 303
    :cond_12e
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;

    .line 304
    .line 305
    if-eqz v3, :cond_158

    .line 306
    .line 307
    check-cast p1, Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;

    .line 308
    .line 309
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity$Builder;

    .line 310
    .line 311
    .line 312
    move-result-object v3

    .line 313
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;->getActivityIntensityType()I

    .line 314
    .line 315
    .line 316
    move-result p1

    .line 317
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 318
    .line 319
    .line 320
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 321
    .line 322
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;

    .line 323
    .line 324
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;->-$$Nest$msetActivityIntensityType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;I)V

    .line 325
    .line 326
    .line 327
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 328
    .line 329
    .line 330
    move-result-object p1

    .line 331
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;

    .line 332
    .line 333
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 334
    .line 335
    .line 336
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 337
    .line 338
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 339
    .line 340
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetActivityIntensity(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;)V

    .line 341
    .line 342
    .line 343
    goto/16 :goto_b0e

    .line 344
    .line 345
    :cond_158
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 346
    .line 347
    if-eqz v3, :cond_1c4

    .line 348
    .line 349
    check-cast p1, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 350
    .line 351
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption$Builder;

    .line 352
    .line 353
    .line 354
    move-result-object v3

    .line 355
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getBeverageType()I

    .line 356
    .line 357
    .line 358
    move-result v4

    .line 359
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 360
    .line 361
    .line 362
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 363
    .line 364
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 365
    .line 366
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->-$$Nest$msetBeverageType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;I)V

    .line 367
    .line 368
    .line 369
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getServingVolumeLiters()D

    .line 370
    .line 371
    .line 372
    move-result-wide v4

    .line 373
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 374
    .line 375
    .line 376
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 377
    .line 378
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 379
    .line 380
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->-$$Nest$msetServingVolume(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;D)V

    .line 381
    .line 382
    .line 383
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getAlcoholByVolume()D

    .line 384
    .line 385
    .line 386
    move-result-wide v4

    .line 387
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 388
    .line 389
    .line 390
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 391
    .line 392
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 393
    .line 394
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->-$$Nest$msetAlcoholByVolume(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;D)V

    .line 395
    .line 396
    .line 397
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getTemporalType()I

    .line 398
    .line 399
    .line 400
    move-result v4

    .line 401
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 402
    .line 403
    .line 404
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 405
    .line 406
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 407
    .line 408
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->-$$Nest$msetTemporalType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;I)V

    .line 409
    .line 410
    .line 411
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getNotes()Ljava/lang/CharSequence;

    .line 412
    .line 413
    .line 414
    move-result-object v4

    .line 415
    if-eqz v4, :cond_1b2

    .line 416
    .line 417
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->getNotes()Ljava/lang/CharSequence;

    .line 418
    .line 419
    .line 420
    move-result-object p1

    .line 421
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 422
    .line 423
    .line 424
    move-result-object p1

    .line 425
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 426
    .line 427
    .line 428
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 429
    .line 430
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 431
    .line 432
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->-$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;Ljava/lang/String;)V

    .line 433
    .line 434
    .line 435
    :cond_1b2
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 436
    .line 437
    .line 438
    move-result-object p1

    .line 439
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 440
    .line 441
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 442
    .line 443
    .line 444
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 445
    .line 446
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 447
    .line 448
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetAlcoholConsumption(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;)V

    .line 449
    .line 450
    .line 451
    goto/16 :goto_b0e

    .line 452
    .line 453
    :cond_1c4
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 454
    .line 455
    if-eqz v3, :cond_203

    .line 456
    .line 457
    check-cast p1, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 458
    .line 459
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase$Builder;

    .line 460
    .line 461
    .line 462
    move-result-object v3

    .line 463
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->getPhase()I

    .line 464
    .line 465
    .line 466
    move-result v4

    .line 467
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 468
    .line 469
    .line 470
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 471
    .line 472
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;

    .line 473
    .line 474
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;->-$$Nest$msetPhase(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;I)V

    .line 475
    .line 476
    .line 477
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->getDayOfCycle()I

    .line 478
    .line 479
    .line 480
    move-result v4

    .line 481
    const/4 v5, -0x1

    .line 482
    if-eq v4, v5, :cond_1f1

    .line 483
    .line 484
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->getDayOfCycle()I

    .line 485
    .line 486
    .line 487
    move-result p1

    .line 488
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 489
    .line 490
    .line 491
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 492
    .line 493
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;

    .line 494
    .line 495
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;->-$$Nest$msetDayOfCycle(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;I)V

    .line 496
    .line 497
    .line 498
    :cond_1f1
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 499
    .line 500
    .line 501
    move-result-object p1

    .line 502
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;

    .line 503
    .line 504
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 505
    .line 506
    .line 507
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 508
    .line 509
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 510
    .line 511
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetMenstrualCyclePhase(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;)V

    .line 512
    .line 513
    .line 514
    goto/16 :goto_b0e

    .line 515
    .line 516
    :cond_203
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;

    .line 517
    .line 518
    if-eqz v3, :cond_240

    .line 519
    .line 520
    check-cast p1, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;

    .line 521
    .line 522
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;->getSamples()Ljava/util/Set;

    .line 523
    .line 524
    .line 525
    move-result-object p1

    .line 526
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 527
    .line 528
    .line 529
    move-result-object p1

    .line 530
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 531
    .line 532
    const/16 v4, 0x17

    .line 533
    .line 534
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 535
    .line 536
    .line 537
    invoke-interface {p1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 538
    .line 539
    .line 540
    move-result-object p1

    .line 541
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 542
    .line 543
    .line 544
    move-result-object p1

    .line 545
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence$Builder;

    .line 546
    .line 547
    .line 548
    move-result-object v3

    .line 549
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 550
    .line 551
    .line 552
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 553
    .line 554
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;

    .line 555
    .line 556
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;->-$$Nest$maddAllSample(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;Ljava/lang/Iterable;)V

    .line 557
    .line 558
    .line 559
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 560
    .line 561
    .line 562
    move-result-object p1

    .line 563
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;

    .line 564
    .line 565
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 566
    .line 567
    .line 568
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 569
    .line 570
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 571
    .line 572
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetCyclingPedalingCadence(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;)V

    .line 573
    .line 574
    .line 575
    goto/16 :goto_b0e

    .line 576
    .line 577
    :cond_240
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/DistanceRecordInternal;

    .line 578
    .line 579
    if-eqz v3, :cond_26a

    .line 580
    .line 581
    check-cast p1, Landroid/health/connect/internal/datatypes/DistanceRecordInternal;

    .line 582
    .line 583
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance$Builder;

    .line 584
    .line 585
    .line 586
    move-result-object v3

    .line 587
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/DistanceRecordInternal;->getDistance()D

    .line 588
    .line 589
    .line 590
    move-result-wide v4

    .line 591
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 592
    .line 593
    .line 594
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 595
    .line 596
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;

    .line 597
    .line 598
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;->-$$Nest$msetDistance(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;D)V

    .line 599
    .line 600
    .line 601
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 602
    .line 603
    .line 604
    move-result-object p1

    .line 605
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;

    .line 606
    .line 607
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 608
    .line 609
    .line 610
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 611
    .line 612
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 613
    .line 614
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetDistance(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;)V

    .line 615
    .line 616
    .line 617
    goto/16 :goto_b0e

    .line 618
    .line 619
    :cond_26a
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    .line 620
    .line 621
    if-eqz v3, :cond_294

    .line 622
    .line 623
    check-cast p1, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    .line 624
    .line 625
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained$Builder;

    .line 626
    .line 627
    .line 628
    move-result-object v3

    .line 629
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;->getElevation()D

    .line 630
    .line 631
    .line 632
    move-result-wide v4

    .line 633
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 634
    .line 635
    .line 636
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 637
    .line 638
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;

    .line 639
    .line 640
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;->-$$Nest$msetElevation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;D)V

    .line 641
    .line 642
    .line 643
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 644
    .line 645
    .line 646
    move-result-object p1

    .line 647
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;

    .line 648
    .line 649
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 650
    .line 651
    .line 652
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 653
    .line 654
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 655
    .line 656
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetElevationGained(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;)V

    .line 657
    .line 658
    .line 659
    goto/16 :goto_b0e

    .line 660
    .line 661
    :cond_294
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 662
    .line 663
    if-eqz v3, :cond_3b3

    .line 664
    .line 665
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 666
    .line 667
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$Builder;

    .line 668
    .line 669
    .line 670
    move-result-object v3

    .line 671
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getExerciseType()I

    .line 672
    .line 673
    .line 674
    move-result v4

    .line 675
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 676
    .line 677
    .line 678
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 679
    .line 680
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 681
    .line 682
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$msetExerciseType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;I)V

    .line 683
    .line 684
    .line 685
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->hasRoute()Z

    .line 686
    .line 687
    .line 688
    move-result v4

    .line 689
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 690
    .line 691
    .line 692
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 693
    .line 694
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 695
    .line 696
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$msetHasRoute(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;Z)V

    .line 697
    .line 698
    .line 699
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 700
    .line 701
    .line 702
    move-result-object v4

    .line 703
    if-eqz v4, :cond_2ce

    .line 704
    .line 705
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 706
    .line 707
    .line 708
    move-result-object v4

    .line 709
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 710
    .line 711
    .line 712
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 713
    .line 714
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 715
    .line 716
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;Ljava/lang/String;)V

    .line 717
    .line 718
    .line 719
    :cond_2ce
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 720
    .line 721
    .line 722
    move-result-object v4

    .line 723
    if-eqz v4, :cond_2e2

    .line 724
    .line 725
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 726
    .line 727
    .line 728
    move-result-object v4

    .line 729
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 730
    .line 731
    .line 732
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 733
    .line 734
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 735
    .line 736
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$msetTitle(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;Ljava/lang/String;)V

    .line 737
    .line 738
    .line 739
    :cond_2e2
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRoute()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 740
    .line 741
    .line 742
    move-result-object v4

    .line 743
    if-eqz v4, :cond_320

    .line 744
    .line 745
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRoute()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 746
    .line 747
    .line 748
    move-result-object v4

    .line 749
    invoke-virtual {v4}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;->getRouteLocations()Ljava/util/List;

    .line 750
    .line 751
    .line 752
    move-result-object v4

    .line 753
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 754
    .line 755
    .line 756
    move-result-object v4

    .line 757
    new-instance v5, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 758
    .line 759
    const/4 v6, 0x2

    .line 760
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 761
    .line 762
    .line 763
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 764
    .line 765
    .line 766
    move-result-object v4

    .line 767
    invoke-interface {v4}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 768
    .line 769
    .line 770
    move-result-object v4

    .line 771
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute$Builder;

    .line 772
    .line 773
    .line 774
    move-result-object v5

    .line 775
    invoke-virtual {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 776
    .line 777
    .line 778
    iget-object v6, v5, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 779
    .line 780
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;

    .line 781
    .line 782
    invoke-static {v6, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;->-$$Nest$maddAllRouteLocation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;Ljava/lang/Iterable;)V

    .line 783
    .line 784
    .line 785
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 786
    .line 787
    .line 788
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 789
    .line 790
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 791
    .line 792
    invoke-virtual {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 793
    .line 794
    .line 795
    move-result-object v5

    .line 796
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;

    .line 797
    .line 798
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$msetRoute(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;)V

    .line 799
    .line 800
    .line 801
    :cond_320
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getLaps()Ljava/util/List;

    .line 802
    .line 803
    .line 804
    move-result-object v4

    .line 805
    if-eqz v4, :cond_346

    .line 806
    .line 807
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getLaps()Ljava/util/List;

    .line 808
    .line 809
    .line 810
    move-result-object v4

    .line 811
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 812
    .line 813
    .line 814
    move-result-object v4

    .line 815
    new-instance v5, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 816
    .line 817
    const/4 v6, 0x3

    .line 818
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 819
    .line 820
    .line 821
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 822
    .line 823
    .line 824
    move-result-object v4

    .line 825
    invoke-interface {v4}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 826
    .line 827
    .line 828
    move-result-object v4

    .line 829
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 830
    .line 831
    .line 832
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 833
    .line 834
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 835
    .line 836
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$maddAllLap(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;Ljava/lang/Iterable;)V

    .line 837
    .line 838
    .line 839
    :cond_346
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getSegments()Ljava/util/List;

    .line 840
    .line 841
    .line 842
    move-result-object v4

    .line 843
    if-eqz v4, :cond_36c

    .line 844
    .line 845
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getSegments()Ljava/util/List;

    .line 846
    .line 847
    .line 848
    move-result-object v4

    .line 849
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 850
    .line 851
    .line 852
    move-result-object v4

    .line 853
    new-instance v5, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 854
    .line 855
    const/4 v6, 0x4

    .line 856
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 857
    .line 858
    .line 859
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 860
    .line 861
    .line 862
    move-result-object v4

    .line 863
    invoke-interface {v4}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 864
    .line 865
    .line 866
    move-result-object v4

    .line 867
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 868
    .line 869
    .line 870
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 871
    .line 872
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 873
    .line 874
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$maddAllSegment(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;Ljava/lang/Iterable;)V

    .line 875
    .line 876
    .line 877
    :cond_36c
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 878
    .line 879
    .line 880
    move-result-object v4

    .line 881
    if-eqz v4, :cond_384

    .line 882
    .line 883
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 884
    .line 885
    .line 886
    move-result-object v4

    .line 887
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 888
    .line 889
    .line 890
    move-result-object v4

    .line 891
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 892
    .line 893
    .line 894
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 895
    .line 896
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 897
    .line 898
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$msetPlannedExerciseSessionId(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;Ljava/lang/String;)V

    .line 899
    .line 900
    .line 901
    :cond_384
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    .line 902
    .line 903
    .line 904
    move-result v4

    .line 905
    if-eqz v4, :cond_3a1

    .line 906
    .line 907
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRateOfPerceivedExertion()F

    .line 908
    .line 909
    .line 910
    move-result v4

    .line 911
    const/4 v5, 0x1

    .line 912
    cmpl-float v4, v4, v5

    .line 913
    .line 914
    if-eqz v4, :cond_3a1

    .line 915
    .line 916
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRateOfPerceivedExertion()F

    .line 917
    .line 918
    .line 919
    move-result p1

    .line 920
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 921
    .line 922
    .line 923
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 924
    .line 925
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 926
    .line 927
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->-$$Nest$msetSessionRateOfPerceivedExertion(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;F)V

    .line 928
    .line 929
    .line 930
    :cond_3a1
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 931
    .line 932
    .line 933
    move-result-object p1

    .line 934
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 935
    .line 936
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 937
    .line 938
    .line 939
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 940
    .line 941
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 942
    .line 943
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetExerciseSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;)V

    .line 944
    .line 945
    .line 946
    goto/16 :goto_b0e

    .line 947
    .line 948
    :cond_3b3
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;

    .line 949
    .line 950
    if-eqz v3, :cond_3dd

    .line 951
    .line 952
    check-cast p1, Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;

    .line 953
    .line 954
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed$Builder;

    .line 955
    .line 956
    .line 957
    move-result-object v3

    .line 958
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;->getFloors()D

    .line 959
    .line 960
    .line 961
    move-result-wide v4

    .line 962
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 963
    .line 964
    .line 965
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 966
    .line 967
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;

    .line 968
    .line 969
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;->-$$Nest$msetFloors(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;D)V

    .line 970
    .line 971
    .line 972
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 973
    .line 974
    .line 975
    move-result-object p1

    .line 976
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;

    .line 977
    .line 978
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 979
    .line 980
    .line 981
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 982
    .line 983
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 984
    .line 985
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetFloorsClimbed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;)V

    .line 986
    .line 987
    .line 988
    goto/16 :goto_b0e

    .line 989
    .line 990
    :cond_3dd
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;

    .line 991
    .line 992
    if-eqz v3, :cond_419

    .line 993
    .line 994
    check-cast p1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;

    .line 995
    .line 996
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;->getSamples()Ljava/util/Set;

    .line 997
    .line 998
    .line 999
    move-result-object p1

    .line 1000
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 1001
    .line 1002
    .line 1003
    move-result-object p1

    .line 1004
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1005
    .line 1006
    const/4 v4, 0x6

    .line 1007
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1008
    .line 1009
    .line 1010
    invoke-interface {p1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1011
    .line 1012
    .line 1013
    move-result-object p1

    .line 1014
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1015
    .line 1016
    .line 1017
    move-result-object p1

    .line 1018
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate$Builder;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v3

    .line 1022
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1023
    .line 1024
    .line 1025
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1026
    .line 1027
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;

    .line 1028
    .line 1029
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;->-$$Nest$maddAllSample(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;Ljava/lang/Iterable;)V

    .line 1030
    .line 1031
    .line 1032
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1033
    .line 1034
    .line 1035
    move-result-object p1

    .line 1036
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;

    .line 1037
    .line 1038
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1039
    .line 1040
    .line 1041
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1042
    .line 1043
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 1044
    .line 1045
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetHeartRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;)V

    .line 1046
    .line 1047
    .line 1048
    goto/16 :goto_b0e

    .line 1049
    .line 1050
    :cond_419
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/HydrationRecordInternal;

    .line 1051
    .line 1052
    if-eqz v3, :cond_443

    .line 1053
    .line 1054
    check-cast p1, Landroid/health/connect/internal/datatypes/HydrationRecordInternal;

    .line 1055
    .line 1056
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration$Builder;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v3

    .line 1060
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/HydrationRecordInternal;->getVolume()D

    .line 1061
    .line 1062
    .line 1063
    move-result-wide v4

    .line 1064
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1065
    .line 1066
    .line 1067
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1068
    .line 1069
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;

    .line 1070
    .line 1071
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;->-$$Nest$msetVolume(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;D)V

    .line 1072
    .line 1073
    .line 1074
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1075
    .line 1076
    .line 1077
    move-result-object p1

    .line 1078
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;

    .line 1079
    .line 1080
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1081
    .line 1082
    .line 1083
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1084
    .line 1085
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 1086
    .line 1087
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetHydration(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;)V

    .line 1088
    .line 1089
    .line 1090
    goto/16 :goto_b0e

    .line 1091
    .line 1092
    :cond_443
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/MenstruationPeriodRecordInternal;

    .line 1093
    .line 1094
    if-eqz v3, :cond_457

    .line 1095
    .line 1096
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationPeriod;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationPeriod;

    .line 1097
    .line 1098
    .line 1099
    move-result-object p1

    .line 1100
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1101
    .line 1102
    .line 1103
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1104
    .line 1105
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 1106
    .line 1107
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetMenstruationPeriod(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationPeriod;)V

    .line 1108
    .line 1109
    .line 1110
    goto/16 :goto_b0e

    .line 1111
    .line 1112
    :cond_457
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;

    .line 1113
    .line 1114
    if-eqz v3, :cond_4a9

    .line 1115
    .line 1116
    check-cast p1, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;

    .line 1117
    .line 1118
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession$Builder;

    .line 1119
    .line 1120
    .line 1121
    move-result-object v3

    .line 1122
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->getMindfulnessSessionType()I

    .line 1123
    .line 1124
    .line 1125
    move-result v4

    .line 1126
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1127
    .line 1128
    .line 1129
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1130
    .line 1131
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 1132
    .line 1133
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->-$$Nest$msetMindfulnessSessionType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;I)V

    .line 1134
    .line 1135
    .line 1136
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v4

    .line 1140
    if-eqz v4, :cond_483

    .line 1141
    .line 1142
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 1143
    .line 1144
    .line 1145
    move-result-object v4

    .line 1146
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1147
    .line 1148
    .line 1149
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1150
    .line 1151
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 1152
    .line 1153
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->-$$Nest$msetTitle(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;Ljava/lang/String;)V

    .line 1154
    .line 1155
    .line 1156
    :cond_483
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 1157
    .line 1158
    .line 1159
    move-result-object v4

    .line 1160
    if-eqz v4, :cond_497

    .line 1161
    .line 1162
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 1163
    .line 1164
    .line 1165
    move-result-object p1

    .line 1166
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1167
    .line 1168
    .line 1169
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1170
    .line 1171
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 1172
    .line 1173
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->-$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;Ljava/lang/String;)V

    .line 1174
    .line 1175
    .line 1176
    :cond_497
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1177
    .line 1178
    .line 1179
    move-result-object p1

    .line 1180
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 1181
    .line 1182
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1183
    .line 1184
    .line 1185
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1186
    .line 1187
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 1188
    .line 1189
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetMindfulnessSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;)V

    .line 1190
    .line 1191
    .line 1192
    goto/16 :goto_b0e

    .line 1193
    .line 1194
    :cond_4a9
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 1195
    .line 1196
    if-eqz v3, :cond_4f9

    .line 1197
    .line 1198
    check-cast p1, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 1199
    .line 1200
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake$Builder;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v3

    .line 1204
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getNicotineIntakeType()I

    .line 1205
    .line 1206
    .line 1207
    move-result v4

    .line 1208
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1209
    .line 1210
    .line 1211
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1212
    .line 1213
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 1214
    .line 1215
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->-$$Nest$msetNicotineIntakeType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;I)V

    .line 1216
    .line 1217
    .line 1218
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getQuantity()I

    .line 1219
    .line 1220
    .line 1221
    move-result v4

    .line 1222
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1223
    .line 1224
    .line 1225
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1226
    .line 1227
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 1228
    .line 1229
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->-$$Nest$msetQuantity(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;I)V

    .line 1230
    .line 1231
    .line 1232
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getNicotineIntakeGrams()D

    .line 1233
    .line 1234
    .line 1235
    move-result-wide v4

    .line 1236
    const-wide/16 v6, 0x1

    .line 1237
    .line 1238
    cmpl-double v4, v4, v6

    .line 1239
    .line 1240
    if-eqz v4, :cond_4e7

    .line 1241
    .line 1242
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->getNicotineIntakeGrams()D

    .line 1243
    .line 1244
    .line 1245
    move-result-wide v4

    .line 1246
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1247
    .line 1248
    .line 1249
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1250
    .line 1251
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 1252
    .line 1253
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->-$$Nest$msetNicotineIntake(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;D)V

    .line 1254
    .line 1255
    .line 1256
    :cond_4e7
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1257
    .line 1258
    .line 1259
    move-result-object p1

    .line 1260
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 1261
    .line 1262
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1263
    .line 1264
    .line 1265
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1266
    .line 1267
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 1268
    .line 1269
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetNicotineIntake(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;)V

    .line 1270
    .line 1271
    .line 1272
    goto/16 :goto_b0e

    .line 1273
    .line 1274
    :cond_4f9
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1275
    .line 1276
    if-eqz v3, :cond_82b

    .line 1277
    .line 1278
    check-cast p1, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1279
    .line 1280
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition$Builder;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v3

    .line 1284
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getUnsaturatedFat()Ljava/lang/Double;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v4

    .line 1288
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1289
    .line 1290
    .line 1291
    move-result-wide v4

    .line 1292
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1293
    .line 1294
    .line 1295
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1296
    .line 1297
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1298
    .line 1299
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetUnsaturatedFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1300
    .line 1301
    .line 1302
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPotassium()Ljava/lang/Double;

    .line 1303
    .line 1304
    .line 1305
    move-result-object v4

    .line 1306
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1307
    .line 1308
    .line 1309
    move-result-wide v4

    .line 1310
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1311
    .line 1312
    .line 1313
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1314
    .line 1315
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1316
    .line 1317
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetPotassium(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1318
    .line 1319
    .line 1320
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getThiamin()Ljava/lang/Double;

    .line 1321
    .line 1322
    .line 1323
    move-result-object v4

    .line 1324
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1325
    .line 1326
    .line 1327
    move-result-wide v4

    .line 1328
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1329
    .line 1330
    .line 1331
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1332
    .line 1333
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1334
    .line 1335
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetThiamin(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1336
    .line 1337
    .line 1338
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMealType()I

    .line 1339
    .line 1340
    .line 1341
    move-result v4

    .line 1342
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1343
    .line 1344
    .line 1345
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1346
    .line 1347
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1348
    .line 1349
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetMealType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;I)V

    .line 1350
    .line 1351
    .line 1352
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTransFat()Ljava/lang/Double;

    .line 1353
    .line 1354
    .line 1355
    move-result-object v4

    .line 1356
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1357
    .line 1358
    .line 1359
    move-result-wide v4

    .line 1360
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1361
    .line 1362
    .line 1363
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1364
    .line 1365
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1366
    .line 1367
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetTransFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1368
    .line 1369
    .line 1370
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getManganese()Ljava/lang/Double;

    .line 1371
    .line 1372
    .line 1373
    move-result-object v4

    .line 1374
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1375
    .line 1376
    .line 1377
    move-result-wide v4

    .line 1378
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1379
    .line 1380
    .line 1381
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1382
    .line 1383
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1384
    .line 1385
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetManganese(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1386
    .line 1387
    .line 1388
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergyFromFat()Ljava/lang/Double;

    .line 1389
    .line 1390
    .line 1391
    move-result-object v4

    .line 1392
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1393
    .line 1394
    .line 1395
    move-result-wide v4

    .line 1396
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1397
    .line 1398
    .line 1399
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1400
    .line 1401
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1402
    .line 1403
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetEnergyFromFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1404
    .line 1405
    .line 1406
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCaffeine()Ljava/lang/Double;

    .line 1407
    .line 1408
    .line 1409
    move-result-object v4

    .line 1410
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1411
    .line 1412
    .line 1413
    move-result-wide v4

    .line 1414
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1415
    .line 1416
    .line 1417
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1418
    .line 1419
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1420
    .line 1421
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetCaffeine(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1422
    .line 1423
    .line 1424
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getDietaryFiber()Ljava/lang/Double;

    .line 1425
    .line 1426
    .line 1427
    move-result-object v4

    .line 1428
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1429
    .line 1430
    .line 1431
    move-result-wide v4

    .line 1432
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1433
    .line 1434
    .line 1435
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1436
    .line 1437
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1438
    .line 1439
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetDietaryFiber(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1440
    .line 1441
    .line 1442
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSelenium()Ljava/lang/Double;

    .line 1443
    .line 1444
    .line 1445
    move-result-object v4

    .line 1446
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1447
    .line 1448
    .line 1449
    move-result-wide v4

    .line 1450
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1451
    .line 1452
    .line 1453
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1454
    .line 1455
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1456
    .line 1457
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetSelenium(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1458
    .line 1459
    .line 1460
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB6()Ljava/lang/Double;

    .line 1461
    .line 1462
    .line 1463
    move-result-object v4

    .line 1464
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1465
    .line 1466
    .line 1467
    move-result-wide v4

    .line 1468
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1469
    .line 1470
    .line 1471
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1472
    .line 1473
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1474
    .line 1475
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetVitaminB6(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1476
    .line 1477
    .line 1478
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getProtein()Ljava/lang/Double;

    .line 1479
    .line 1480
    .line 1481
    move-result-object v4

    .line 1482
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1483
    .line 1484
    .line 1485
    move-result-wide v4

    .line 1486
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1487
    .line 1488
    .line 1489
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1490
    .line 1491
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1492
    .line 1493
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetProtein(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1494
    .line 1495
    .line 1496
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChloride()Ljava/lang/Double;

    .line 1497
    .line 1498
    .line 1499
    move-result-object v4

    .line 1500
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1501
    .line 1502
    .line 1503
    move-result-wide v4

    .line 1504
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1505
    .line 1506
    .line 1507
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1508
    .line 1509
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1510
    .line 1511
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetChloride(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1512
    .line 1513
    .line 1514
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCholesterol()Ljava/lang/Double;

    .line 1515
    .line 1516
    .line 1517
    move-result-object v4

    .line 1518
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1519
    .line 1520
    .line 1521
    move-result-wide v4

    .line 1522
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1523
    .line 1524
    .line 1525
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1526
    .line 1527
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1528
    .line 1529
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetCholesterol(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1530
    .line 1531
    .line 1532
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCopper()Ljava/lang/Double;

    .line 1533
    .line 1534
    .line 1535
    move-result-object v4

    .line 1536
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1537
    .line 1538
    .line 1539
    move-result-wide v4

    .line 1540
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1541
    .line 1542
    .line 1543
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1544
    .line 1545
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1546
    .line 1547
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetCopper(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1548
    .line 1549
    .line 1550
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIodine()Ljava/lang/Double;

    .line 1551
    .line 1552
    .line 1553
    move-result-object v4

    .line 1554
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1555
    .line 1556
    .line 1557
    move-result-wide v4

    .line 1558
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1559
    .line 1560
    .line 1561
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1562
    .line 1563
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1564
    .line 1565
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetIodine(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1566
    .line 1567
    .line 1568
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB12()Ljava/lang/Double;

    .line 1569
    .line 1570
    .line 1571
    move-result-object v4

    .line 1572
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1573
    .line 1574
    .line 1575
    move-result-wide v4

    .line 1576
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1577
    .line 1578
    .line 1579
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1580
    .line 1581
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1582
    .line 1583
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetVitaminB12(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1584
    .line 1585
    .line 1586
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getZinc()Ljava/lang/Double;

    .line 1587
    .line 1588
    .line 1589
    move-result-object v4

    .line 1590
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1591
    .line 1592
    .line 1593
    move-result-wide v4

    .line 1594
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1595
    .line 1596
    .line 1597
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1598
    .line 1599
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1600
    .line 1601
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetZinc(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1602
    .line 1603
    .line 1604
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getRiboflavin()Ljava/lang/Double;

    .line 1605
    .line 1606
    .line 1607
    move-result-object v4

    .line 1608
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1609
    .line 1610
    .line 1611
    move-result-wide v4

    .line 1612
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1613
    .line 1614
    .line 1615
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1616
    .line 1617
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1618
    .line 1619
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetRiboflavin(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1620
    .line 1621
    .line 1622
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergy()Ljava/lang/Double;

    .line 1623
    .line 1624
    .line 1625
    move-result-object v4

    .line 1626
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1627
    .line 1628
    .line 1629
    move-result-wide v4

    .line 1630
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1631
    .line 1632
    .line 1633
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1634
    .line 1635
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1636
    .line 1637
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetEnergy(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1638
    .line 1639
    .line 1640
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMolybdenum()Ljava/lang/Double;

    .line 1641
    .line 1642
    .line 1643
    move-result-object v4

    .line 1644
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1645
    .line 1646
    .line 1647
    move-result-wide v4

    .line 1648
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1649
    .line 1650
    .line 1651
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1652
    .line 1653
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1654
    .line 1655
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetMolybdenum(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1656
    .line 1657
    .line 1658
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPhosphorus()Ljava/lang/Double;

    .line 1659
    .line 1660
    .line 1661
    move-result-object v4

    .line 1662
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1663
    .line 1664
    .line 1665
    move-result-wide v4

    .line 1666
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1667
    .line 1668
    .line 1669
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1670
    .line 1671
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1672
    .line 1673
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetPhosphorus(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1674
    .line 1675
    .line 1676
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChromium()Ljava/lang/Double;

    .line 1677
    .line 1678
    .line 1679
    move-result-object v4

    .line 1680
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1681
    .line 1682
    .line 1683
    move-result-wide v4

    .line 1684
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1685
    .line 1686
    .line 1687
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1688
    .line 1689
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1690
    .line 1691
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetChromium(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1692
    .line 1693
    .line 1694
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalFat()Ljava/lang/Double;

    .line 1695
    .line 1696
    .line 1697
    move-result-object v4

    .line 1698
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1699
    .line 1700
    .line 1701
    move-result-wide v4

    .line 1702
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1703
    .line 1704
    .line 1705
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1706
    .line 1707
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1708
    .line 1709
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetTotalFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1710
    .line 1711
    .line 1712
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCalcium()Ljava/lang/Double;

    .line 1713
    .line 1714
    .line 1715
    move-result-object v4

    .line 1716
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1717
    .line 1718
    .line 1719
    move-result-wide v4

    .line 1720
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1721
    .line 1722
    .line 1723
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1724
    .line 1725
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1726
    .line 1727
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetCalcium(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1728
    .line 1729
    .line 1730
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminC()Ljava/lang/Double;

    .line 1731
    .line 1732
    .line 1733
    move-result-object v4

    .line 1734
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1735
    .line 1736
    .line 1737
    move-result-wide v4

    .line 1738
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1739
    .line 1740
    .line 1741
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1742
    .line 1743
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1744
    .line 1745
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetVitaminC(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1746
    .line 1747
    .line 1748
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminE()Ljava/lang/Double;

    .line 1749
    .line 1750
    .line 1751
    move-result-object v4

    .line 1752
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1753
    .line 1754
    .line 1755
    move-result-wide v4

    .line 1756
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1757
    .line 1758
    .line 1759
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1760
    .line 1761
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1762
    .line 1763
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetVitaminE(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1764
    .line 1765
    .line 1766
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getBiotin()Ljava/lang/Double;

    .line 1767
    .line 1768
    .line 1769
    move-result-object v4

    .line 1770
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1771
    .line 1772
    .line 1773
    move-result-wide v4

    .line 1774
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1775
    .line 1776
    .line 1777
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1778
    .line 1779
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1780
    .line 1781
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetBiotin(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1782
    .line 1783
    .line 1784
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminD()Ljava/lang/Double;

    .line 1785
    .line 1786
    .line 1787
    move-result-object v4

    .line 1788
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1789
    .line 1790
    .line 1791
    move-result-wide v4

    .line 1792
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1793
    .line 1794
    .line 1795
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1796
    .line 1797
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1798
    .line 1799
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetVitaminD(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1800
    .line 1801
    .line 1802
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getNiacin()Ljava/lang/Double;

    .line 1803
    .line 1804
    .line 1805
    move-result-object v4

    .line 1806
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1807
    .line 1808
    .line 1809
    move-result-wide v4

    .line 1810
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1811
    .line 1812
    .line 1813
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1814
    .line 1815
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1816
    .line 1817
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetNiacin(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1818
    .line 1819
    .line 1820
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMagnesium()Ljava/lang/Double;

    .line 1821
    .line 1822
    .line 1823
    move-result-object v4

    .line 1824
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1825
    .line 1826
    .line 1827
    move-result-wide v4

    .line 1828
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1829
    .line 1830
    .line 1831
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1832
    .line 1833
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1834
    .line 1835
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetMagnesium(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1836
    .line 1837
    .line 1838
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalCarbohydrate()Ljava/lang/Double;

    .line 1839
    .line 1840
    .line 1841
    move-result-object v4

    .line 1842
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1843
    .line 1844
    .line 1845
    move-result-wide v4

    .line 1846
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1847
    .line 1848
    .line 1849
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1850
    .line 1851
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1852
    .line 1853
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetTotalCarbohydrate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1854
    .line 1855
    .line 1856
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminK()Ljava/lang/Double;

    .line 1857
    .line 1858
    .line 1859
    move-result-object v4

    .line 1860
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1861
    .line 1862
    .line 1863
    move-result-wide v4

    .line 1864
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1865
    .line 1866
    .line 1867
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1868
    .line 1869
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1870
    .line 1871
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetVitaminK(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1872
    .line 1873
    .line 1874
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPolyunsaturatedFat()Ljava/lang/Double;

    .line 1875
    .line 1876
    .line 1877
    move-result-object v4

    .line 1878
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1879
    .line 1880
    .line 1881
    move-result-wide v4

    .line 1882
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1883
    .line 1884
    .line 1885
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1886
    .line 1887
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1888
    .line 1889
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetPolyunsaturatedFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1890
    .line 1891
    .line 1892
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSaturatedFat()Ljava/lang/Double;

    .line 1893
    .line 1894
    .line 1895
    move-result-object v4

    .line 1896
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1897
    .line 1898
    .line 1899
    move-result-wide v4

    .line 1900
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1901
    .line 1902
    .line 1903
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1904
    .line 1905
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1906
    .line 1907
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetSaturatedFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1908
    .line 1909
    .line 1910
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSodium()Ljava/lang/Double;

    .line 1911
    .line 1912
    .line 1913
    move-result-object v4

    .line 1914
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1915
    .line 1916
    .line 1917
    move-result-wide v4

    .line 1918
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1919
    .line 1920
    .line 1921
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1922
    .line 1923
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1924
    .line 1925
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetSodium(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1926
    .line 1927
    .line 1928
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolate()Ljava/lang/Double;

    .line 1929
    .line 1930
    .line 1931
    move-result-object v4

    .line 1932
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1933
    .line 1934
    .line 1935
    move-result-wide v4

    .line 1936
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1937
    .line 1938
    .line 1939
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1940
    .line 1941
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1942
    .line 1943
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetFolate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1944
    .line 1945
    .line 1946
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMonounsaturatedFat()Ljava/lang/Double;

    .line 1947
    .line 1948
    .line 1949
    move-result-object v4

    .line 1950
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1951
    .line 1952
    .line 1953
    move-result-wide v4

    .line 1954
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1955
    .line 1956
    .line 1957
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1958
    .line 1959
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1960
    .line 1961
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetMonounsaturatedFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1962
    .line 1963
    .line 1964
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPantothenicAcid()Ljava/lang/Double;

    .line 1965
    .line 1966
    .line 1967
    move-result-object v4

    .line 1968
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1969
    .line 1970
    .line 1971
    move-result-wide v4

    .line 1972
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1973
    .line 1974
    .line 1975
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1976
    .line 1977
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1978
    .line 1979
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetPantothenicAcid(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1980
    .line 1981
    .line 1982
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIron()Ljava/lang/Double;

    .line 1983
    .line 1984
    .line 1985
    move-result-object v4

    .line 1986
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 1987
    .line 1988
    .line 1989
    move-result-wide v4

    .line 1990
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1991
    .line 1992
    .line 1993
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 1994
    .line 1995
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 1996
    .line 1997
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetIron(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 1998
    .line 1999
    .line 2000
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminA()Ljava/lang/Double;

    .line 2001
    .line 2002
    .line 2003
    move-result-object v4

    .line 2004
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 2005
    .line 2006
    .line 2007
    move-result-wide v4

    .line 2008
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2009
    .line 2010
    .line 2011
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2012
    .line 2013
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 2014
    .line 2015
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetVitaminA(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 2016
    .line 2017
    .line 2018
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolicAcid()Ljava/lang/Double;

    .line 2019
    .line 2020
    .line 2021
    move-result-object v4

    .line 2022
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 2023
    .line 2024
    .line 2025
    move-result-wide v4

    .line 2026
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2027
    .line 2028
    .line 2029
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2030
    .line 2031
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 2032
    .line 2033
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetFolicAcid(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 2034
    .line 2035
    .line 2036
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSugar()Ljava/lang/Double;

    .line 2037
    .line 2038
    .line 2039
    move-result-object v4

    .line 2040
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 2041
    .line 2042
    .line 2043
    move-result-wide v4

    .line 2044
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2045
    .line 2046
    .line 2047
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2048
    .line 2049
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 2050
    .line 2051
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetSugar(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;D)V

    .line 2052
    .line 2053
    .line 2054
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMealName()Ljava/lang/String;

    .line 2055
    .line 2056
    .line 2057
    move-result-object v4

    .line 2058
    if-eqz v4, :cond_819

    .line 2059
    .line 2060
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMealName()Ljava/lang/String;

    .line 2061
    .line 2062
    .line 2063
    move-result-object p1

    .line 2064
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2065
    .line 2066
    .line 2067
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2068
    .line 2069
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 2070
    .line 2071
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->-$$Nest$msetMealName(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;Ljava/lang/String;)V

    .line 2072
    .line 2073
    .line 2074
    :cond_819
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2075
    .line 2076
    .line 2077
    move-result-object p1

    .line 2078
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 2079
    .line 2080
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2081
    .line 2082
    .line 2083
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2084
    .line 2085
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2086
    .line 2087
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetNutrition(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;)V

    .line 2088
    .line 2089
    .line 2090
    goto/16 :goto_b0e

    .line 2091
    .line 2092
    :cond_82b
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 2093
    .line 2094
    if-eqz v3, :cond_8ac

    .line 2095
    .line 2096
    check-cast p1, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 2097
    .line 2098
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession$Builder;

    .line 2099
    .line 2100
    .line 2101
    move-result-object v3

    .line 2102
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getExerciseType()I

    .line 2103
    .line 2104
    .line 2105
    move-result v4

    .line 2106
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2107
    .line 2108
    .line 2109
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2110
    .line 2111
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 2112
    .line 2113
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->-$$Nest$msetExerciseType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;I)V

    .line 2114
    .line 2115
    .line 2116
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getHasExplicitTime()Z

    .line 2117
    .line 2118
    .line 2119
    move-result v4

    .line 2120
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2121
    .line 2122
    .line 2123
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2124
    .line 2125
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 2126
    .line 2127
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->-$$Nest$msetHasExplicitTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;Z)V

    .line 2128
    .line 2129
    .line 2130
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getExerciseBlocks()Ljava/util/List;

    .line 2131
    .line 2132
    .line 2133
    move-result-object v4

    .line 2134
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 2135
    .line 2136
    .line 2137
    move-result-object v4

    .line 2138
    new-instance v5, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 2139
    .line 2140
    const/16 v6, 0x9

    .line 2141
    .line 2142
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 2143
    .line 2144
    .line 2145
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 2146
    .line 2147
    .line 2148
    move-result-object v4

    .line 2149
    invoke-interface {v4}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 2150
    .line 2151
    .line 2152
    move-result-object v4

    .line 2153
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2154
    .line 2155
    .line 2156
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2157
    .line 2158
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 2159
    .line 2160
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->-$$Nest$maddAllExerciseBlock(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;Ljava/lang/Iterable;)V

    .line 2161
    .line 2162
    .line 2163
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 2164
    .line 2165
    .line 2166
    move-result-object v4

    .line 2167
    if-eqz v4, :cond_886

    .line 2168
    .line 2169
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 2170
    .line 2171
    .line 2172
    move-result-object v4

    .line 2173
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2174
    .line 2175
    .line 2176
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2177
    .line 2178
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 2179
    .line 2180
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->-$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;Ljava/lang/String;)V

    .line 2181
    .line 2182
    .line 2183
    :cond_886
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 2184
    .line 2185
    .line 2186
    move-result-object v4

    .line 2187
    if-eqz v4, :cond_89a

    .line 2188
    .line 2189
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 2190
    .line 2191
    .line 2192
    move-result-object p1

    .line 2193
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2194
    .line 2195
    .line 2196
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2197
    .line 2198
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 2199
    .line 2200
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->-$$Nest$msetTitle(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;Ljava/lang/String;)V

    .line 2201
    .line 2202
    .line 2203
    :cond_89a
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2204
    .line 2205
    .line 2206
    move-result-object p1

    .line 2207
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 2208
    .line 2209
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2210
    .line 2211
    .line 2212
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2213
    .line 2214
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2215
    .line 2216
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetPlannedExerciseSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;)V

    .line 2217
    .line 2218
    .line 2219
    goto/16 :goto_b0e

    .line 2220
    .line 2221
    :cond_8ac
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/PowerRecordInternal;

    .line 2222
    .line 2223
    if-eqz v3, :cond_8e9

    .line 2224
    .line 2225
    check-cast p1, Landroid/health/connect/internal/datatypes/PowerRecordInternal;

    .line 2226
    .line 2227
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;->getSamples()Ljava/util/Set;

    .line 2228
    .line 2229
    .line 2230
    move-result-object p1

    .line 2231
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 2232
    .line 2233
    .line 2234
    move-result-object p1

    .line 2235
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 2236
    .line 2237
    const/16 v4, 0x19

    .line 2238
    .line 2239
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 2240
    .line 2241
    .line 2242
    invoke-interface {p1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 2243
    .line 2244
    .line 2245
    move-result-object p1

    .line 2246
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 2247
    .line 2248
    .line 2249
    move-result-object p1

    .line 2250
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power$Builder;

    .line 2251
    .line 2252
    .line 2253
    move-result-object v3

    .line 2254
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2255
    .line 2256
    .line 2257
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2258
    .line 2259
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;

    .line 2260
    .line 2261
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;->-$$Nest$maddAllSample(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;Ljava/lang/Iterable;)V

    .line 2262
    .line 2263
    .line 2264
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2265
    .line 2266
    .line 2267
    move-result-object p1

    .line 2268
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;

    .line 2269
    .line 2270
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2271
    .line 2272
    .line 2273
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2274
    .line 2275
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2276
    .line 2277
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetPower(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;)V

    .line 2278
    .line 2279
    .line 2280
    goto/16 :goto_b0e

    .line 2281
    .line 2282
    :cond_8e9
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 2283
    .line 2284
    if-eqz v3, :cond_946

    .line 2285
    .line 2286
    check-cast p1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 2287
    .line 2288
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getSamples()Ljava/util/Set;

    .line 2289
    .line 2290
    .line 2291
    move-result-object v3

    .line 2292
    invoke-interface {v3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 2293
    .line 2294
    .line 2295
    move-result-object v3

    .line 2296
    new-instance v4, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 2297
    .line 2298
    const/16 v5, 0xc

    .line 2299
    .line 2300
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 2301
    .line 2302
    .line 2303
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 2304
    .line 2305
    .line 2306
    move-result-object v3

    .line 2307
    invoke-interface {v3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 2308
    .line 2309
    .line 2310
    move-result-object v3

    .line 2311
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature$Builder;

    .line 2312
    .line 2313
    .line 2314
    move-result-object v4

    .line 2315
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getMeasurementLocation()I

    .line 2316
    .line 2317
    .line 2318
    move-result v5

    .line 2319
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2320
    .line 2321
    .line 2322
    iget-object v6, v4, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2323
    .line 2324
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 2325
    .line 2326
    invoke-static {v6, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->-$$Nest$msetMeasurementLocation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;I)V

    .line 2327
    .line 2328
    .line 2329
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->getBaseline()Landroid/health/connect/datatypes/units/Temperature;

    .line 2330
    .line 2331
    .line 2332
    move-result-object p1

    .line 2333
    invoke-virtual {p1}, Landroid/health/connect/datatypes/units/Temperature;->getInCelsius()D

    .line 2334
    .line 2335
    .line 2336
    move-result-wide v5

    .line 2337
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2338
    .line 2339
    .line 2340
    iget-object p1, v4, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2341
    .line 2342
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 2343
    .line 2344
    invoke-static {p1, v5, v6}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->-$$Nest$msetBaseline(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;D)V

    .line 2345
    .line 2346
    .line 2347
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2348
    .line 2349
    .line 2350
    iget-object p1, v4, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2351
    .line 2352
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 2353
    .line 2354
    invoke-static {p1, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->-$$Nest$maddAllSample(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;Ljava/lang/Iterable;)V

    .line 2355
    .line 2356
    .line 2357
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2358
    .line 2359
    .line 2360
    move-result-object p1

    .line 2361
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 2362
    .line 2363
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2364
    .line 2365
    .line 2366
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2367
    .line 2368
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2369
    .line 2370
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetSkinTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;)V

    .line 2371
    .line 2372
    .line 2373
    goto/16 :goto_b0e

    .line 2374
    .line 2375
    :cond_946
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 2376
    .line 2377
    if-eqz v3, :cond_9b0

    .line 2378
    .line 2379
    check-cast p1, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 2380
    .line 2381
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession$Builder;

    .line 2382
    .line 2383
    .line 2384
    move-result-object v3

    .line 2385
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 2386
    .line 2387
    .line 2388
    move-result-object v4

    .line 2389
    if-eqz v4, :cond_964

    .line 2390
    .line 2391
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 2392
    .line 2393
    .line 2394
    move-result-object v4

    .line 2395
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2396
    .line 2397
    .line 2398
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2399
    .line 2400
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 2401
    .line 2402
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->-$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;Ljava/lang/String;)V

    .line 2403
    .line 2404
    .line 2405
    :cond_964
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 2406
    .line 2407
    .line 2408
    move-result-object v4

    .line 2409
    if-eqz v4, :cond_978

    .line 2410
    .line 2411
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 2412
    .line 2413
    .line 2414
    move-result-object v4

    .line 2415
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2416
    .line 2417
    .line 2418
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2419
    .line 2420
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 2421
    .line 2422
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->-$$Nest$msetTitle(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;Ljava/lang/String;)V

    .line 2423
    .line 2424
    .line 2425
    :cond_978
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getSleepStages()Ljava/util/List;

    .line 2426
    .line 2427
    .line 2428
    move-result-object v4

    .line 2429
    if-eqz v4, :cond_99e

    .line 2430
    .line 2431
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->getSleepStages()Ljava/util/List;

    .line 2432
    .line 2433
    .line 2434
    move-result-object p1

    .line 2435
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 2436
    .line 2437
    .line 2438
    move-result-object p1

    .line 2439
    new-instance v4, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 2440
    .line 2441
    const/4 v5, 0x5

    .line 2442
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 2443
    .line 2444
    .line 2445
    invoke-interface {p1, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 2446
    .line 2447
    .line 2448
    move-result-object p1

    .line 2449
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 2450
    .line 2451
    .line 2452
    move-result-object p1

    .line 2453
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2454
    .line 2455
    .line 2456
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2457
    .line 2458
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 2459
    .line 2460
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->-$$Nest$maddAllStage(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;Ljava/lang/Iterable;)V

    .line 2461
    .line 2462
    .line 2463
    :cond_99e
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2464
    .line 2465
    .line 2466
    move-result-object p1

    .line 2467
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 2468
    .line 2469
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2470
    .line 2471
    .line 2472
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2473
    .line 2474
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2475
    .line 2476
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetSleepSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;)V

    .line 2477
    .line 2478
    .line 2479
    goto/16 :goto_b0e

    .line 2480
    .line 2481
    :cond_9b0
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/SpeedRecordInternal;

    .line 2482
    .line 2483
    if-eqz v3, :cond_9ed

    .line 2484
    .line 2485
    check-cast p1, Landroid/health/connect/internal/datatypes/SpeedRecordInternal;

    .line 2486
    .line 2487
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SpeedRecordInternal;->getSamples()Ljava/util/Set;

    .line 2488
    .line 2489
    .line 2490
    move-result-object p1

    .line 2491
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 2492
    .line 2493
    .line 2494
    move-result-object p1

    .line 2495
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 2496
    .line 2497
    const/16 v4, 0x16

    .line 2498
    .line 2499
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 2500
    .line 2501
    .line 2502
    invoke-interface {p1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 2503
    .line 2504
    .line 2505
    move-result-object p1

    .line 2506
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 2507
    .line 2508
    .line 2509
    move-result-object p1

    .line 2510
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed$Builder;

    .line 2511
    .line 2512
    .line 2513
    move-result-object v3

    .line 2514
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2515
    .line 2516
    .line 2517
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2518
    .line 2519
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;

    .line 2520
    .line 2521
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;->-$$Nest$maddAllSample(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;Ljava/lang/Iterable;)V

    .line 2522
    .line 2523
    .line 2524
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2525
    .line 2526
    .line 2527
    move-result-object p1

    .line 2528
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;

    .line 2529
    .line 2530
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2531
    .line 2532
    .line 2533
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2534
    .line 2535
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2536
    .line 2537
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetSpeed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;)V

    .line 2538
    .line 2539
    .line 2540
    goto/16 :goto_b0e

    .line 2541
    .line 2542
    :cond_9ed
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/StepsRecordInternal;

    .line 2543
    .line 2544
    if-eqz v3, :cond_a17

    .line 2545
    .line 2546
    check-cast p1, Landroid/health/connect/internal/datatypes/StepsRecordInternal;

    .line 2547
    .line 2548
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps$Builder;

    .line 2549
    .line 2550
    .line 2551
    move-result-object v3

    .line 2552
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->getCount()I

    .line 2553
    .line 2554
    .line 2555
    move-result p1

    .line 2556
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2557
    .line 2558
    .line 2559
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2560
    .line 2561
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;

    .line 2562
    .line 2563
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;->-$$Nest$msetCount(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;I)V

    .line 2564
    .line 2565
    .line 2566
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2567
    .line 2568
    .line 2569
    move-result-object p1

    .line 2570
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;

    .line 2571
    .line 2572
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2573
    .line 2574
    .line 2575
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2576
    .line 2577
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2578
    .line 2579
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetSteps(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;)V

    .line 2580
    .line 2581
    .line 2582
    goto/16 :goto_b0e

    .line 2583
    .line 2584
    :cond_a17
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal;

    .line 2585
    .line 2586
    if-eqz v3, :cond_a54

    .line 2587
    .line 2588
    check-cast p1, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal;

    .line 2589
    .line 2590
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal;->getSamples()Ljava/util/Set;

    .line 2591
    .line 2592
    .line 2593
    move-result-object p1

    .line 2594
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 2595
    .line 2596
    .line 2597
    move-result-object p1

    .line 2598
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 2599
    .line 2600
    const/16 v4, 0xa

    .line 2601
    .line 2602
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 2603
    .line 2604
    .line 2605
    invoke-interface {p1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 2606
    .line 2607
    .line 2608
    move-result-object p1

    .line 2609
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 2610
    .line 2611
    .line 2612
    move-result-object p1

    .line 2613
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence$Builder;

    .line 2614
    .line 2615
    .line 2616
    move-result-object v3

    .line 2617
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2618
    .line 2619
    .line 2620
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2621
    .line 2622
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;

    .line 2623
    .line 2624
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;->-$$Nest$maddAllSample(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;Ljava/lang/Iterable;)V

    .line 2625
    .line 2626
    .line 2627
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2628
    .line 2629
    .line 2630
    move-result-object p1

    .line 2631
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;

    .line 2632
    .line 2633
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2634
    .line 2635
    .line 2636
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2637
    .line 2638
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2639
    .line 2640
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetStepsCadence(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;)V

    .line 2641
    .line 2642
    .line 2643
    goto/16 :goto_b0e

    .line 2644
    .line 2645
    :cond_a54
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 2646
    .line 2647
    if-eqz v3, :cond_a7e

    .line 2648
    .line 2649
    check-cast p1, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 2650
    .line 2651
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned$Builder;

    .line 2652
    .line 2653
    .line 2654
    move-result-object v3

    .line 2655
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->getEnergy()D

    .line 2656
    .line 2657
    .line 2658
    move-result-wide v4

    .line 2659
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2660
    .line 2661
    .line 2662
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2663
    .line 2664
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;

    .line 2665
    .line 2666
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;->-$$Nest$msetEnergy(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;D)V

    .line 2667
    .line 2668
    .line 2669
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2670
    .line 2671
    .line 2672
    move-result-object p1

    .line 2673
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;

    .line 2674
    .line 2675
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2676
    .line 2677
    .line 2678
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2679
    .line 2680
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2681
    .line 2682
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetTotalCaloriesBurned(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;)V

    .line 2683
    .line 2684
    .line 2685
    goto/16 :goto_b0e

    .line 2686
    .line 2687
    :cond_a7e
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;

    .line 2688
    .line 2689
    if-eqz v3, :cond_aa8

    .line 2690
    .line 2691
    check-cast p1, Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;

    .line 2692
    .line 2693
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes$Builder;

    .line 2694
    .line 2695
    .line 2696
    move-result-object v3

    .line 2697
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;->getCount()J

    .line 2698
    .line 2699
    .line 2700
    move-result-wide v4

    .line 2701
    long-to-int p1, v4

    .line 2702
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2703
    .line 2704
    .line 2705
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2706
    .line 2707
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;

    .line 2708
    .line 2709
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;->-$$Nest$msetCount(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;I)V

    .line 2710
    .line 2711
    .line 2712
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2713
    .line 2714
    .line 2715
    move-result-object p1

    .line 2716
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;

    .line 2717
    .line 2718
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2719
    .line 2720
    .line 2721
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2722
    .line 2723
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2724
    .line 2725
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetWheelchairPushes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;)V

    .line 2726
    .line 2727
    .line 2728
    goto :goto_b0e

    .line 2729
    :cond_aa8
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 2730
    .line 2731
    if-eqz v3, :cond_b20

    .line 2732
    .line 2733
    check-cast p1, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 2734
    .line 2735
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms$Builder;

    .line 2736
    .line 2737
    .line 2738
    move-result-object v3

    .line 2739
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getSymptomType()I

    .line 2740
    .line 2741
    .line 2742
    move-result v4

    .line 2743
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2744
    .line 2745
    .line 2746
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2747
    .line 2748
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 2749
    .line 2750
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->-$$Nest$msetSymptomType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;I)V

    .line 2751
    .line 2752
    .line 2753
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getSeverity()I

    .line 2754
    .line 2755
    .line 2756
    move-result v4

    .line 2757
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2758
    .line 2759
    .line 2760
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2761
    .line 2762
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 2763
    .line 2764
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->-$$Nest$msetSeverity(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;I)V

    .line 2765
    .line 2766
    .line 2767
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getCount()I

    .line 2768
    .line 2769
    .line 2770
    move-result v4

    .line 2771
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2772
    .line 2773
    .line 2774
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2775
    .line 2776
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 2777
    .line 2778
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->-$$Nest$msetCount(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;I)V

    .line 2779
    .line 2780
    .line 2781
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getTemporalType()I

    .line 2782
    .line 2783
    .line 2784
    move-result v4

    .line 2785
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2786
    .line 2787
    .line 2788
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2789
    .line 2790
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 2791
    .line 2792
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->-$$Nest$msetTemporalType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;I)V

    .line 2793
    .line 2794
    .line 2795
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getNotes()Ljava/lang/String;

    .line 2796
    .line 2797
    .line 2798
    move-result-object v4

    .line 2799
    if-eqz v4, :cond_afe

    .line 2800
    .line 2801
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getNotes()Ljava/lang/String;

    .line 2802
    .line 2803
    .line 2804
    move-result-object p1

    .line 2805
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2806
    .line 2807
    .line 2808
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2809
    .line 2810
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 2811
    .line 2812
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->-$$Nest$msetNotes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;Ljava/lang/String;)V

    .line 2813
    .line 2814
    .line 2815
    :cond_afe
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2816
    .line 2817
    .line 2818
    move-result-object p1

    .line 2819
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 2820
    .line 2821
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2822
    .line 2823
    .line 2824
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2825
    .line 2826
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2827
    .line 2828
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->-$$Nest$msetSymptoms(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;)V

    .line 2829
    .line 2830
    .line 2831
    :goto_b0e
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2832
    .line 2833
    .line 2834
    move-result-object p1

    .line 2835
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2836
    .line 2837
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2838
    .line 2839
    .line 2840
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2841
    .line 2842
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 2843
    .line 2844
    invoke-static {v2, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetIntervalRecord(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;)V

    .line 2845
    .line 2846
    .line 2847
    goto/16 :goto_f4d

    .line 2848
    .line 2849
    :cond_b20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2850
    .line 2851
    .line 2852
    move-result-object p0

    .line 2853
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 2854
    .line 2855
    .line 2856
    move-result-object p0

    .line 2857
    const-string p1, "Unknown interval record type "

    .line 2858
    .line 2859
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 2860
    .line 2861
    .line 2862
    move-result-object p0

    .line 2863
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 2864
    .line 2865
    .line 2866
    const/4 p0, 0x0

    .line 2867
    return-object p0

    .line 2868
    :cond_b33
    instance-of v2, p1, Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 2869
    .line 2870
    if-eqz v2, :cond_f7f

    .line 2871
    .line 2872
    check-cast p1, Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 2873
    .line 2874
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$Builder;

    .line 2875
    .line 2876
    .line 2877
    move-result-object v2

    .line 2878
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;->getTimeInMillis()J

    .line 2879
    .line 2880
    .line 2881
    move-result-wide v3

    .line 2882
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2883
    .line 2884
    .line 2885
    iget-object v5, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2886
    .line 2887
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 2888
    .line 2889
    invoke-static {v5, v3, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;J)V

    .line 2890
    .line 2891
    .line 2892
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;->getZoneOffsetInSeconds()I

    .line 2893
    .line 2894
    .line 2895
    move-result v3

    .line 2896
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2897
    .line 2898
    .line 2899
    iget-object v4, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2900
    .line 2901
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 2902
    .line 2903
    invoke-static {v4, v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetZoneOffset(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;I)V

    .line 2904
    .line 2905
    .line 2906
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;

    .line 2907
    .line 2908
    if-eqz v3, :cond_b91

    .line 2909
    .line 2910
    check-cast p1, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;

    .line 2911
    .line 2912
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature$Builder;

    .line 2913
    .line 2914
    .line 2915
    move-result-object v3

    .line 2916
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;->getMeasurementLocation()I

    .line 2917
    .line 2918
    .line 2919
    move-result v4

    .line 2920
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2921
    .line 2922
    .line 2923
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2924
    .line 2925
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;

    .line 2926
    .line 2927
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;->-$$Nest$msetMeasurementLocation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;I)V

    .line 2928
    .line 2929
    .line 2930
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;->getTemperature()D

    .line 2931
    .line 2932
    .line 2933
    move-result-wide v4

    .line 2934
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2935
    .line 2936
    .line 2937
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2938
    .line 2939
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;

    .line 2940
    .line 2941
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;->-$$Nest$msetTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;D)V

    .line 2942
    .line 2943
    .line 2944
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2945
    .line 2946
    .line 2947
    move-result-object p1

    .line 2948
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;

    .line 2949
    .line 2950
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2951
    .line 2952
    .line 2953
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2954
    .line 2955
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 2956
    .line 2957
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBasalBodyTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;)V

    .line 2958
    .line 2959
    .line 2960
    goto/16 :goto_f3d

    .line 2961
    .line 2962
    :cond_b91
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 2963
    .line 2964
    if-eqz v3, :cond_bbb

    .line 2965
    .line 2966
    check-cast p1, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 2967
    .line 2968
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate$Builder;

    .line 2969
    .line 2970
    .line 2971
    move-result-object v3

    .line 2972
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;->getBasalMetabolicRate()D

    .line 2973
    .line 2974
    .line 2975
    move-result-wide v4

    .line 2976
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2977
    .line 2978
    .line 2979
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2980
    .line 2981
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;

    .line 2982
    .line 2983
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;->-$$Nest$msetBasalMetabolicRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;D)V

    .line 2984
    .line 2985
    .line 2986
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2987
    .line 2988
    .line 2989
    move-result-object p1

    .line 2990
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;

    .line 2991
    .line 2992
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2993
    .line 2994
    .line 2995
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 2996
    .line 2997
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 2998
    .line 2999
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBasalMetabolicRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;)V

    .line 3000
    .line 3001
    .line 3002
    goto/16 :goto_f3d

    .line 3003
    .line 3004
    :cond_bbb
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 3005
    .line 3006
    if-eqz v3, :cond_c0f

    .line 3007
    .line 3008
    check-cast p1, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 3009
    .line 3010
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose$Builder;

    .line 3011
    .line 3012
    .line 3013
    move-result-object v3

    .line 3014
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->getSpecimenSource()I

    .line 3015
    .line 3016
    .line 3017
    move-result v4

    .line 3018
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3019
    .line 3020
    .line 3021
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3022
    .line 3023
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 3024
    .line 3025
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->-$$Nest$msetSpecimenSource(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;I)V

    .line 3026
    .line 3027
    .line 3028
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->getLevel()D

    .line 3029
    .line 3030
    .line 3031
    move-result-wide v4

    .line 3032
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3033
    .line 3034
    .line 3035
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3036
    .line 3037
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 3038
    .line 3039
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->-$$Nest$msetLevel(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;D)V

    .line 3040
    .line 3041
    .line 3042
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->getRelationToMeal()I

    .line 3043
    .line 3044
    .line 3045
    move-result v4

    .line 3046
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3047
    .line 3048
    .line 3049
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3050
    .line 3051
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 3052
    .line 3053
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->-$$Nest$msetRelationToMeal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;I)V

    .line 3054
    .line 3055
    .line 3056
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->getMealType()I

    .line 3057
    .line 3058
    .line 3059
    move-result p1

    .line 3060
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3061
    .line 3062
    .line 3063
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3064
    .line 3065
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 3066
    .line 3067
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->-$$Nest$msetMealType(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;I)V

    .line 3068
    .line 3069
    .line 3070
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3071
    .line 3072
    .line 3073
    move-result-object p1

    .line 3074
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 3075
    .line 3076
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3077
    .line 3078
    .line 3079
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3080
    .line 3081
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3082
    .line 3083
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBloodGlucose(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;)V

    .line 3084
    .line 3085
    .line 3086
    goto/16 :goto_f3d

    .line 3087
    .line 3088
    :cond_c0f
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 3089
    .line 3090
    if-eqz v3, :cond_c63

    .line 3091
    .line 3092
    check-cast p1, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 3093
    .line 3094
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure$Builder;

    .line 3095
    .line 3096
    .line 3097
    move-result-object v3

    .line 3098
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->getMeasurementLocation()I

    .line 3099
    .line 3100
    .line 3101
    move-result v4

    .line 3102
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3103
    .line 3104
    .line 3105
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3106
    .line 3107
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 3108
    .line 3109
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->-$$Nest$msetMeasurementLocation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;I)V

    .line 3110
    .line 3111
    .line 3112
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->getSystolic()D

    .line 3113
    .line 3114
    .line 3115
    move-result-wide v4

    .line 3116
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3117
    .line 3118
    .line 3119
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3120
    .line 3121
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 3122
    .line 3123
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->-$$Nest$msetSystolic(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;D)V

    .line 3124
    .line 3125
    .line 3126
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->getDiastolic()D

    .line 3127
    .line 3128
    .line 3129
    move-result-wide v4

    .line 3130
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3131
    .line 3132
    .line 3133
    iget-object v6, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3134
    .line 3135
    check-cast v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 3136
    .line 3137
    invoke-static {v6, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->-$$Nest$msetDiastolic(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;D)V

    .line 3138
    .line 3139
    .line 3140
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->getBodyPosition()I

    .line 3141
    .line 3142
    .line 3143
    move-result p1

    .line 3144
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3145
    .line 3146
    .line 3147
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3148
    .line 3149
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 3150
    .line 3151
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->-$$Nest$msetBodyPosition(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;I)V

    .line 3152
    .line 3153
    .line 3154
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3155
    .line 3156
    .line 3157
    move-result-object p1

    .line 3158
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 3159
    .line 3160
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3161
    .line 3162
    .line 3163
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3164
    .line 3165
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3166
    .line 3167
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBloodPressure(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;)V

    .line 3168
    .line 3169
    .line 3170
    goto/16 :goto_f3d

    .line 3171
    .line 3172
    :cond_c63
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BodyFatRecordInternal;

    .line 3173
    .line 3174
    if-eqz v3, :cond_c8d

    .line 3175
    .line 3176
    check-cast p1, Landroid/health/connect/internal/datatypes/BodyFatRecordInternal;

    .line 3177
    .line 3178
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat$Builder;

    .line 3179
    .line 3180
    .line 3181
    move-result-object v3

    .line 3182
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BodyFatRecordInternal;->getPercentage()D

    .line 3183
    .line 3184
    .line 3185
    move-result-wide v4

    .line 3186
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3187
    .line 3188
    .line 3189
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3190
    .line 3191
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;

    .line 3192
    .line 3193
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;->-$$Nest$msetPercentage(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;D)V

    .line 3194
    .line 3195
    .line 3196
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3197
    .line 3198
    .line 3199
    move-result-object p1

    .line 3200
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;

    .line 3201
    .line 3202
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3203
    .line 3204
    .line 3205
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3206
    .line 3207
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3208
    .line 3209
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBodyFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;)V

    .line 3210
    .line 3211
    .line 3212
    goto/16 :goto_f3d

    .line 3213
    .line 3214
    :cond_c8d
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;

    .line 3215
    .line 3216
    if-eqz v3, :cond_cc5

    .line 3217
    .line 3218
    check-cast p1, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;

    .line 3219
    .line 3220
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature$Builder;

    .line 3221
    .line 3222
    .line 3223
    move-result-object v3

    .line 3224
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;->getMeasurementLocation()I

    .line 3225
    .line 3226
    .line 3227
    move-result v4

    .line 3228
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3229
    .line 3230
    .line 3231
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3232
    .line 3233
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;

    .line 3234
    .line 3235
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;->-$$Nest$msetMeasurementLocation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;I)V

    .line 3236
    .line 3237
    .line 3238
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;->getTemperature()D

    .line 3239
    .line 3240
    .line 3241
    move-result-wide v4

    .line 3242
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3243
    .line 3244
    .line 3245
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3246
    .line 3247
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;

    .line 3248
    .line 3249
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;->-$$Nest$msetTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;D)V

    .line 3250
    .line 3251
    .line 3252
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3253
    .line 3254
    .line 3255
    move-result-object p1

    .line 3256
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;

    .line 3257
    .line 3258
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3259
    .line 3260
    .line 3261
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3262
    .line 3263
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3264
    .line 3265
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBodyTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;)V

    .line 3266
    .line 3267
    .line 3268
    goto/16 :goto_f3d

    .line 3269
    .line 3270
    :cond_cc5
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BodyWaterMassRecordInternal;

    .line 3271
    .line 3272
    if-eqz v3, :cond_cef

    .line 3273
    .line 3274
    check-cast p1, Landroid/health/connect/internal/datatypes/BodyWaterMassRecordInternal;

    .line 3275
    .line 3276
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass$Builder;

    .line 3277
    .line 3278
    .line 3279
    move-result-object v3

    .line 3280
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BodyWaterMassRecordInternal;->getBodyWaterMass()D

    .line 3281
    .line 3282
    .line 3283
    move-result-wide v4

    .line 3284
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3285
    .line 3286
    .line 3287
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3288
    .line 3289
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;

    .line 3290
    .line 3291
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;->-$$Nest$msetBodyWaterMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;D)V

    .line 3292
    .line 3293
    .line 3294
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3295
    .line 3296
    .line 3297
    move-result-object p1

    .line 3298
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;

    .line 3299
    .line 3300
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3301
    .line 3302
    .line 3303
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3304
    .line 3305
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3306
    .line 3307
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBodyWaterMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;)V

    .line 3308
    .line 3309
    .line 3310
    goto/16 :goto_f3d

    .line 3311
    .line 3312
    :cond_cef
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/BoneMassRecordInternal;

    .line 3313
    .line 3314
    if-eqz v3, :cond_d19

    .line 3315
    .line 3316
    check-cast p1, Landroid/health/connect/internal/datatypes/BoneMassRecordInternal;

    .line 3317
    .line 3318
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass$Builder;

    .line 3319
    .line 3320
    .line 3321
    move-result-object v3

    .line 3322
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/BoneMassRecordInternal;->getMass()D

    .line 3323
    .line 3324
    .line 3325
    move-result-wide v4

    .line 3326
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3327
    .line 3328
    .line 3329
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3330
    .line 3331
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;

    .line 3332
    .line 3333
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;->-$$Nest$msetMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;D)V

    .line 3334
    .line 3335
    .line 3336
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3337
    .line 3338
    .line 3339
    move-result-object p1

    .line 3340
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;

    .line 3341
    .line 3342
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3343
    .line 3344
    .line 3345
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3346
    .line 3347
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3348
    .line 3349
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetBoneMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;)V

    .line 3350
    .line 3351
    .line 3352
    goto/16 :goto_f3d

    .line 3353
    .line 3354
    :cond_d19
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;

    .line 3355
    .line 3356
    if-eqz v3, :cond_d51

    .line 3357
    .line 3358
    check-cast p1, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;

    .line 3359
    .line 3360
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus$Builder;

    .line 3361
    .line 3362
    .line 3363
    move-result-object v3

    .line 3364
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;->getSensation()I

    .line 3365
    .line 3366
    .line 3367
    move-result v4

    .line 3368
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3369
    .line 3370
    .line 3371
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3372
    .line 3373
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;

    .line 3374
    .line 3375
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;->-$$Nest$msetSensation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;I)V

    .line 3376
    .line 3377
    .line 3378
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;->getAppearance()I

    .line 3379
    .line 3380
    .line 3381
    move-result p1

    .line 3382
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3383
    .line 3384
    .line 3385
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3386
    .line 3387
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;

    .line 3388
    .line 3389
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;->-$$Nest$msetAppearance(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;I)V

    .line 3390
    .line 3391
    .line 3392
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3393
    .line 3394
    .line 3395
    move-result-object p1

    .line 3396
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;

    .line 3397
    .line 3398
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3399
    .line 3400
    .line 3401
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3402
    .line 3403
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3404
    .line 3405
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetCervicalMucus(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;)V

    .line 3406
    .line 3407
    .line 3408
    goto/16 :goto_f3d

    .line 3409
    .line 3410
    :cond_d51
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    .line 3411
    .line 3412
    if-eqz v3, :cond_d7b

    .line 3413
    .line 3414
    check-cast p1, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    .line 3415
    .line 3416
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd$Builder;

    .line 3417
    .line 3418
    .line 3419
    move-result-object v3

    .line 3420
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->getHeartRateVariabilityMillis()D

    .line 3421
    .line 3422
    .line 3423
    move-result-wide v4

    .line 3424
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3425
    .line 3426
    .line 3427
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3428
    .line 3429
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;

    .line 3430
    .line 3431
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;->-$$Nest$msetHeartRateVariabilityMillis(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;D)V

    .line 3432
    .line 3433
    .line 3434
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3435
    .line 3436
    .line 3437
    move-result-object p1

    .line 3438
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;

    .line 3439
    .line 3440
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3441
    .line 3442
    .line 3443
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3444
    .line 3445
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3446
    .line 3447
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetHeartRateVariabilityRmssd(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;)V

    .line 3448
    .line 3449
    .line 3450
    goto/16 :goto_f3d

    .line 3451
    .line 3452
    :cond_d7b
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/HeightRecordInternal;

    .line 3453
    .line 3454
    if-eqz v3, :cond_da5

    .line 3455
    .line 3456
    check-cast p1, Landroid/health/connect/internal/datatypes/HeightRecordInternal;

    .line 3457
    .line 3458
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height$Builder;

    .line 3459
    .line 3460
    .line 3461
    move-result-object v3

    .line 3462
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/HeightRecordInternal;->getHeight()D

    .line 3463
    .line 3464
    .line 3465
    move-result-wide v4

    .line 3466
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3467
    .line 3468
    .line 3469
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3470
    .line 3471
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;

    .line 3472
    .line 3473
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;->-$$Nest$msetHeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;D)V

    .line 3474
    .line 3475
    .line 3476
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3477
    .line 3478
    .line 3479
    move-result-object p1

    .line 3480
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;

    .line 3481
    .line 3482
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3483
    .line 3484
    .line 3485
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3486
    .line 3487
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3488
    .line 3489
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetHeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;)V

    .line 3490
    .line 3491
    .line 3492
    goto/16 :goto_f3d

    .line 3493
    .line 3494
    :cond_da5
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/IntermenstrualBleedingRecordInternal;

    .line 3495
    .line 3496
    if-eqz v3, :cond_db9

    .line 3497
    .line 3498
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntermenstrualBleeding;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntermenstrualBleeding;

    .line 3499
    .line 3500
    .line 3501
    move-result-object p1

    .line 3502
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3503
    .line 3504
    .line 3505
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3506
    .line 3507
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3508
    .line 3509
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetIntermenstrualBleeding(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntermenstrualBleeding;)V

    .line 3510
    .line 3511
    .line 3512
    goto/16 :goto_f3d

    .line 3513
    .line 3514
    :cond_db9
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    .line 3515
    .line 3516
    if-eqz v3, :cond_de3

    .line 3517
    .line 3518
    check-cast p1, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    .line 3519
    .line 3520
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass$Builder;

    .line 3521
    .line 3522
    .line 3523
    move-result-object v3

    .line 3524
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;->getMass()D

    .line 3525
    .line 3526
    .line 3527
    move-result-wide v4

    .line 3528
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3529
    .line 3530
    .line 3531
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3532
    .line 3533
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;

    .line 3534
    .line 3535
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;->-$$Nest$msetMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;D)V

    .line 3536
    .line 3537
    .line 3538
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3539
    .line 3540
    .line 3541
    move-result-object p1

    .line 3542
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;

    .line 3543
    .line 3544
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3545
    .line 3546
    .line 3547
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3548
    .line 3549
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3550
    .line 3551
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetLeanBodyMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;)V

    .line 3552
    .line 3553
    .line 3554
    goto/16 :goto_f3d

    .line 3555
    .line 3556
    :cond_de3
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    .line 3557
    .line 3558
    if-eqz v3, :cond_e0d

    .line 3559
    .line 3560
    check-cast p1, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    .line 3561
    .line 3562
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow$Builder;

    .line 3563
    .line 3564
    .line 3565
    move-result-object v3

    .line 3566
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;->getFlow()I

    .line 3567
    .line 3568
    .line 3569
    move-result p1

    .line 3570
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3571
    .line 3572
    .line 3573
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3574
    .line 3575
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;

    .line 3576
    .line 3577
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;->-$$Nest$msetFlow(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;I)V

    .line 3578
    .line 3579
    .line 3580
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3581
    .line 3582
    .line 3583
    move-result-object p1

    .line 3584
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;

    .line 3585
    .line 3586
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3587
    .line 3588
    .line 3589
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3590
    .line 3591
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3592
    .line 3593
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetMenstruationFlow(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;)V

    .line 3594
    .line 3595
    .line 3596
    goto/16 :goto_f3d

    .line 3597
    .line 3598
    :cond_e0d
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/OvulationTestRecordInternal;

    .line 3599
    .line 3600
    if-eqz v3, :cond_e37

    .line 3601
    .line 3602
    check-cast p1, Landroid/health/connect/internal/datatypes/OvulationTestRecordInternal;

    .line 3603
    .line 3604
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest$Builder;

    .line 3605
    .line 3606
    .line 3607
    move-result-object v3

    .line 3608
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/OvulationTestRecordInternal;->getResult()I

    .line 3609
    .line 3610
    .line 3611
    move-result p1

    .line 3612
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3613
    .line 3614
    .line 3615
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3616
    .line 3617
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;

    .line 3618
    .line 3619
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;->-$$Nest$msetResult(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;I)V

    .line 3620
    .line 3621
    .line 3622
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3623
    .line 3624
    .line 3625
    move-result-object p1

    .line 3626
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;

    .line 3627
    .line 3628
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3629
    .line 3630
    .line 3631
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3632
    .line 3633
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3634
    .line 3635
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetOvulationTest(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;)V

    .line 3636
    .line 3637
    .line 3638
    goto/16 :goto_f3d

    .line 3639
    .line 3640
    :cond_e37
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    .line 3641
    .line 3642
    if-eqz v3, :cond_e61

    .line 3643
    .line 3644
    check-cast p1, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    .line 3645
    .line 3646
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation$Builder;

    .line 3647
    .line 3648
    .line 3649
    move-result-object v3

    .line 3650
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->getPercentage()D

    .line 3651
    .line 3652
    .line 3653
    move-result-wide v4

    .line 3654
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3655
    .line 3656
    .line 3657
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3658
    .line 3659
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;

    .line 3660
    .line 3661
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;->-$$Nest$msetPercentage(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;D)V

    .line 3662
    .line 3663
    .line 3664
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3665
    .line 3666
    .line 3667
    move-result-object p1

    .line 3668
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;

    .line 3669
    .line 3670
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3671
    .line 3672
    .line 3673
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3674
    .line 3675
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3676
    .line 3677
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetOxygenSaturation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;)V

    .line 3678
    .line 3679
    .line 3680
    goto/16 :goto_f3d

    .line 3681
    .line 3682
    :cond_e61
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    .line 3683
    .line 3684
    if-eqz v3, :cond_e8b

    .line 3685
    .line 3686
    check-cast p1, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    .line 3687
    .line 3688
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate$Builder;

    .line 3689
    .line 3690
    .line 3691
    move-result-object v3

    .line 3692
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->getRate()D

    .line 3693
    .line 3694
    .line 3695
    move-result-wide v4

    .line 3696
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3697
    .line 3698
    .line 3699
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3700
    .line 3701
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;

    .line 3702
    .line 3703
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;->-$$Nest$msetRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;D)V

    .line 3704
    .line 3705
    .line 3706
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3707
    .line 3708
    .line 3709
    move-result-object p1

    .line 3710
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;

    .line 3711
    .line 3712
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3713
    .line 3714
    .line 3715
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3716
    .line 3717
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3718
    .line 3719
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetRespiratoryRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;)V

    .line 3720
    .line 3721
    .line 3722
    goto/16 :goto_f3d

    .line 3723
    .line 3724
    :cond_e8b
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 3725
    .line 3726
    if-eqz v3, :cond_eb5

    .line 3727
    .line 3728
    check-cast p1, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 3729
    .line 3730
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate$Builder;

    .line 3731
    .line 3732
    .line 3733
    move-result-object v3

    .line 3734
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;->getBeatsPerMinute()I

    .line 3735
    .line 3736
    .line 3737
    move-result p1

    .line 3738
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3739
    .line 3740
    .line 3741
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3742
    .line 3743
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;

    .line 3744
    .line 3745
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;->-$$Nest$msetBeatsPerMinute(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;I)V

    .line 3746
    .line 3747
    .line 3748
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3749
    .line 3750
    .line 3751
    move-result-object p1

    .line 3752
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;

    .line 3753
    .line 3754
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3755
    .line 3756
    .line 3757
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3758
    .line 3759
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3760
    .line 3761
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetRestingHeartRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;)V

    .line 3762
    .line 3763
    .line 3764
    goto/16 :goto_f3d

    .line 3765
    .line 3766
    :cond_eb5
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 3767
    .line 3768
    if-eqz v3, :cond_ede

    .line 3769
    .line 3770
    check-cast p1, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 3771
    .line 3772
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity$Builder;

    .line 3773
    .line 3774
    .line 3775
    move-result-object v3

    .line 3776
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->getProtectionUsed()I

    .line 3777
    .line 3778
    .line 3779
    move-result p1

    .line 3780
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3781
    .line 3782
    .line 3783
    iget-object v4, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3784
    .line 3785
    check-cast v4, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;

    .line 3786
    .line 3787
    invoke-static {v4, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;->-$$Nest$msetProtectionUsed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;I)V

    .line 3788
    .line 3789
    .line 3790
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3791
    .line 3792
    .line 3793
    move-result-object p1

    .line 3794
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;

    .line 3795
    .line 3796
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3797
    .line 3798
    .line 3799
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3800
    .line 3801
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3802
    .line 3803
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetSexualActivity(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;)V

    .line 3804
    .line 3805
    .line 3806
    goto :goto_f3d

    .line 3807
    :cond_ede
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;

    .line 3808
    .line 3809
    if-eqz v3, :cond_f15

    .line 3810
    .line 3811
    check-cast p1, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;

    .line 3812
    .line 3813
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max$Builder;

    .line 3814
    .line 3815
    .line 3816
    move-result-object v3

    .line 3817
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;->getMeasurementMethod()I

    .line 3818
    .line 3819
    .line 3820
    move-result v4

    .line 3821
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3822
    .line 3823
    .line 3824
    iget-object v5, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3825
    .line 3826
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;

    .line 3827
    .line 3828
    invoke-static {v5, v4}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;->-$$Nest$msetMeasurementMethod(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;I)V

    .line 3829
    .line 3830
    .line 3831
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;->getVo2MillilitersPerMinuteKilogram()D

    .line 3832
    .line 3833
    .line 3834
    move-result-wide v4

    .line 3835
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3836
    .line 3837
    .line 3838
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3839
    .line 3840
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;

    .line 3841
    .line 3842
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;->-$$Nest$msetVo2MillilitersPerMinuteKilogram(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;D)V

    .line 3843
    .line 3844
    .line 3845
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3846
    .line 3847
    .line 3848
    move-result-object p1

    .line 3849
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;

    .line 3850
    .line 3851
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3852
    .line 3853
    .line 3854
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3855
    .line 3856
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3857
    .line 3858
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetVo2Max(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;)V

    .line 3859
    .line 3860
    .line 3861
    goto :goto_f3d

    .line 3862
    :cond_f15
    instance-of v3, p1, Landroid/health/connect/internal/datatypes/WeightRecordInternal;

    .line 3863
    .line 3864
    if-eqz v3, :cond_f6c

    .line 3865
    .line 3866
    check-cast p1, Landroid/health/connect/internal/datatypes/WeightRecordInternal;

    .line 3867
    .line 3868
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight$Builder;

    .line 3869
    .line 3870
    .line 3871
    move-result-object v3

    .line 3872
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/WeightRecordInternal;->getWeight()D

    .line 3873
    .line 3874
    .line 3875
    move-result-wide v4

    .line 3876
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3877
    .line 3878
    .line 3879
    iget-object p1, v3, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3880
    .line 3881
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;

    .line 3882
    .line 3883
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;->-$$Nest$msetWeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;D)V

    .line 3884
    .line 3885
    .line 3886
    invoke-virtual {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3887
    .line 3888
    .line 3889
    move-result-object p1

    .line 3890
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;

    .line 3891
    .line 3892
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3893
    .line 3894
    .line 3895
    iget-object v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3896
    .line 3897
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3898
    .line 3899
    invoke-static {v3, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->-$$Nest$msetWeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;)V

    .line 3900
    .line 3901
    .line 3902
    :goto_f3d
    invoke-virtual {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3903
    .line 3904
    .line 3905
    move-result-object p1

    .line 3906
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 3907
    .line 3908
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3909
    .line 3910
    .line 3911
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3912
    .line 3913
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 3914
    .line 3915
    invoke-static {v2, p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->-$$Nest$msetInstantRecord(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;)V

    .line 3916
    .line 3917
    .line 3918
    :goto_f4d
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3919
    .line 3920
    .line 3921
    move-result-object p0

    .line 3922
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;

    .line 3923
    .line 3924
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3925
    .line 3926
    .line 3927
    iget-object p1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3928
    .line 3929
    check-cast p1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;

    .line 3930
    .line 3931
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;->-$$Nest$msetRecord(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;)V

    .line 3932
    .line 3933
    .line 3934
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3935
    .line 3936
    .line 3937
    move-result-object p0

    .line 3938
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BackupData;

    .line 3939
    .line 3940
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 3941
    .line 3942
    .line 3943
    move-result-object p0

    .line 3944
    invoke-static {v0, p0}, Landroid/health/connect/backuprestore/BackupChange;->ofUpsertion(Ljava/lang/String;[B)Landroid/health/connect/backuprestore/BackupChange;

    .line 3945
    .line 3946
    .line 3947
    move-result-object p0

    .line 3948
    return-object p0

    .line 3949
    :cond_f6c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3950
    .line 3951
    .line 3952
    move-result-object p0

    .line 3953
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 3954
    .line 3955
    .line 3956
    move-result-object p0

    .line 3957
    const-string p1, "Unknown instant record type "

    .line 3958
    .line 3959
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 3960
    .line 3961
    .line 3962
    move-result-object p0

    .line 3963
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 3964
    .line 3965
    .line 3966
    const/4 p0, 0x0

    .line 3967
    return-object p0

    .line 3968
    :cond_f7f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3969
    .line 3970
    .line 3971
    move-result-object p0

    .line 3972
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 3973
    .line 3974
    .line 3975
    move-result-object p0

    .line 3976
    const-string p1, "Unknown record type "

    .line 3977
    .line 3978
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 3979
    .line 3980
    .line 3981
    move-result-object p0

    .line 3982
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 3983
    .line 3984
    .line 3985
    const/4 p0, 0x0

    .line 3986
    return-object p0

    .line 3987
    :cond_f92
    const-string p0, "Record does not have a UUID, this should not happen"

    .line 3988
    .line 3989
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 3990
    .line 3991
    .line 3992
    const/4 p0, 0x0

    .line 3993
    return-object p0
.end method
