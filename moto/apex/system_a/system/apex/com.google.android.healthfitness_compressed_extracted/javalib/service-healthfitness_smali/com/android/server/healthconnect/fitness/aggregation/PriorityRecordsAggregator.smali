.class public final Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAggregationType:I

.field public mAppIdToPriority:Ljava/util/Map;

.field public mCurrentGroup:I

.field public mExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

.field public mGroupSplits:Ljava/util/List;

.field public mGroupToAggregationResult:Ljava/util/Map;

.field public mGroupToFirstZoneOffset:Ljava/util/Map;

.field public mLatestPopulatedStart:J

.field public mNumberOfGroups:I

.field public mOpenIntervals:Ljava/util/TreeSet;

.field public mTimestampsBuffer:Ljava/util/TreeSet;

.field public mUseLocalTime:Z


# virtual methods
.method public final populateTimestampBuffer(Landroid/database/Cursor;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 8
    .line 9
    iget v1, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    if-eq v1, v2, :cond_e

    .line 13
    .line 14
    goto :goto_2c

    .line 15
    :cond_e
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 16
    .line 17
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iget-wide v0, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 21
    .line 22
    :cond_15
    :goto_15
    iget-wide v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mLatestPopulatedStart:J

    .line 23
    .line 24
    cmp-long v2, v2, v0

    .line 25
    .line 26
    if-gtz v2, :cond_2c

    .line 27
    .line 28
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-eqz v2, :cond_2c

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->readNewDataAndMaybeAddToBuffer(Landroid/database/Cursor;)Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    if-eqz v2, :cond_15

    .line 39
    .line 40
    iget-wide v2, v2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 41
    .line 42
    iput-wide v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mLatestPopulatedStart:J

    .line 43
    .line 44
    goto :goto_15

    .line 45
    :cond_2c
    :goto_2c
    return-void
.end method

.method public readNewData(Landroid/database/Cursor;)Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 2
    .line 3
    iget-boolean v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mUseLocalTime:Z

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mAggregationType:I

    .line 6
    .line 7
    const/4 v3, 0x2

    .line 8
    const/4 v4, 0x0

    .line 9
    if-eq v2, v3, :cond_ea

    .line 10
    .line 11
    const/4 v3, 0x3

    .line 12
    if-eq v2, v3, :cond_ea

    .line 13
    .line 14
    const/4 v3, 0x5

    .line 15
    if-eq v2, v3, :cond_ea

    .line 16
    .line 17
    const/4 v3, 0x6

    .line 18
    if-eq v2, v3, :cond_ea

    .line 19
    .line 20
    const/16 v3, 0xc

    .line 21
    .line 22
    if-eq v2, v3, :cond_ea

    .line 23
    .line 24
    const/16 v3, 0x3f

    .line 25
    .line 26
    if-eq v2, v3, :cond_ea

    .line 27
    .line 28
    const/16 v3, 0x42

    .line 29
    .line 30
    if-eq v2, v3, :cond_53

    .line 31
    .line 32
    const/16 v3, 0x43

    .line 33
    .line 34
    if-eq v2, v3, :cond_53

    .line 35
    .line 36
    packed-switch v2, :pswitch_data_120

    .line 37
    .line 38
    .line 39
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 40
    .line 41
    new-instance p1, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v0, "Priority aggregation do not support type: "

    .line 44
    .line 45
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    throw p0

    .line 59
    :pswitch_3a
    new-instance v0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;

    .line 60
    .line 61
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mAppIdToPriority:Ljava/util/Map;

    .line 62
    .line 63
    invoke-direct {v0, p1, v1, p0}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;-><init>(Landroid/database/Cursor;ZLjava/util/Map;)V

    .line 64
    .line 65
    .line 66
    iput v2, v0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;->mAggregationType:I

    .line 67
    .line 68
    const-string p0, "type"

    .line 69
    .line 70
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 71
    .line 72
    .line 73
    move-result p0

    .line 74
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getInt(I)I

    .line 75
    .line 76
    .line 77
    move-result p0

    .line 78
    iput p0, v0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;->mActivityIntensityType:I

    .line 79
    .line 80
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 81
    .line 82
    .line 83
    return-object v0

    .line 84
    :cond_53
    :pswitch_53
    new-instance v2, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;

    .line 85
    .line 86
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mAppIdToPriority:Ljava/util/Map;

    .line 87
    .line 88
    iget-object v3, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mExcludeIntervalStartColumnName:Ljava/lang/String;

    .line 89
    .line 90
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mExcludeIntervalEndColumnName:Ljava/lang/String;

    .line 91
    .line 92
    invoke-direct {v2, p1, v1, p0}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;-><init>(Landroid/database/Cursor;ZLjava/util/Map;)V

    .line 93
    .line 94
    .line 95
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    new-instance v5, Ljava/util/ArrayList;

    .line 100
    .line 101
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 102
    .line 103
    .line 104
    new-instance v6, Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .line 108
    .line 109
    :cond_6c
    iget-object v7, v2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mStartTimeZoneOffset:Ljava/time/ZoneOffset;

    .line 110
    .line 111
    if-nez v3, :cond_72

    .line 112
    .line 113
    :goto_70
    move-object v7, v4

    .line 114
    goto :goto_90

    .line 115
    :cond_72
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 116
    .line 117
    .line 118
    move-result v8

    .line 119
    invoke-interface {p1, v8}, Landroid/database/Cursor;->isNull(I)Z

    .line 120
    .line 121
    .line 122
    move-result v8

    .line 123
    if-eqz v8, :cond_7d

    .line 124
    .line 125
    goto :goto_70

    .line 126
    :cond_7d
    if-eqz v1, :cond_84

    .line 127
    .line 128
    invoke-static {p1, v3, v7}, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->calculateLocalTime(Landroid/database/Cursor;Ljava/lang/String;Ljava/time/ZoneOffset;)Ljava/lang/Long;

    .line 129
    .line 130
    .line 131
    move-result-object v7

    .line 132
    goto :goto_90

    .line 133
    :cond_84
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    move-result v7

    .line 137
    invoke-interface {p1, v7}, Landroid/database/Cursor;->getLong(I)J

    .line 138
    .line 139
    .line 140
    move-result-wide v7

    .line 141
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 142
    .line 143
    .line 144
    move-result-object v7

    .line 145
    :goto_90
    if-eqz v7, :cond_b3

    .line 146
    .line 147
    iget-object v8, v2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mStartTimeZoneOffset:Ljava/time/ZoneOffset;

    .line 148
    .line 149
    if-nez v0, :cond_98

    .line 150
    .line 151
    move-object v8, v4

    .line 152
    goto :goto_ab

    .line 153
    :cond_98
    if-eqz v1, :cond_9f

    .line 154
    .line 155
    invoke-static {p1, v0, v8}, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->calculateLocalTime(Landroid/database/Cursor;Ljava/lang/String;Ljava/time/ZoneOffset;)Ljava/lang/Long;

    .line 156
    .line 157
    .line 158
    move-result-object v8

    .line 159
    goto :goto_ab

    .line 160
    :cond_9f
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 161
    .line 162
    .line 163
    move-result v8

    .line 164
    invoke-interface {p1, v8}, Landroid/database/Cursor;->getLong(I)J

    .line 165
    .line 166
    .line 167
    move-result-wide v8

    .line 168
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 169
    .line 170
    .line 171
    move-result-object v8

    .line 172
    :goto_ab
    if-eqz v8, :cond_b3

    .line 173
    .line 174
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    .line 179
    .line 180
    :cond_b3
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 181
    .line 182
    .line 183
    move-result v7

    .line 184
    if-eqz v7, :cond_c3

    .line 185
    .line 186
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 187
    .line 188
    .line 189
    move-result-object v7

    .line 190
    invoke-virtual {p0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 191
    .line 192
    .line 193
    move-result v7

    .line 194
    if-nez v7, :cond_6c

    .line 195
    .line 196
    :cond_c3
    invoke-interface {p1}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 197
    .line 198
    .line 199
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 200
    .line 201
    .line 202
    move-result p0

    .line 203
    if-nez p0, :cond_e2

    .line 204
    .line 205
    invoke-static {}, Ljava/util/Comparator;->naturalOrder()Ljava/util/Comparator;

    .line 206
    .line 207
    .line 208
    move-result-object p0

    .line 209
    invoke-virtual {v5, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 210
    .line 211
    .line 212
    invoke-static {}, Ljava/util/Comparator;->naturalOrder()Ljava/util/Comparator;

    .line 213
    .line 214
    .line 215
    move-result-object p0

    .line 216
    invoke-virtual {v6, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 217
    .line 218
    .line 219
    iput-object v5, v2, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeStarts:Ljava/util/List;

    .line 220
    .line 221
    iput-object v6, v2, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeEnds:Ljava/util/List;

    .line 222
    .line 223
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 224
    .line 225
    .line 226
    return-object v2

    .line 227
    :cond_e2
    iput-object v4, v2, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeStarts:Ljava/util/List;

    .line 228
    .line 229
    iput-object v4, v2, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeEnds:Ljava/util/List;

    .line 230
    .line 231
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 232
    .line 233
    .line 234
    return-object v2

    .line 235
    :cond_ea
    new-instance v2, Lcom/android/server/healthconnect/fitness/aggregation/ValueColumnAggregationData;

    .line 236
    .line 237
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mAppIdToPriority:Ljava/util/Map;

    .line 238
    .line 239
    iget-object v3, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mColumnToAggregateName:Ljava/lang/String;

    .line 240
    .line 241
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    iget v0, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mColumnToAggregateType:I

    .line 245
    .line 246
    invoke-direct {v2, p1, v1, p0}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;-><init>(Landroid/database/Cursor;ZLjava/util/Map;)V

    .line 247
    .line 248
    .line 249
    const/4 p0, 0x1

    .line 250
    if-ne v0, p0, :cond_109

    .line 251
    .line 252
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 253
    .line 254
    .line 255
    move-result p0

    .line 256
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getDouble(I)D

    .line 257
    .line 258
    .line 259
    move-result-wide p0

    .line 260
    iput-wide p0, v2, Lcom/android/server/healthconnect/fitness/aggregation/ValueColumnAggregationData;->mValue:D

    .line 261
    .line 262
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 263
    .line 264
    .line 265
    return-object v2

    .line 266
    :cond_109
    if-nez v0, :cond_11a

    .line 267
    .line 268
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 269
    .line 270
    .line 271
    move-result p0

    .line 272
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getLong(I)J

    .line 273
    .line 274
    .line 275
    move-result-wide p0

    .line 276
    long-to-double p0, p0

    .line 277
    iput-wide p0, v2, Lcom/android/server/healthconnect/fitness/aggregation/ValueColumnAggregationData;->mValue:D

    .line 278
    .line 279
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 280
    .line 281
    .line 282
    return-object v2

    .line 283
    :cond_11a
    const-string p0, "Unknown aggregation column type."

    .line 284
    .line 285
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    return-object v4

    .line 289
    :pswitch_data_120
    .packed-switch 0x57
        :pswitch_53
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
        :pswitch_3a
    .end packed-switch
.end method

.method public final readNewDataAndMaybeAddToBuffer(Landroid/database/Cursor;)Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;
    .registers 7

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->readNewData(Landroid/database/Cursor;)Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget v0, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mPriority:I

    .line 6
    .line 7
    const/high16 v1, -0x80000000

    .line 8
    .line 9
    if-ne v0, v1, :cond_b

    .line 10
    .line 11
    goto :goto_13

    .line 12
    :cond_b
    iget-wide v0, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 13
    .line 14
    iget-wide v2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 15
    .line 16
    cmp-long v0, v0, v2

    .line 17
    .line 18
    if-lez v0, :cond_15

    .line 19
    .line 20
    :goto_13
    const/4 p0, 0x0

    .line 21
    return-object p0

    .line 22
    :cond_15
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 23
    .line 24
    new-instance v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 25
    .line 26
    const/4 v2, 0x1

    .line 27
    iget-wide v3, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 28
    .line 29
    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;-><init>(IJ)V

    .line 30
    .line 31
    .line 32
    iput-object p1, v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 38
    .line 39
    new-instance v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 40
    .line 41
    const/4 v1, 0x2

    .line 42
    iget-wide v2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 43
    .line 44
    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;-><init>(IJ)V

    .line 45
    .line 46
    .line 47
    iput-object p1, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 48
    .line 49
    invoke-virtual {p0, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    return-object p1
.end method
