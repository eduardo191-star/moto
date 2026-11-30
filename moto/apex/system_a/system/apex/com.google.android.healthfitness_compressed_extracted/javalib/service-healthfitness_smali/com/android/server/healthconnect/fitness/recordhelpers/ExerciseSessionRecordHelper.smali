.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final synthetic $r8$clinit:I


# direct methods
.method public static getExerciseRouteReadAccessType(Ljava/util/Set;Z)I
    .registers 3

    .line 1
    const-string v0, "android.permission.health.READ_EXERCISE_ROUTE"

    .line 2
    .line 3
    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    goto :goto_13

    .line 10
    :cond_9
    if-eqz p1, :cond_15

    .line 11
    .line 12
    const-string p1, "android.permission.health.READ_EXERCISE_ROUTES"

    .line 13
    .line 14
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-eqz p1, :cond_15

    .line 19
    .line 20
    :goto_13
    const/4 p0, 0x2

    .line 21
    return p0

    .line 22
    :cond_15
    const-string p1, "android.permission.health.WRITE_EXERCISE_ROUTE"

    .line 23
    .line 24
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_1f

    .line 29
    .line 30
    const/4 p0, 0x1

    .line 31
    return p0

    .line 32
    :cond_1f
    const/4 p0, 0x0

    .line 33
    return p0
.end method

.method public static getNumberOfRecordsWithExerciseRoutes(Ljava/util/List;)I
    .registers 3

    .line 1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    :catch_5
    :cond_5
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-eqz v1, :cond_1c

    .line 11
    .line 12
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 17
    .line 18
    :try_start_11
    check-cast v1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 19
    .line 20
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->hasRoute()Z

    .line 21
    .line 22
    .line 23
    move-result v1
    :try_end_17
    .catch Ljava/lang/ClassCastException; {:try_start_11 .. :try_end_17} :catch_5

    .line 24
    if-eqz v1, :cond_5

    .line 25
    .line 26
    add-int/lit8 v0, v0, 0x1

    .line 27
    .line 28
    goto :goto_5

    .line 29
    :cond_1c
    return v0
.end method


# virtual methods
.method public final getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
    .registers 6

    .line 1
    new-instance p0, Ljava/util/ArrayList;

    .line 2
    .line 3
    const-string v0, "uuid"

    .line 4
    .line 5
    const-string v1, "start_zone_offset"

    .line 6
    .line 7
    const-string v2, "app_info_id"

    .line 8
    .line 9
    const-string v3, "last_modified_time"

    .line 10
    .line 11
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 20
    .line 21
    .line 22
    const-string v0, "segment_start_time"

    .line 23
    .line 24
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    const-string v1, "segment_end_time"

    .line 28
    .line 29
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    const/16 v2, 0x43

    .line 37
    .line 38
    if-ne p1, v2, :cond_41

    .line 39
    .line 40
    new-instance p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 41
    .line 42
    const/4 v2, 0x1

    .line 43
    const-string v3, "exercise_session_record_table"

    .line 44
    .line 45
    invoke-direct {p1, v3, p0, v2}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 46
    .line 47
    .line 48
    invoke-static {}, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSegmentRecordHelper;->getJoinForDurationAggregation()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    iput-object p0, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 53
    .line 54
    new-instance p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 55
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    .line 58
    .line 59
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mExcludeIntervalStartColumnName:Ljava/lang/String;

    .line 60
    .line 61
    iput-object v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mExcludeIntervalEndColumnName:Ljava/lang/String;

    .line 62
    .line 63
    iput-object p0, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mPriorityAggregationExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 64
    .line 65
    return-object p1

    .line 66
    :cond_41
    const/4 p0, 0x0

    .line 67
    return-object p0
.end method

