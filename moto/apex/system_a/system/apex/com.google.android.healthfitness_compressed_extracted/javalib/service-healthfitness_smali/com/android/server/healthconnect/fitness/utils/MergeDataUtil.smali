.class public final Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final ALLOWED_COLUMN_TYPES:Ljava/util/List;

.field public static final PRIORITY_COMPARATOR:Ljava/util/Comparator;

.field public static final RECORD_DATA_COMPARATOR:Ljava/util/Comparator;


# instance fields
.field public final mColumnNameToMerge:Ljava/lang/String;

.field public final mReversedPriorityList:Ljava/util/List;

.field public final mUseLocalTime:Z

.field public final mValueColumnType:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const-class v0, Ljava/lang/Long;

    .line 2
    .line 3
    const-class v1, Ljava/lang/Double;

    .line 4
    .line 5
    invoke-static {v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sput-object v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->ALLOWED_COLUMN_TYPES:Ljava/util/List;

    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;-><init>(I)V

    .line 15
    .line 16
    .line 17
    invoke-static {v0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    new-instance v1, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;

    .line 22
    .line 23
    const/4 v2, 0x1

    .line 24
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;-><init>(I)V

    .line 25
    .line 26
    .line 27
    invoke-interface {v0, v1}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    sput-object v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->PRIORITY_COMPARATOR:Ljava/util/Comparator;

    .line 32
    .line 33
    new-instance v1, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;

    .line 34
    .line 35
    const/4 v2, 0x2

    .line 36
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$$ExternalSyntheticLambda0;-><init>(I)V

    .line 37
    .line 38
    .line 39
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    invoke-interface {v0}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-interface {v1, v0}, Ljava/util/Comparator;->thenComparing(Ljava/util/Comparator;)Ljava/util/Comparator;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    sput-object v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->RECORD_DATA_COMPARATOR:Ljava/util/Comparator;

    .line 52
    .line 53
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Z)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    sget-object v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->ALLOWED_COLUMN_TYPES:Ljava/util/List;

    .line 8
    .line 9
    const-class v1, Ljava/lang/Double;

    .line 10
    .line 11
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_23

    .line 16
    .line 17
    new-instance v0, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 20
    .line 21
    .line 22
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mReversedPriorityList:Ljava/util/List;

    .line 23
    .line 24
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    const-string p1, "energy"

    .line 28
    .line 29
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mColumnNameToMerge:Ljava/lang/String;

    .line 30
    .line 31
    iput-object v1, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mValueColumnType:Ljava/lang/Class;

    .line 32
    .line 33
    iput-boolean p2, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mUseLocalTime:Z

    .line 34
    .line 35
    return-void

    .line 36
    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 37
    .line 38
    new-instance p1, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    const-string p2, "Unsupported column type"

    .line 41
    .line 42
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw p0
.end method

.method public static trimRecordData(Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;Ljava/time/Instant;Ljava/time/Instant;)Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    goto :goto_4c

    .line 10
    :cond_9
    invoke-virtual {p2, p1}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_10

    .line 15
    .line 16
    goto :goto_4c

    .line 17
    :cond_10
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 18
    .line 19
    invoke-virtual {p2, v0}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_19

    .line 24
    .line 25
    goto :goto_4c

    .line 26
    :cond_19
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_23

    .line 33
    .line 34
    iget-object p1, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 35
    .line 36
    :cond_23
    move-object v1, p1

    .line 37
    iget-object p1, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 38
    .line 39
    invoke-virtual {p2, p1}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-eqz p1, :cond_2e

    .line 44
    .line 45
    iget-object p2, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 46
    .line 47
    :cond_2e
    move-object v2, p2

    .line 48
    invoke-static {v1, v2}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    .line 53
    .line 54
    .line 55
    move-result-wide p1

    .line 56
    long-to-double p1, p1

    .line 57
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 58
    .line 59
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 60
    .line 61
    invoke-static {v0, v3}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 66
    .line 67
    .line 68
    move-result-wide v3

    .line 69
    long-to-double v3, v3

    .line 70
    div-double/2addr p1, v3

    .line 71
    invoke-virtual {v2, v1}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    if-nez v0, :cond_4e

    .line 76
    .line 77
    :goto_4c
    const/4 p0, 0x0

    .line 78
    return-object p0

    .line 79
    :cond_4e
    new-instance v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 80
    .line 81
    iget-wide v3, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->lastModifiedTime:J

    .line 82
    .line 83
    iget-wide v5, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->value:D

    .line 84
    .line 85
    mul-double/2addr v5, p1

    .line 86
    iget v7, p0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->priority:I

    .line 87
    .line 88
    invoke-direct/range {v0 .. v7}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;-><init>(Ljava/time/Instant;Ljava/time/Instant;JDI)V

    .line 89
    .line 90
    .line 91
    return-object v0
.end method


# virtual methods
.method public final readCursor(Landroid/database/Cursor;JJ)Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;
    .registers 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    new-instance v2, Ljava/util/TreeSet;

    .line 6
    .line 7
    sget-object v3, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->RECORD_DATA_COMPARATOR:Ljava/util/Comparator;

    .line 8
    .line 9
    invoke-direct {v2, v3}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 10
    .line 11
    .line 12
    invoke-static/range {p2 .. p3}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    invoke-static/range {p4 .. p5}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    new-instance v5, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    const/4 v6, -0x1

    .line 26
    invoke-interface {v1, v6}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 27
    .line 28
    .line 29
    :goto_1c
    invoke-virtual {v2}, Ljava/util/TreeSet;->isEmpty()Z

    .line 30
    .line 31
    .line 32
    move-result v7

    .line 33
    if-nez v7, :cond_2b

    .line 34
    .line 35
    invoke-virtual {v2}, Ljava/util/TreeSet;->pollFirst()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v7

    .line 39
    check-cast v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 40
    .line 41
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    :cond_2b
    :goto_2b
    invoke-virtual {v2}, Ljava/util/TreeSet;->size()I

    .line 45
    .line 46
    .line 47
    move-result v7

    .line 48
    const/4 v8, 0x2

    .line 49
    const/4 v9, 0x0

    .line 50
    if-lt v7, v8, :cond_49

    .line 51
    .line 52
    invoke-virtual {v2}, Ljava/util/TreeSet;->last()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v7

    .line 56
    check-cast v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 57
    .line 58
    iget-object v7, v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 59
    .line 60
    invoke-virtual {v2}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v8

    .line 64
    check-cast v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 65
    .line 66
    iget-object v8, v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 67
    .line 68
    invoke-virtual {v7, v8}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 69
    .line 70
    .line 71
    move-result v7

    .line 72
    if-eqz v7, :cond_141

    .line 73
    .line 74
    :cond_49
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 75
    .line 76
    .line 77
    move-result v7

    .line 78
    if-eqz v7, :cond_141

    .line 79
    .line 80
    const-string v7, "start_time"

    .line 81
    .line 82
    const-string v8, "local_date_time_start_time"

    .line 83
    .line 84
    iget-boolean v10, v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mUseLocalTime:Z

    .line 85
    .line 86
    if-eqz v10, :cond_59

    .line 87
    .line 88
    move-object v11, v8

    .line 89
    goto :goto_5a

    .line 90
    :cond_59
    move-object v11, v7

    .line 91
    :goto_5a
    invoke-interface {v1, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 92
    .line 93
    .line 94
    move-result v11

    .line 95
    invoke-interface {v1, v11}, Landroid/database/Cursor;->getLong(I)J

    .line 96
    .line 97
    .line 98
    move-result-wide v11

    .line 99
    const-string v13, "end_time"

    .line 100
    .line 101
    const-string v14, "local_date_time_end_time"

    .line 102
    .line 103
    if-eqz v10, :cond_6a

    .line 104
    .line 105
    move-object v15, v14

    .line 106
    goto :goto_6b

    .line 107
    :cond_6a
    move-object v15, v13

    .line 108
    :goto_6b
    invoke-interface {v1, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 109
    .line 110
    .line 111
    move-result v15

    .line 112
    invoke-interface {v1, v15}, Landroid/database/Cursor;->getLong(I)J

    .line 113
    .line 114
    .line 115
    move-result-wide v15

    .line 116
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 117
    .line 118
    .line 119
    move-result-wide v17

    .line 120
    cmp-long v17, v11, v17

    .line 121
    .line 122
    if-gez v17, :cond_83

    .line 123
    .line 124
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 125
    .line 126
    .line 127
    move-result-wide v17

    .line 128
    cmp-long v17, v15, v17

    .line 129
    .line 130
    if-lez v17, :cond_2b

    .line 131
    .line 132
    :cond_83
    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    .line 133
    .line 134
    .line 135
    move-result-wide v17

    .line 136
    cmp-long v11, v11, v17

    .line 137
    .line 138
    if-lez v11, :cond_94

    .line 139
    .line 140
    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    .line 141
    .line 142
    .line 143
    move-result-wide v11

    .line 144
    cmp-long v11, v15, v11

    .line 145
    .line 146
    if-lez v11, :cond_94

    .line 147
    .line 148
    goto :goto_2b

    .line 149
    :cond_94
    if-eqz v10, :cond_97

    .line 150
    .line 151
    move-object v7, v8

    .line 152
    :cond_97
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 153
    .line 154
    .line 155
    move-result v7

    .line 156
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    .line 157
    .line 158
    .line 159
    move-result-wide v7

    .line 160
    invoke-static {v7, v8}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 161
    .line 162
    .line 163
    move-result-object v7

    .line 164
    if-eqz v10, :cond_a6

    .line 165
    .line 166
    move-object v13, v14

    .line 167
    :cond_a6
    invoke-interface {v1, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 168
    .line 169
    .line 170
    move-result v8

    .line 171
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getLong(I)J

    .line 172
    .line 173
    .line 174
    move-result-wide v10

    .line 175
    invoke-static {v10, v11}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 176
    .line 177
    .line 178
    move-result-object v8

    .line 179
    invoke-virtual {v7, v3}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 180
    .line 181
    .line 182
    move-result v10

    .line 183
    if-eqz v10, :cond_ba

    .line 184
    .line 185
    move-object v12, v7

    .line 186
    goto :goto_bb

    .line 187
    :cond_ba
    move-object v12, v3

    .line 188
    :goto_bb
    invoke-virtual {v4, v8}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 189
    .line 190
    .line 191
    move-result v10

    .line 192
    if-eqz v10, :cond_c3

    .line 193
    .line 194
    move-object v13, v8

    .line 195
    goto :goto_c4

    .line 196
    :cond_c3
    move-object v13, v4

    .line 197
    :goto_c4
    iget-object v10, v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mValueColumnType:Ljava/lang/Class;

    .line 198
    .line 199
    const-class v11, Ljava/lang/Double;

    .line 200
    .line 201
    iget-object v14, v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mColumnNameToMerge:Ljava/lang/String;

    .line 202
    .line 203
    if-ne v10, v11, :cond_d5

    .line 204
    .line 205
    invoke-interface {v1, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 206
    .line 207
    .line 208
    move-result v10

    .line 209
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getDouble(I)D

    .line 210
    .line 211
    .line 212
    move-result-wide v10

    .line 213
    goto :goto_e5

    .line 214
    :cond_d5
    const-class v11, Ljava/lang/Long;

    .line 215
    .line 216
    if-ne v10, v11, :cond_e3

    .line 217
    .line 218
    invoke-interface {v1, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 219
    .line 220
    .line 221
    move-result v10

    .line 222
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getLong(I)J

    .line 223
    .line 224
    .line 225
    move-result-wide v10

    .line 226
    long-to-double v10, v10

    .line 227
    goto :goto_e5

    .line 228
    :cond_e3
    const-wide/16 v10, 0x1

    .line 229
    .line 230
    :goto_e5
    invoke-virtual {v12, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 231
    .line 232
    .line 233
    move-result v14

    .line 234
    if-nez v14, :cond_f5

    .line 235
    .line 236
    invoke-virtual {v13, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 237
    .line 238
    .line 239
    move-result v14

    .line 240
    if-eqz v14, :cond_f2

    .line 241
    .line 242
    goto :goto_f5

    .line 243
    :cond_f2
    :goto_f2
    move-wide/from16 v16, v10

    .line 244
    .line 245
    goto :goto_10a

    .line 246
    :cond_f5
    :goto_f5
    invoke-static {v12, v13}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    .line 247
    .line 248
    .line 249
    move-result-object v14

    .line 250
    invoke-virtual {v14}, Ljava/time/Duration;->toMillis()J

    .line 251
    .line 252
    .line 253
    move-result-wide v14

    .line 254
    long-to-double v14, v14

    .line 255
    invoke-static {v7, v8}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    .line 256
    .line 257
    .line 258
    move-result-object v7

    .line 259
    invoke-virtual {v7}, Ljava/time/Duration;->toMillis()J

    .line 260
    .line 261
    .line 262
    move-result-wide v7

    .line 263
    long-to-double v7, v7

    .line 264
    div-double/2addr v14, v7

    .line 265
    mul-double/2addr v10, v14

    .line 266
    goto :goto_f2

    .line 267
    :goto_10a
    invoke-virtual {v13, v12}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 268
    .line 269
    .line 270
    move-result v7

    .line 271
    if-nez v7, :cond_111

    .line 272
    .line 273
    goto :goto_13a

    .line 274
    :cond_111
    const-string v7, "app_info_id"

    .line 275
    .line 276
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 277
    .line 278
    .line 279
    move-result v7

    .line 280
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getLong(I)J

    .line 281
    .line 282
    .line 283
    move-result-wide v7

    .line 284
    iget-object v10, v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->mReversedPriorityList:Ljava/util/List;

    .line 285
    .line 286
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 287
    .line 288
    .line 289
    move-result-object v7

    .line 290
    invoke-interface {v10, v7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 291
    .line 292
    .line 293
    move-result v7

    .line 294
    if-ne v7, v6, :cond_128

    .line 295
    .line 296
    goto :goto_13a

    .line 297
    :cond_128
    new-instance v11, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 298
    .line 299
    const-string v8, "last_modified_time"

    .line 300
    .line 301
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 302
    .line 303
    .line 304
    move-result v8

    .line 305
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getLong(I)J

    .line 306
    .line 307
    .line 308
    move-result-wide v14

    .line 309
    move/from16 v18, v7

    .line 310
    .line 311
    invoke-direct/range {v11 .. v18}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;-><init>(Ljava/time/Instant;Ljava/time/Instant;JDI)V

    .line 312
    .line 313
    .line 314
    move-object v9, v11

    .line 315
    :goto_13a
    if-eqz v9, :cond_2b

    .line 316
    .line 317
    invoke-virtual {v2, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    goto/16 :goto_2b

    .line 321
    .line 322
    :cond_141
    invoke-virtual {v2}, Ljava/util/TreeSet;->isEmpty()Z

    .line 323
    .line 324
    .line 325
    move-result v7

    .line 326
    if-eqz v7, :cond_152

    .line 327
    .line 328
    new-instance v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;

    .line 329
    .line 330
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 331
    .line 332
    .line 333
    iput-object v5, v0, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 334
    .line 335
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 336
    .line 337
    .line 338
    return-object v0

    .line 339
    :cond_152
    invoke-virtual {v2}, Ljava/util/TreeSet;->pollFirst()Ljava/lang/Object;

    .line 340
    .line 341
    .line 342
    move-result-object v7

    .line 343
    check-cast v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 344
    .line 345
    if-eqz v7, :cond_1dd

    .line 346
    .line 347
    new-instance v8, Ljava/util/TreeSet;

    .line 348
    .line 349
    sget-object v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->RECORD_DATA_COMPARATOR:Ljava/util/Comparator;

    .line 350
    .line 351
    invoke-direct {v8, v9}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    .line 352
    .line 353
    .line 354
    invoke-virtual {v2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    .line 355
    .line 356
    .line 357
    move-result-object v2

    .line 358
    :cond_165
    :goto_165
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 359
    .line 360
    .line 361
    move-result v9

    .line 362
    if-eqz v9, :cond_1c7

    .line 363
    .line 364
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    move-result-object v9

    .line 368
    check-cast v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 369
    .line 370
    sget-object v10, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->PRIORITY_COMPARATOR:Ljava/util/Comparator;

    .line 371
    .line 372
    invoke-interface {v10, v7, v9}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    .line 373
    .line 374
    .line 375
    move-result v10

    .line 376
    if-lez v10, :cond_19b

    .line 377
    .line 378
    iget-object v10, v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 379
    .line 380
    iget-object v11, v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 381
    .line 382
    invoke-virtual {v10, v11}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 383
    .line 384
    .line 385
    move-result v10

    .line 386
    if-eqz v10, :cond_165

    .line 387
    .line 388
    iget-object v10, v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 389
    .line 390
    iget-object v11, v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 391
    .line 392
    invoke-virtual {v10, v11}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 393
    .line 394
    .line 395
    move-result v12

    .line 396
    if-eqz v12, :cond_18e

    .line 397
    .line 398
    goto :goto_18f

    .line 399
    :cond_18e
    move-object v10, v11

    .line 400
    :goto_18f
    iget-object v11, v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 401
    .line 402
    invoke-static {v9, v10, v11}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->trimRecordData(Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;Ljava/time/Instant;Ljava/time/Instant;)Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 403
    .line 404
    .line 405
    move-result-object v9

    .line 406
    if-eqz v9, :cond_165

    .line 407
    .line 408
    invoke-virtual {v8, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 409
    .line 410
    .line 411
    goto :goto_165

    .line 412
    :cond_19b
    invoke-virtual {v8, v9}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 413
    .line 414
    .line 415
    iget-object v10, v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 416
    .line 417
    iget-object v11, v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 418
    .line 419
    invoke-virtual {v10, v11}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 420
    .line 421
    .line 422
    move-result v10

    .line 423
    if-eqz v10, :cond_1b5

    .line 424
    .line 425
    iget-object v10, v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 426
    .line 427
    iget-object v11, v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 428
    .line 429
    invoke-static {v7, v10, v11}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->trimRecordData(Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;Ljava/time/Instant;Ljava/time/Instant;)Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 430
    .line 431
    .line 432
    move-result-object v10

    .line 433
    if-eqz v10, :cond_1b5

    .line 434
    .line 435
    invoke-virtual {v8, v10}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 436
    .line 437
    .line 438
    :cond_1b5
    iget-object v10, v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 439
    .line 440
    iget-object v11, v7, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 441
    .line 442
    iget-object v9, v9, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 443
    .line 444
    invoke-virtual {v9, v11}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 445
    .line 446
    .line 447
    move-result v12

    .line 448
    if-eqz v12, :cond_1c2

    .line 449
    .line 450
    goto :goto_1c3

    .line 451
    :cond_1c2
    move-object v11, v9

    .line 452
    :goto_1c3
    invoke-static {v7, v10, v11}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->trimRecordData(Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;Ljava/time/Instant;Ljava/time/Instant;)Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 453
    .line 454
    .line 455
    move-result-object v7

    .line 456
    :cond_1c7
    if-eqz v7, :cond_1cc

    .line 457
    .line 458
    invoke-virtual {v8, v7}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 459
    .line 460
    .line 461
    :cond_1cc
    :goto_1cc
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 462
    .line 463
    .line 464
    move-result v7

    .line 465
    if-eqz v7, :cond_1da

    .line 466
    .line 467
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 468
    .line 469
    .line 470
    move-result-object v7

    .line 471
    invoke-interface {v8, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 472
    .line 473
    .line 474
    goto :goto_1cc

    .line 475
    :cond_1da
    move-object v2, v8

    .line 476
    goto/16 :goto_1c

    .line 477
    .line 478
    :cond_1dd
    const-string v0, "Called with empty buffer window"

    .line 479
    .line 480
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 481
    .line 482
    .line 483
    return-object v9
.end method