.method public final getChildTableCreateRequests()Ljava/util/List;
    .registers 10

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 2
    .line 3
    new-instance v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v1, Landroid/util/Pair;

    .line 9
    .line 10
    const-string v2, "parent_key"

    .line 11
    .line 12
    const-string v3, "INTEGER NOT NULL"

    .line 13
    .line 14
    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    new-instance v1, Landroid/util/Pair;

    .line 21
    .line 22
    const-string v4, "timestamp_millis"

    .line 23
    .line 24
    invoke-direct {v1, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    new-instance v1, Landroid/util/Pair;

    .line 31
    .line 32
    const-string v4, "longitude"

    .line 33
    .line 34
    const-string v5, "REAL NOT NULL"

    .line 35
    .line 36
    invoke-direct {v1, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    new-instance v1, Landroid/util/Pair;

    .line 43
    .line 44
    const-string v4, "latitude"

    .line 45
    .line 46
    invoke-direct {v1, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    new-instance v1, Landroid/util/Pair;

    .line 53
    .line 54
    const-string v4, "horizontal_accuracy"

    .line 55
    .line 56
    invoke-direct {v1, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    new-instance v1, Landroid/util/Pair;

    .line 63
    .line 64
    const-string v4, "vertical_accuracy"

    .line 65
    .line 66
    invoke-direct {v1, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    new-instance v1, Landroid/util/Pair;

    .line 73
    .line 74
    const-string v4, "altitude"

    .line 75
    .line 76
    invoke-direct {v1, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    const-string v1, "exercise_route_table"

    .line 83
    .line 84
    invoke-direct {p0, v1, v0}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 85
    .line 86
    .line 87
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    const-string v1, "row_id"

    .line 92
    .line 93
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    const-string v6, "exercise_session_record_table"

    .line 98
    .line 99
    invoke-virtual {p0, v6, v0, v4}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 100
    .line 101
    .line 102
    new-instance v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 103
    .line 104
    new-instance v4, Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .line 108
    .line 109
    new-instance v7, Landroid/util/Pair;

    .line 110
    .line 111
    invoke-direct {v7, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    new-instance v7, Landroid/util/Pair;

    .line 118
    .line 119
    const-string v8, "lap_start_time"

    .line 120
    .line 121
    invoke-direct {v7, v8, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 122
    .line 123
    .line 124
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    new-instance v7, Landroid/util/Pair;

    .line 128
    .line 129
    const-string v8, "lap_end_time"

    .line 130
    .line 131
    invoke-direct {v7, v8, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    new-instance v7, Landroid/util/Pair;

    .line 138
    .line 139
    const-string v8, "lap_length"

    .line 140
    .line 141
    invoke-direct {v7, v8, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 142
    .line 143
    .line 144
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    const-string v5, "exercise_laps_table"

    .line 148
    .line 149
    invoke-direct {v0, v5, v4}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 150
    .line 151
    .line 152
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 157
    .line 158
    .line 159
    move-result-object v5

    .line 160
    invoke-virtual {v0, v6, v4, v5}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 161
    .line 162
    .line 163
    new-instance v4, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 164
    .line 165
    new-instance v5, Ljava/util/ArrayList;

    .line 166
    .line 167
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 168
    .line 169
    .line 170
    new-instance v7, Landroid/util/Pair;

    .line 171
    .line 172
    invoke-direct {v7, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 173
    .line 174
    .line 175
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    new-instance v7, Landroid/util/Pair;

    .line 179
    .line 180
    const-string v8, "segment_start_time"

    .line 181
    .line 182
    invoke-direct {v7, v8, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 183
    .line 184
    .line 185
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    .line 187
    .line 188
    new-instance v7, Landroid/util/Pair;

    .line 189
    .line 190
    const-string v8, "segment_end_time"

    .line 191
    .line 192
    invoke-direct {v7, v8, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 193
    .line 194
    .line 195
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    .line 197
    .line 198
    new-instance v7, Landroid/util/Pair;

    .line 199
    .line 200
    const-string v8, "segment_type"

    .line 201
    .line 202
    invoke-direct {v7, v8, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    new-instance v7, Landroid/util/Pair;

    .line 209
    .line 210
    const-string v8, "repetitions_count"

    .line 211
    .line 212
    invoke-direct {v7, v8, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    .line 217
    .line 218
    const-string v3, "exercise_segments_table"

    .line 219
    .line 220
    invoke-direct {v4, v3, v5}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 221
    .line 222
    .line 223
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    invoke-virtual {v4, v6, v2, v1}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 232
    .line 233
    .line 234
    invoke-static {p0, v0, v4}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 235
    .line 236
    .line 237
    move-result-object p0

    .line 238
    return-object p0
.end method

.method public final getChildTableUpsertRequests(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 5

    .line 1
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 2
    .line 3
    new-instance p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRoute()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-eqz v0, :cond_32

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRoute()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    new-instance v1, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;->getRouteLocations()Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;->getRouteLocations()Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseRouteRecordHelper$$ExternalSyntheticLambda0;

    .line 36
    .line 37
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    iput-object v1, v2, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseRouteRecordHelper$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    invoke-interface {v0, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 46
    .line 47
    .line 48
    invoke-interface {p0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 49
    .line 50
    .line 51
    :cond_32
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getLaps()Ljava/util/List;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    if-eqz v0, :cond_55

    .line 56
    .line 57
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getLaps()Ljava/util/List;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    new-instance v1, Ljava/util/ArrayList;

    .line 62
    .line 63
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 68
    .line 69
    .line 70
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseLapRecordHelper$$ExternalSyntheticLambda0;

    .line 71
    .line 72
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 73
    .line 74
    .line 75
    iput-object v1, v2, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseLapRecordHelper$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    .line 76
    .line 77
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 78
    .line 79
    .line 80
    invoke-interface {v0, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 81
    .line 82
    .line 83
    invoke-interface {p0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 84
    .line 85
    .line 86
    :cond_55
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getSegments()Ljava/util/List;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    if-eqz v0, :cond_78

    .line 91
    .line 92
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getSegments()Ljava/util/List;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    .line 97
    .line 98
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 103
    .line 104
    .line 105
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSegmentRecordHelper$$ExternalSyntheticLambda0;

    .line 106
    .line 107
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 108
    .line 109
    .line 110
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSegmentRecordHelper$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    .line 111
    .line 112
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 113
    .line 114
    .line 115
    invoke-interface {p1, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 116
    .line 117
    .line 118
    invoke-interface {p0, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 119
    .line 120
    .line 121
    :cond_78
    return-object p0
.end method

.method public final getChildTablesWithRowsToBeDeletedDuringUpdate(Landroid/util/ArrayMap;)Ljava/util/List;
    .registers 5

    .line 1
    new-instance p0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;

    .line 7
    .line 8
    const-string v1, "exercise_laps_table"

    .line 9
    .line 10
    const-string v2, "parent_key"

    .line 11
    .line 12
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;

    .line 19
    .line 20
    const-string v1, "exercise_segments_table"

    .line 21
    .line 22
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    if-eqz p1, :cond_35

    .line 29
    .line 30
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 31
    .line 32
    const-string v1, "android.permission.health.WRITE_EXERCISE_ROUTE"

    .line 33
    .line 34
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-eqz p1, :cond_35

    .line 43
    .line 44
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;

    .line 45
    .line 46
    const-string v0, "exercise_route_table"

    .line 47
    .line 48
    invoke-direct {p1, v0, v2}, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    :cond_35
    return-object p0
.end method

.method public final getExtraDataReadRequests(Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/lang/String;JLjava/util/Set;ZLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Ljava/util/List;
    .registers 15

    .line 1
    invoke-static {p5, p6}, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;->getExerciseRouteReadAccessType(Ljava/util/Set;Z)I

    .line 2
    .line 3
    .line 4
    move-result p5

    .line 5
    if-nez p5, :cond_9

    .line 6
    .line 7
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    const/4 p6, 0x1

    .line 11
    if-ne p5, p6, :cond_e

    .line 12
    .line 13
    move v3, p6

    .line 14
    goto :goto_10

    .line 15
    :cond_e
    const/4 p5, 0x0

    .line 16
    move v3, p5

    .line 17
    :goto_10
    if-eqz v3, :cond_1f

    .line 18
    .line 19
    invoke-virtual {p7, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    const-wide/16 v4, -0x1

    .line 24
    .line 25
    cmp-long p5, v0, v4

    .line 26
    .line 27
    if-nez p5, :cond_1f

    .line 28
    .line 29
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 30
    .line 31
    return-object p0

    .line 32
    :cond_1f
    move-object v0, p0

    .line 33
    move-object v1, p1

    .line 34
    move-object v2, p2

    .line 35
    move-wide v4, p3

    .line 36
    move-object v6, p7

    .line 37
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getReadTableWhereClause(Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/lang/String;ZJLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    new-instance p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 42
    .line 43
    const-string p2, "exercise_session_record_table"

    .line 44
    .line 45
    invoke-direct {p1, p2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const-string p2, "row_id"

    .line 49
    .line 50
    invoke-static {p2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    iput-object p2, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 55
    .line 56
    iput-object p0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 57
    .line 58
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getOrderByClause(Landroid/health/connect/aidl/ReadRecordsRequestParcel;)Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    iput-object p0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 63
    .line 64
    invoke-virtual {v1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    if-nez p0, :cond_5c

    .line 69
    .line 70
    invoke-virtual {v1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageToken()J

    .line 71
    .line 72
    .line 73
    move-result-wide p2

    .line 74
    invoke-virtual {v1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->isAscending()Z

    .line 75
    .line 76
    .line 77
    move-result p0

    .line 78
    invoke-static {p2, p3, p0}, Landroid/health/connect/PageTokenWrapper;->from(JZ)Landroid/health/connect/PageTokenWrapper;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-virtual {p0}, Landroid/health/connect/PageTokenWrapper;->offset()I

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    invoke-virtual {v1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageSize()I

    .line 87
    .line 88
    .line 89
    move-result p2

    .line 90
    add-int/2addr p2, p0

    .line 91
    add-int/2addr p2, p6

    .line 92
    goto :goto_5e

    .line 93
    :cond_5c
    const/16 p2, 0x1388

    .line 94
    .line 95
    :goto_5e
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    iput-object p0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 100
    .line 101
    new-instance p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 102
    .line 103
    const-string p2, "exercise_route_table"

    .line 104
    .line 105
    invoke-direct {p0, p2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    new-instance p2, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 109
    .line 110
    sget-object p3, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 111
    .line 112
    invoke-direct {p2, p3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 113
    .line 114
    .line 115
    const-string p3, "parent_key"

    .line 116
    .line 117
    invoke-virtual {p2, p3, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInSQLRequestClause(Ljava/lang/String;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)V

    .line 118
    .line 119
    .line 120
    iput-object p2, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 121
    .line 122
    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    return-object p0
.end method

.method public final getExtraDataReadRequests(Ljava/lang/String;Ljava/util/List;JLjava/util/Set;ZLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Ljava/util/List;
    .registers 9

    .line 127
    invoke-static {p5, p6}, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;->getExerciseRouteReadAccessType(Ljava/util/Set;Z)I

    move-result p0

    if-nez p0, :cond_9

    .line 128
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 129
    :cond_9
    new-instance p5, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    sget-object p6, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    invoke-direct {p5, p6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    const-string v0, "uuid"

    .line 130
    invoke-static {p2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 131
    invoke-virtual {p5, v0, p2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 132
    const-string p2, "start_time"

    invoke-virtual {p5, p2, p3, p4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLaterThanTimeClause(Ljava/lang/String;J)V

    const/4 p2, 0x1

    if-ne p0, p2, :cond_3b

    .line 133
    invoke-virtual {p7, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    move-result-wide p0

    const-wide/16 p2, -0x1

    cmp-long p2, p0, p2

    if-nez p2, :cond_2e

    .line 134
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 135
    :cond_2e
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 136
    const-string p1, "app_info_id"

    invoke-virtual {p5, p1, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 137
    :cond_3b
    new-instance p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    const-string p1, "exercise_session_record_table"

    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    const-string p1, "row_id"

    .line 138
    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 139
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 140
    iput-object p5, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 141
    new-instance p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    const-string p2, "exercise_route_table"

    invoke-direct {p1, p2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 142
    new-instance p2, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    invoke-direct {p2, p6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 143
    const-string p3, "parent_key"

    invoke-virtual {p2, p3, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInSQLRequestClause(Ljava/lang/String;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)V

    .line 144
    iput-object p2, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 145
    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getExtraReadPermissions()Ljava/util/List;
    .registers 3

    .line 1
    const-string p0, "android.permission.health.READ_EXERCISE_ROUTES"

    .line 2
    .line 3
    const-string v0, "android.permission.health.WRITE_EXERCISE_ROUTE"

    .line 4
    .line 5
    const-string v1, "android.permission.health.READ_EXERCISE_ROUTE"

    .line 6
    .line 7
    invoke-static {v1, p0, v0}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final getExtraWritePermissions()Ljava/util/List;
    .registers 1

    .line 1
    const-string p0, "android.permission.health.WRITE_EXERCISE_ROUTE"

    .line 2
    .line 3
    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 5

    .line 1
    const/4 p0, 0x4

    .line 2
    new-array p0, p0, [Landroid/util/Pair;

    .line 3
    .line 4
    new-instance v0, Landroid/util/Pair;

    .line 5
    .line 6
    const-string v1, "notes"

    .line 7
    .line 8
    const-string v2, "TEXT"

    .line 9
    .line 10
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    aput-object v0, p0, v1

    .line 15
    .line 16
    new-instance v0, Landroid/util/Pair;

    .line 17
    .line 18
    const-string v1, "exercise_type"

    .line 19
    .line 20
    const-string v3, "INTEGER"

    .line 21
    .line 22
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x1

    .line 26
    aput-object v0, p0, v1

    .line 27
    .line 28
    new-instance v0, Landroid/util/Pair;

    .line 29
    .line 30
    const-string v1, "title"

    .line 31
    .line 32
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    const/4 v1, 0x2

    .line 36
    aput-object v0, p0, v1

    .line 37
    .line 38
    new-instance v0, Landroid/util/Pair;

    .line 39
    .line 40
    const-string v1, "has_route"

    .line 41
    .line 42
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    const/4 v1, 0x3

    .line 46
    aput-object v0, p0, v1

    .line 47
    .line 48
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method

.method public final getJoinForReadRequest()Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 7

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    const-string v0, "exercise_session_record_table"

    .line 4
    .line 5
    const-string v1, "exercise_laps_table"

    .line 6
    .line 7
    const-string v2, "row_id"

    .line 8
    .line 9
    const-string v3, "parent_key"

    .line 10
    .line 11
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v1, "LEFT"

    .line 15
    .line 16
    iput-object v1, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 17
    .line 18
    new-instance v4, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 19
    .line 20
    const-string v5, "exercise_segments_table"

    .line 21
    .line 22
    invoke-direct {v4, v0, v5, v2, v3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    iput-object v1, v4, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 28
    .line 29
    .line 30
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "exercise_session_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getPostUpsertCommands(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 3

    .line 1
    move-object p0, p1

    .line 2
    check-cast p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    if-nez v0, :cond_22

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    if-eqz v0, :cond_22

    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    const-string p1, "UPDATE planned_exercise_session_record_table SET completed_session_id = NULL WHERE completed_session_id = "

    .line 25
    .line 26
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0

    .line 35
    :cond_22
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    if-eqz p1, :cond_53

    .line 40
    .line 41
    new-instance p1, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v0, "UPDATE planned_exercise_session_record_table SET completed_session_id = "

    .line 44
    .line 45
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getUuid()Ljava/util/UUID;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-static {v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string v0, " WHERE uuid = "

    .line 60
    .line 61
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    return-object p0

    .line 84
    :cond_53
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 85
    .line 86
    return-object p0
.end method

.method public final getReadRequestsForRecordsModifiedByDeletion(Ljava/util/UUID;)Ljava/util/List;
    .registers 6

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/16 v0, 0x28

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 12
    .line 13
    new-instance v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 14
    .line 15
    const-string v1, "planned_exercise_session_record_table"

    .line 16
    .line 17
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string v1, "uuid"

    .line 21
    .line 22
    const-string v2, "app_info_id"

    .line 23
    .line 24
    const-string v3, "completed_session_id"

    .line 25
    .line 26
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 35
    .line 36
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 37
    .line 38
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 39
    .line 40
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 41
    .line 42
    .line 43
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-virtual {v1, v3, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 51
    .line 52
    new-instance p1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 53
    .line 54
    invoke-direct {p1, v0, p0}, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;)V

    .line 55
    .line 56
    .line 57
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0
.end method

.method public final getReadRequestsForRecordsModifiedByUpsertion(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 7

    .line 1
    new-instance p0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 7
    .line 8
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const/16 v1, 0x28

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    if-eqz v1, :cond_26

    .line 25
    .line 26
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper$1;

    .line 27
    .line 28
    invoke-direct {v1, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper$1;-><init>(Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;)V

    .line 29
    .line 30
    .line 31
    new-instance v2, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 32
    .line 33
    invoke-direct {v2, v1, v0}, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;)V

    .line 34
    .line 35
    .line 36
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    :cond_26
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 40
    .line 41
    const-string v2, "planned_exercise_session_record_table"

    .line 42
    .line 43
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const-string v2, "uuid"

    .line 47
    .line 48
    const-string v3, "app_info_id"

    .line 49
    .line 50
    const-string v4, "completed_session_id"

    .line 51
    .line 52
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    iput-object v2, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 61
    .line 62
    new-instance v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 63
    .line 64
    sget-object v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 65
    .line 66
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getUuid()Ljava/util/UUID;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-virtual {v2, v4, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    iput-object v2, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 81
    .line 82
    new-instance p1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 83
    .line 84
    invoke-direct {p1, v1, v0}, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;)V

    .line 85
    .line 86
    .line 87
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    return-object p0
.end method

.method public final getRequiredExtraWritePermissions(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 2

    .line 1
    check-cast p1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRoute()Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_f

    .line 8
    .line 9
    const-string p0, "android.permission.health.WRITE_EXERCISE_ROUTE"

    .line 10
    .line 11
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_f
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 17
    .line 18
    return-object p0
.end method

.method public final logReadMetrics(Landroid/health/HealthFitnessStatsLog;Ljava/util/List;Ljava/lang/String;)V
    .registers 5

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;->getNumberOfRecordsWithExerciseRoutes(Ljava/util/List;)I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    if-nez p0, :cond_a

    .line 9
    .line 10
    return-void

    .line 11
    :cond_a
    const/16 p2, 0x28e

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-virtual {p1, p2, v0, p3, p0}, Landroid/health/HealthFitnessStatsLog;->write(IILjava/lang/String;I)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final logUpsertMetrics(Landroid/health/HealthFitnessStatsLog;Ljava/util/List;Ljava/lang/String;)V
    .registers 5

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;->getNumberOfRecordsWithExerciseRoutes(Ljava/util/List;)I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    if-nez p0, :cond_d

    .line 12
    .line 13
    return-void

    .line 14
    :cond_d
    const/16 p2, 0x28e

    .line 15
    .line 16
    const/4 v0, 0x1

    .line 17
    invoke-virtual {p1, p2, v0, p3, p0}, Landroid/health/HealthFitnessStatsLog;->write(IILjava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 4

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 2
    .line 3
    const-string p0, "notes"

    .line 4
    .line 5
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getExerciseType()I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-string v0, "exercise_type"

    .line 21
    .line 22
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 23
    .line 24
    .line 25
    const-string p0, "title"

    .line 26
    .line 27
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->hasRoute()Z

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    const-string v0, "has_route"

    .line 43
    .line 44
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    const-string v0, "planned_exercise_session_id"

    .line 52
    .line 53
    if-eqz p0, :cond_42

    .line 54
    .line 55
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertUUIDToBytes(Ljava/util/UUID;)[B

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 64
    .line 65
    .line 66
    goto :goto_45

    .line 67
    :cond_42
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    :goto_45
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    .line 71
    .line 72
    .line 73
    move-result p0

    .line 74
    if-eqz p0, :cond_58

    .line 75
    .line 76
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRateOfPerceivedExertion()F

    .line 77
    .line 78
    .line 79
    move-result p0

    .line 80
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    const-string p2, "session_rate_of_perceived_exertion"

    .line 85
    .line 86
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 87
    .line 88
    .line 89
    :cond_58
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 9

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const-string v1, "notes"

    .line 11
    .line 12
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {p0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 21
    .line 22
    .line 23
    const-string v1, "exercise_type"

    .line 24
    .line 25
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    invoke-virtual {p0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseType(I)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 34
    .line 35
    .line 36
    const-string v1, "title"

    .line 37
    .line 38
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-virtual {p0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 47
    .line 48
    .line 49
    const-string v1, "has_route"

    .line 50
    .line 51
    invoke-static {p1, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getIntegerAndConvertToBoolean(Landroid/database/Cursor;Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    invoke-virtual {p0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setHasRoute(Z)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 56
    .line 57
    .line 58
    const-string v1, "planned_exercise_session_id"

    .line 59
    .line 60
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    move-result v2

    .line 64
    invoke-interface {p1, v2}, Landroid/database/Cursor;->isNull(I)Z

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    if-nez v2, :cond_54

    .line 69
    .line 70
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-virtual {p0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setPlannedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 83
    .line 84
    .line 85
    :cond_54
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    .line 86
    .line 87
    .line 88
    move-result v1

    .line 89
    if-eqz v1, :cond_72

    .line 90
    .line 91
    const-string v1, "session_rate_of_perceived_exertion"

    .line 92
    .line 93
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    invoke-interface {p1, v2}, Landroid/database/Cursor;->isNull(I)Z

    .line 98
    .line 99
    .line 100
    move-result v2

    .line 101
    if-nez v2, :cond_72

    .line 102
    .line 103
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getDouble(I)D

    .line 108
    .line 109
    .line 110
    move-result-wide v1

    .line 111
    double-to-float v1, v1

    .line 112
    invoke-virtual {p0, v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 113
    .line 114
    .line 115
    :cond_72
    new-instance v1, Landroid/util/ArraySet;

    .line 116
    .line 117
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 118
    .line 119
    .line 120
    new-instance v2, Landroid/util/ArraySet;

    .line 121
    .line 122
    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 123
    .line 124
    .line 125
    :cond_7c
    const-string v3, "lap_start_time"

    .line 126
    .line 127
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    invoke-interface {p1, v4}, Landroid/database/Cursor;->isNull(I)Z

    .line 132
    .line 133
    .line 134
    move-result v4

    .line 135
    if-eqz v4, :cond_89

    .line 136
    .line 137
    goto :goto_b9

    .line 138
    :cond_89
    new-instance v4, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 139
    .line 140
    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;-><init>()V

    .line 141
    .line 142
    .line 143
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 144
    .line 145
    .line 146
    move-result v3

    .line 147
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 148
    .line 149
    .line 150
    move-result-wide v5

    .line 151
    invoke-virtual {v4, v5, v6}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 152
    .line 153
    .line 154
    move-result-object v3

    .line 155
    const-string v4, "lap_end_time"

    .line 156
    .line 157
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 162
    .line 163
    .line 164
    move-result-wide v4

    .line 165
    invoke-virtual {v3, v4, v5}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 166
    .line 167
    .line 168
    move-result-object v3

    .line 169
    const-string v4, "lap_length"

    .line 170
    .line 171
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 172
    .line 173
    .line 174
    move-result v4

    .line 175
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getDouble(I)D

    .line 176
    .line 177
    .line 178
    move-result-wide v4

    .line 179
    invoke-virtual {v3, v4, v5}, Landroid/health/connect/internal/datatypes/ExerciseLapInternal;->setLength(D)Landroid/health/connect/internal/datatypes/ExerciseLapInternal;

    .line 180
    .line 181
    .line 182
    move-result-object v3

    .line 183
    invoke-virtual {v1, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    :goto_b9
    const-string v3, "segment_start_time"

    .line 187
    .line 188
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 189
    .line 190
    .line 191
    move-result v4

    .line 192
    invoke-interface {p1, v4}, Landroid/database/Cursor;->isNull(I)Z

    .line 193
    .line 194
    .line 195
    move-result v4

    .line 196
    if-eqz v4, :cond_c7

    .line 197
    .line 198
    goto/16 :goto_151

    .line 199
    .line 200
    :cond_c7
    new-instance v4, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 201
    .line 202
    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;-><init>()V

    .line 203
    .line 204
    .line 205
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 206
    .line 207
    .line 208
    move-result v3

    .line 209
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 210
    .line 211
    .line 212
    move-result-wide v5

    .line 213
    invoke-virtual {v4, v5, v6}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 214
    .line 215
    .line 216
    move-result-object v3

    .line 217
    const-string v4, "segment_end_time"

    .line 218
    .line 219
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 220
    .line 221
    .line 222
    move-result v4

    .line 223
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 224
    .line 225
    .line 226
    move-result-wide v4

    .line 227
    invoke-virtual {v3, v4, v5}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 228
    .line 229
    .line 230
    move-result-object v3

    .line 231
    const-string v4, "segment_type"

    .line 232
    .line 233
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 234
    .line 235
    .line 236
    move-result v4

    .line 237
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 238
    .line 239
    .line 240
    move-result v4

    .line 241
    invoke-virtual {v3, v4}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSegmentType(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 242
    .line 243
    .line 244
    move-result-object v3

    .line 245
    const-string v4, "repetitions_count"

    .line 246
    .line 247
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 248
    .line 249
    .line 250
    move-result v4

    .line 251
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 252
    .line 253
    .line 254
    move-result v4

    .line 255
    invoke-virtual {v3, v4}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRepetitionsCount(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 256
    .line 257
    .line 258
    move-result-object v3

    .line 259
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isExerciseSegmentImprovementsEnabled()Z

    .line 260
    .line 261
    .line 262
    move-result v4

    .line 263
    if-eqz v4, :cond_14e

    .line 264
    .line 265
    const-string v4, "weight_grams"

    .line 266
    .line 267
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 268
    .line 269
    .line 270
    move-result v5

    .line 271
    invoke-interface {p1, v5}, Landroid/database/Cursor;->isNull(I)Z

    .line 272
    .line 273
    .line 274
    move-result v5

    .line 275
    if-nez v5, :cond_11f

    .line 276
    .line 277
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 278
    .line 279
    .line 280
    move-result v4

    .line 281
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getDouble(I)D

    .line 282
    .line 283
    .line 284
    move-result-wide v4

    .line 285
    invoke-virtual {v3, v4, v5}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setWeightGrams(D)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 286
    .line 287
    .line 288
    :cond_11f
    const-string v4, "set_index"

    .line 289
    .line 290
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 291
    .line 292
    .line 293
    move-result v5

    .line 294
    invoke-interface {p1, v5}, Landroid/database/Cursor;->isNull(I)Z

    .line 295
    .line 296
    .line 297
    move-result v5

    .line 298
    if-nez v5, :cond_136

    .line 299
    .line 300
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 301
    .line 302
    .line 303
    move-result v4

    .line 304
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 305
    .line 306
    .line 307
    move-result v4

    .line 308
    invoke-virtual {v3, v4}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setSetIndex(I)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 309
    .line 310
    .line 311
    :cond_136
    const-string v4, "rate_of_perceived_exertion"

    .line 312
    .line 313
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 314
    .line 315
    .line 316
    move-result v5

    .line 317
    invoke-interface {p1, v5}, Landroid/database/Cursor;->isNull(I)Z

    .line 318
    .line 319
    .line 320
    move-result v5

    .line 321
    if-nez v5, :cond_14e

    .line 322
    .line 323
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 324
    .line 325
    .line 326
    move-result v4

    .line 327
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getDouble(I)D

    .line 328
    .line 329
    .line 330
    move-result-wide v4

    .line 331
    double-to-float v4, v4

    .line 332
    invoke-virtual {v3, v4}, Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;->setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSegmentInternal;

    .line 333
    .line 334
    .line 335
    :cond_14e
    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    :goto_151
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 339
    .line 340
    .line 341
    move-result v3

    .line 342
    if-eqz v3, :cond_16b

    .line 343
    .line 344
    const-string v3, "uuid"

    .line 345
    .line 346
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 347
    .line 348
    .line 349
    move-result v3

    .line 350
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getBlob(I)[B

    .line 351
    .line 352
    .line 353
    move-result-object v3

    .line 354
    invoke-static {v3}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 355
    .line 356
    .line 357
    move-result-object v3

    .line 358
    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 359
    .line 360
    .line 361
    move-result v3

    .line 362
    if-nez v3, :cond_7c

    .line 363
    .line 364
    :cond_16b
    invoke-interface {p1}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 365
    .line 366
    .line 367
    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    .line 368
    .line 369
    .line 370
    move-result p1

    .line 371
    if-nez p1, :cond_17f

    .line 372
    .line 373
    invoke-virtual {v1}, Landroid/util/ArraySet;->stream()Ljava/util/stream/Stream;

    .line 374
    .line 375
    .line 376
    move-result-object p1

    .line 377
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 378
    .line 379
    .line 380
    move-result-object p1

    .line 381
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseLaps(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 382
    .line 383
    .line 384
    :cond_17f
    invoke-virtual {v2}, Landroid/util/ArraySet;->isEmpty()Z

    .line 385
    .line 386
    .line 387
    move-result p1

    .line 388
    if-nez p1, :cond_190

    .line 389
    .line 390
    invoke-virtual {v2}, Landroid/util/ArraySet;->stream()Ljava/util/stream/Stream;

    .line 391
    .line 392
    .line 393
    move-result-object p1

    .line 394
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 395
    .line 396
    .line 397
    move-result-object p1

    .line 398
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseSegments(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 399
    .line 400
    .line 401
    :cond_190
    return-object p0
.end method

.method public final readExtraData(Landroid/database/Cursor;Ljava/util/List;)V
    .registers 6

    .line 1
    new-instance p0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-direct {p0, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 8
    .line 9
    .line 10
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    :goto_d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_25

    .line 19
    .line 20
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 25
    .line 26
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getRowId()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    goto :goto_d

    .line 38
    :cond_25
    :goto_25
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 39
    .line 40
    .line 41
    move-result p2

    .line 42
    if-eqz p2, :cond_9a

    .line 43
    .line 44
    const-string p2, "parent_key"

    .line 45
    .line 46
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    move-result p2

    .line 50
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    .line 51
    .line 52
    .line 53
    move-result p2

    .line 54
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    check-cast p2, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 63
    .line 64
    if-eqz p2, :cond_25

    .line 65
    .line 66
    new-instance v0, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 67
    .line 68
    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;-><init>()V

    .line 69
    .line 70
    .line 71
    const-string v1, "timestamp_millis"

    .line 72
    .line 73
    invoke-static {p1, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorLong(Landroid/database/Cursor;Ljava/lang/String;)J

    .line 74
    .line 75
    .line 76
    move-result-wide v1

    .line 77
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setTime(J)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    const-string v1, "latitude"

    .line 82
    .line 83
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getDouble(I)D

    .line 88
    .line 89
    .line 90
    move-result-wide v1

    .line 91
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setLatitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    const-string v1, "longitude"

    .line 96
    .line 97
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getDouble(I)D

    .line 102
    .line 103
    .line 104
    move-result-wide v1

    .line 105
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setLongitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    const-string v1, "horizontal_accuracy"

    .line 110
    .line 111
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    move-result v1

    .line 115
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getDouble(I)D

    .line 116
    .line 117
    .line 118
    move-result-wide v1

    .line 119
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setHorizontalAccuracy(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    const-string v1, "vertical_accuracy"

    .line 124
    .line 125
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 126
    .line 127
    .line 128
    move-result v1

    .line 129
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getDouble(I)D

    .line 130
    .line 131
    .line 132
    move-result-wide v1

    .line 133
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setVerticalAccuracy(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    const-string v1, "altitude"

    .line 138
    .line 139
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 140
    .line 141
    .line 142
    move-result v1

    .line 143
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getDouble(I)D

    .line 144
    .line 145
    .line 146
    move-result-wide v1

    .line 147
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;->setAltitude(D)Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    invoke-virtual {p2, v0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->addRouteLocation(Landroid/health/connect/internal/datatypes/ExerciseRouteInternal$LocationInternal;)V

    .line 152
    .line 153
    .line 154
    goto :goto_25

    .line 155
    :cond_9a
    return-void
.end method

.method public final updateUpsertValuesIfRequired(Landroid/content/ContentValues;Landroid/util/ArrayMap;)V
    .registers 4

    .line 1
    if-eqz p2, :cond_1d

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_9

    .line 8
    .line 9
    goto :goto_1d

    .line 10
    :cond_9
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 11
    .line 12
    const-string v0, "android.permission.health.WRITE_EXERCISE_ROUTE"

    .line 13
    .line 14
    invoke-virtual {p2, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-eqz p0, :cond_18

    .line 23
    .line 24
    return-void

    .line 25
    :cond_18
    const-string p0, "has_route"

    .line 26
    .line 27
    invoke-virtual {p1, p0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    :cond_1d
    :goto_1d
    return-void
.end method
