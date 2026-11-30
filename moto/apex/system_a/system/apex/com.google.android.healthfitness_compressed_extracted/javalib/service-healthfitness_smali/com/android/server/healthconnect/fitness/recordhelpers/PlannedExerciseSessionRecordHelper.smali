.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/PlannedExerciseSessionRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    const/16 v0, 0x28

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final getChildTableCreateRequests()Ljava/util/List;
    .registers 18

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    new-array v2, v1, [Landroid/util/Pair;

    .line 5
    .line 6
    new-instance v3, Landroid/util/Pair;

    .line 7
    .line 8
    const-string v4, "block_row_id"

    .line 9
    .line 10
    const-string v5, "INTEGER PRIMARY KEY AUTOINCREMENT"

    .line 11
    .line 12
    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    const/4 v6, 0x0

    .line 16
    aput-object v3, v2, v6

    .line 17
    .line 18
    new-instance v3, Landroid/util/Pair;

    .line 19
    .line 20
    const-string v7, "block_parent_id"

    .line 21
    .line 22
    const-string v8, "INTEGER NOT NULL"

    .line 23
    .line 24
    invoke-direct {v3, v7, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    const/4 v9, 0x1

    .line 28
    aput-object v3, v2, v9

    .line 29
    .line 30
    new-instance v3, Landroid/util/Pair;

    .line 31
    .line 32
    const-string v10, "block_description"

    .line 33
    .line 34
    const-string v11, "TEXT"

    .line 35
    .line 36
    invoke-direct {v3, v10, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    const/4 v10, 0x2

    .line 40
    aput-object v3, v2, v10

    .line 41
    .line 42
    new-instance v3, Landroid/util/Pair;

    .line 43
    .line 44
    const-string v12, "repetitions"

    .line 45
    .line 46
    invoke-direct {v3, v12, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    const/4 v12, 0x3

    .line 50
    aput-object v3, v2, v12

    .line 51
    .line 52
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    const-string v3, "planned_exercise_session_blocks_table"

    .line 57
    .line 58
    invoke-direct {v0, v3, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 59
    .line 60
    .line 61
    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    const-string v7, "row_id"

    .line 66
    .line 67
    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 68
    .line 69
    .line 70
    move-result-object v7

    .line 71
    const-string v13, "planned_exercise_session_record_table"

    .line 72
    .line 73
    invoke-virtual {v0, v13, v2, v7}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 74
    .line 75
    .line 76
    new-instance v2, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 77
    .line 78
    const/4 v7, 0x5

    .line 79
    new-array v13, v7, [Landroid/util/Pair;

    .line 80
    .line 81
    new-instance v14, Landroid/util/Pair;

    .line 82
    .line 83
    const-string v15, "step_row_id"

    .line 84
    .line 85
    invoke-direct {v14, v15, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    aput-object v14, v13, v6

    .line 89
    .line 90
    new-instance v14, Landroid/util/Pair;

    .line 91
    .line 92
    move/from16 p0, v1

    .line 93
    .line 94
    const-string v1, "step_parent_id"

    .line 95
    .line 96
    invoke-direct {v14, v1, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    aput-object v14, v13, v9

    .line 100
    .line 101
    new-instance v14, Landroid/util/Pair;

    .line 102
    .line 103
    move/from16 v16, v6

    .line 104
    .line 105
    const-string v6, "step_description"

    .line 106
    .line 107
    invoke-direct {v14, v6, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 108
    .line 109
    .line 110
    aput-object v14, v13, v10

    .line 111
    .line 112
    new-instance v6, Landroid/util/Pair;

    .line 113
    .line 114
    const-string v11, "category"

    .line 115
    .line 116
    invoke-direct {v6, v11, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    aput-object v6, v13, v12

    .line 120
    .line 121
    new-instance v6, Landroid/util/Pair;

    .line 122
    .line 123
    const-string v11, "step_exercise_type"

    .line 124
    .line 125
    invoke-direct {v6, v11, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    aput-object v6, v13, p0

    .line 129
    .line 130
    invoke-static {v13}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 131
    .line 132
    .line 133
    move-result-object v6

    .line 134
    const-string v11, "planned_exercise_session_steps_table"

    .line 135
    .line 136
    invoke-direct {v2, v11, v6}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 137
    .line 138
    .line 139
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 140
    .line 141
    .line 142
    move-result-object v1

    .line 143
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    invoke-virtual {v2, v3, v1, v4}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 148
    .line 149
    .line 150
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 151
    .line 152
    new-array v3, v7, [Landroid/util/Pair;

    .line 153
    .line 154
    new-instance v4, Landroid/util/Pair;

    .line 155
    .line 156
    const-string v6, "goal_row_id"

    .line 157
    .line 158
    invoke-direct {v4, v6, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 159
    .line 160
    .line 161
    aput-object v4, v3, v16

    .line 162
    .line 163
    new-instance v4, Landroid/util/Pair;

    .line 164
    .line 165
    const-string v5, "goal_parent_id"

    .line 166
    .line 167
    invoke-direct {v4, v5, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 168
    .line 169
    .line 170
    aput-object v4, v3, v9

    .line 171
    .line 172
    new-instance v4, Landroid/util/Pair;

    .line 173
    .line 174
    const-string v6, "type_id"

    .line 175
    .line 176
    invoke-direct {v4, v6, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 177
    .line 178
    .line 179
    aput-object v4, v3, v10

    .line 180
    .line 181
    new-instance v4, Landroid/util/Pair;

    .line 182
    .line 183
    const-string v6, "goal_min"

    .line 184
    .line 185
    const-string v7, "BLOB"

    .line 186
    .line 187
    invoke-direct {v4, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 188
    .line 189
    .line 190
    aput-object v4, v3, v12

    .line 191
    .line 192
    new-instance v4, Landroid/util/Pair;

    .line 193
    .line 194
    const-string v6, "goal_max"

    .line 195
    .line 196
    invoke-direct {v4, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 197
    .line 198
    .line 199
    aput-object v4, v3, p0

    .line 200
    .line 201
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 202
    .line 203
    .line 204
    move-result-object v3

    .line 205
    const-string v4, "planned_exercise_session_goals_table"

    .line 206
    .line 207
    invoke-direct {v1, v4, v3}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 208
    .line 209
    .line 210
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 211
    .line 212
    .line 213
    move-result-object v3

    .line 214
    invoke-static {v15}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 215
    .line 216
    .line 217
    move-result-object v4

    .line 218
    invoke-virtual {v1, v11, v3, v4}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 219
    .line 220
    .line 221
    filled-new-array {v0, v2, v1}, [Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 222
    .line 223
    .line 224
    move-result-object v0

    .line 225
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 226
    .line 227
    .line 228
    move-result-object v0

    .line 229
    return-object v0
.end method

.method public final getChildTableUpsertRequests(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 20

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    check-cast v0, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 4
    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getExerciseBlocks()Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_265

    .line 23
    .line 24
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;

    .line 29
    .line 30
    new-instance v3, Landroid/content/ContentValues;

    .line 31
    .line 32
    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->getRepetitions()I

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    const-string v5, "repetitions"

    .line 44
    .line 45
    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 46
    .line 47
    .line 48
    const-string v4, "block_description"

    .line 49
    .line 50
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->getDescription()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    new-instance v4, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 58
    .line 59
    const-string v5, "planned_exercise_session_blocks_table"

    .line 60
    .line 61
    invoke-direct {v4, v5, v3}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 62
    .line 63
    .line 64
    const-string v3, "block_parent_id"

    .line 65
    .line 66
    iput-object v3, v4, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 67
    .line 68
    new-instance v3, Ljava/util/ArrayList;

    .line 69
    .line 70
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->getExerciseSteps()Ljava/util/List;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    :goto_50
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 82
    .line 83
    .line 84
    move-result v5

    .line 85
    if-eqz v5, :cond_25e

    .line 86
    .line 87
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    check-cast v5, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;

    .line 92
    .line 93
    new-instance v6, Landroid/content/ContentValues;

    .line 94
    .line 95
    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 96
    .line 97
    .line 98
    const-string v7, "step_description"

    .line 99
    .line 100
    invoke-virtual {v5}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getDescription()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v8

    .line 104
    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {v5}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getExerciseCategory()I

    .line 108
    .line 109
    .line 110
    move-result v7

    .line 111
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 112
    .line 113
    .line 114
    move-result-object v7

    .line 115
    const-string v8, "category"

    .line 116
    .line 117
    invoke-virtual {v6, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v5}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getExerciseType()I

    .line 121
    .line 122
    .line 123
    move-result v7

    .line 124
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object v7

    .line 128
    const-string v8, "step_exercise_type"

    .line 129
    .line 130
    invoke-virtual {v6, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 131
    .line 132
    .line 133
    new-instance v7, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 134
    .line 135
    const-string v8, "planned_exercise_session_steps_table"

    .line 136
    .line 137
    invoke-direct {v7, v8, v6}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 138
    .line 139
    .line 140
    const-string v6, "step_parent_id"

    .line 141
    .line 142
    iput-object v6, v7, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 143
    .line 144
    new-instance v6, Ljava/util/ArrayList;

    .line 145
    .line 146
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v5}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getCompletionGoal()Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal;

    .line 150
    .line 151
    .line 152
    move-result-object v8

    .line 153
    new-instance v9, Landroid/content/ContentValues;

    .line 154
    .line 155
    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal;->getTypeId()I

    .line 159
    .line 160
    .line 161
    move-result v10

    .line 162
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    .line 164
    .line 165
    move-result-object v10

    .line 166
    const-string v11, "type_id"

    .line 167
    .line 168
    invoke-virtual {v9, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 169
    .line 170
    .line 171
    instance-of v10, v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;

    .line 172
    .line 173
    const-string v12, "goal_min"

    .line 174
    .line 175
    if-eqz v10, :cond_c3

    .line 176
    .line 177
    check-cast v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;

    .line 178
    .line 179
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;->getDistance()Landroid/health/connect/datatypes/units/Length;

    .line 180
    .line 181
    .line 182
    move-result-object v8

    .line 183
    invoke-virtual {v8}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    .line 184
    .line 185
    .line 186
    move-result-wide v13

    .line 187
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 188
    .line 189
    .line 190
    move-result-object v8

    .line 191
    invoke-virtual {v9, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 192
    .line 193
    .line 194
    goto/16 :goto_16b

    .line 195
    .line 196
    :cond_c3
    instance-of v10, v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;

    .line 197
    .line 198
    if-eqz v10, :cond_d6

    .line 199
    .line 200
    check-cast v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;

    .line 201
    .line 202
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;->getSteps()I

    .line 203
    .line 204
    .line 205
    move-result v8

    .line 206
    invoke-static {v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertIntToBytes(I)[B

    .line 207
    .line 208
    .line 209
    move-result-object v8

    .line 210
    invoke-virtual {v9, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 211
    .line 212
    .line 213
    goto/16 :goto_16b

    .line 214
    .line 215
    :cond_d6
    instance-of v10, v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;

    .line 216
    .line 217
    const/16 v13, 0x8

    .line 218
    .line 219
    if-eqz v10, :cond_f8

    .line 220
    .line 221
    check-cast v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;

    .line 222
    .line 223
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;->getDuration()Ljava/time/Duration;

    .line 224
    .line 225
    .line 226
    move-result-object v8

    .line 227
    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    .line 228
    .line 229
    .line 230
    move-result-wide v14

    .line 231
    new-array v8, v13, [B

    .line 232
    .line 233
    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 234
    .line 235
    .line 236
    move-result-object v8

    .line 237
    invoke-virtual {v8, v14, v15}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 238
    .line 239
    .line 240
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    .line 241
    .line 242
    .line 243
    move-result-object v8

    .line 244
    invoke-virtual {v9, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 245
    .line 246
    .line 247
    goto/16 :goto_16b

    .line 248
    .line 249
    :cond_f8
    instance-of v10, v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;

    .line 250
    .line 251
    if-eqz v10, :cond_10a

    .line 252
    .line 253
    check-cast v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;

    .line 254
    .line 255
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;->getReps()I

    .line 256
    .line 257
    .line 258
    move-result v8

    .line 259
    invoke-static {v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertIntToBytes(I)[B

    .line 260
    .line 261
    .line 262
    move-result-object v8

    .line 263
    invoke-virtual {v9, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 264
    .line 265
    .line 266
    goto :goto_16b

    .line 267
    :cond_10a
    instance-of v10, v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;

    .line 268
    .line 269
    if-eqz v10, :cond_120

    .line 270
    .line 271
    check-cast v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;

    .line 272
    .line 273
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;->getTotalCalories()Landroid/health/connect/datatypes/units/Energy;

    .line 274
    .line 275
    .line 276
    move-result-object v8

    .line 277
    invoke-virtual {v8}, Landroid/health/connect/datatypes/units/Energy;->getInCalories()D

    .line 278
    .line 279
    .line 280
    move-result-wide v13

    .line 281
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 282
    .line 283
    .line 284
    move-result-object v8

    .line 285
    invoke-virtual {v9, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 286
    .line 287
    .line 288
    goto :goto_16b

    .line 289
    :cond_120
    instance-of v10, v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;

    .line 290
    .line 291
    if-eqz v10, :cond_136

    .line 292
    .line 293
    check-cast v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;

    .line 294
    .line 295
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;->getActiveCalories()Landroid/health/connect/datatypes/units/Energy;

    .line 296
    .line 297
    .line 298
    move-result-object v8

    .line 299
    invoke-virtual {v8}, Landroid/health/connect/datatypes/units/Energy;->getInCalories()D

    .line 300
    .line 301
    .line 302
    move-result-wide v13

    .line 303
    invoke-static {v13, v14}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 304
    .line 305
    .line 306
    move-result-object v8

    .line 307
    invoke-virtual {v9, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 308
    .line 309
    .line 310
    goto :goto_16b

    .line 311
    :cond_136
    instance-of v10, v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;

    .line 312
    .line 313
    if-eqz v10, :cond_16b

    .line 314
    .line 315
    check-cast v8, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;

    .line 316
    .line 317
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;->getDistance()Landroid/health/connect/datatypes/units/Length;

    .line 318
    .line 319
    .line 320
    move-result-object v10

    .line 321
    invoke-virtual {v10}, Landroid/health/connect/datatypes/units/Length;->getInMeters()D

    .line 322
    .line 323
    .line 324
    move-result-wide v14

    .line 325
    invoke-static {v14, v15}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 326
    .line 327
    .line 328
    move-result-object v10

    .line 329
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;->getDuration()Ljava/time/Duration;

    .line 330
    .line 331
    .line 332
    move-result-object v8

    .line 333
    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    .line 334
    .line 335
    .line 336
    move-result-wide v14

    .line 337
    new-array v8, v13, [B

    .line 338
    .line 339
    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 340
    .line 341
    .line 342
    move-result-object v8

    .line 343
    invoke-virtual {v8, v14, v15}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 344
    .line 345
    .line 346
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    .line 347
    .line 348
    .line 349
    move-result-object v8

    .line 350
    const/16 v14, 0x10

    .line 351
    .line 352
    new-array v14, v14, [B

    .line 353
    .line 354
    const/4 v15, 0x0

    .line 355
    invoke-static {v10, v15, v14, v15, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 356
    .line 357
    .line 358
    invoke-static {v8, v15, v14, v13, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 359
    .line 360
    .line 361
    invoke-virtual {v9, v12, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 362
    .line 363
    .line 364
    :cond_16b
    :goto_16b
    new-instance v8, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 365
    .line 366
    const-string v10, "planned_exercise_session_goals_table"

    .line 367
    .line 368
    invoke-direct {v8, v10, v9}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 369
    .line 370
    .line 371
    const-string v9, "goal_parent_id"

    .line 372
    .line 373
    iput-object v9, v8, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 374
    .line 375
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    .line 377
    .line 378
    invoke-virtual {v5}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->getPerformanceGoals()Ljava/util/List;

    .line 379
    .line 380
    .line 381
    move-result-object v5

    .line 382
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 383
    .line 384
    .line 385
    move-result-object v5

    .line 386
    :goto_181
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 387
    .line 388
    .line 389
    move-result v8

    .line 390
    if-eqz v8, :cond_257

    .line 391
    .line 392
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 393
    .line 394
    .line 395
    move-result-object v8

    .line 396
    check-cast v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal;

    .line 397
    .line 398
    new-instance v13, Landroid/content/ContentValues;

    .line 399
    .line 400
    invoke-direct {v13}, Landroid/content/ContentValues;-><init>()V

    .line 401
    .line 402
    .line 403
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal;->getTypeId()I

    .line 404
    .line 405
    .line 406
    move-result v14

    .line 407
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 408
    .line 409
    .line 410
    move-result-object v14

    .line 411
    invoke-virtual {v13, v11, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 412
    .line 413
    .line 414
    instance-of v14, v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;

    .line 415
    .line 416
    const-string v15, "goal_max"

    .line 417
    .line 418
    if-eqz v14, :cond_1c5

    .line 419
    .line 420
    check-cast v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;

    .line 421
    .line 422
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;->getMinPower()Landroid/health/connect/datatypes/units/Power;

    .line 423
    .line 424
    .line 425
    move-result-object v14

    .line 426
    invoke-virtual {v14}, Landroid/health/connect/datatypes/units/Power;->getInWatts()D

    .line 427
    .line 428
    .line 429
    move-result-wide v16

    .line 430
    invoke-static/range {v16 .. v17}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 431
    .line 432
    .line 433
    move-result-object v14

    .line 434
    invoke-virtual {v13, v12, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 435
    .line 436
    .line 437
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;->getMaxPower()Landroid/health/connect/datatypes/units/Power;

    .line 438
    .line 439
    .line 440
    move-result-object v8

    .line 441
    invoke-virtual {v8}, Landroid/health/connect/datatypes/units/Power;->getInWatts()D

    .line 442
    .line 443
    .line 444
    move-result-wide v16

    .line 445
    invoke-static/range {v16 .. v17}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 446
    .line 447
    .line 448
    move-result-object v8

    .line 449
    invoke-virtual {v13, v15, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 450
    .line 451
    .line 452
    goto/16 :goto_24b

    .line 453
    .line 454
    :cond_1c5
    instance-of v14, v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;

    .line 455
    .line 456
    if-eqz v14, :cond_1ea

    .line 457
    .line 458
    check-cast v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;

    .line 459
    .line 460
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;->getMinSpeed()Landroid/health/connect/datatypes/units/Velocity;

    .line 461
    .line 462
    .line 463
    move-result-object v14

    .line 464
    invoke-virtual {v14}, Landroid/health/connect/datatypes/units/Velocity;->getInMetersPerSecond()D

    .line 465
    .line 466
    .line 467
    move-result-wide v16

    .line 468
    invoke-static/range {v16 .. v17}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 469
    .line 470
    .line 471
    move-result-object v14

    .line 472
    invoke-virtual {v13, v12, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 473
    .line 474
    .line 475
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;->getMaxSpeed()Landroid/health/connect/datatypes/units/Velocity;

    .line 476
    .line 477
    .line 478
    move-result-object v8

    .line 479
    invoke-virtual {v8}, Landroid/health/connect/datatypes/units/Velocity;->getInMetersPerSecond()D

    .line 480
    .line 481
    .line 482
    move-result-wide v16

    .line 483
    invoke-static/range {v16 .. v17}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 484
    .line 485
    .line 486
    move-result-object v8

    .line 487
    invoke-virtual {v13, v15, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 488
    .line 489
    .line 490
    goto :goto_24b

    .line 491
    :cond_1ea
    instance-of v14, v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;

    .line 492
    .line 493
    if-eqz v14, :cond_207

    .line 494
    .line 495
    check-cast v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;

    .line 496
    .line 497
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;->getMinRpm()D

    .line 498
    .line 499
    .line 500
    move-result-wide v16

    .line 501
    invoke-static/range {v16 .. v17}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 502
    .line 503
    .line 504
    move-result-object v14

    .line 505
    invoke-virtual {v13, v12, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 506
    .line 507
    .line 508
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;->getMaxRpm()D

    .line 509
    .line 510
    .line 511
    move-result-wide v16

    .line 512
    invoke-static/range {v16 .. v17}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 513
    .line 514
    .line 515
    move-result-object v8

    .line 516
    invoke-virtual {v13, v15, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 517
    .line 518
    .line 519
    goto :goto_24b

    .line 520
    :cond_207
    instance-of v14, v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;

    .line 521
    .line 522
    if-eqz v14, :cond_224

    .line 523
    .line 524
    check-cast v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;

    .line 525
    .line 526
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;->getMinBpm()I

    .line 527
    .line 528
    .line 529
    move-result v14

    .line 530
    invoke-static {v14}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertIntToBytes(I)[B

    .line 531
    .line 532
    .line 533
    move-result-object v14

    .line 534
    invoke-virtual {v13, v12, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 535
    .line 536
    .line 537
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;->getMaxBpm()I

    .line 538
    .line 539
    .line 540
    move-result v8

    .line 541
    invoke-static {v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertIntToBytes(I)[B

    .line 542
    .line 543
    .line 544
    move-result-object v8

    .line 545
    invoke-virtual {v13, v15, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 546
    .line 547
    .line 548
    goto :goto_24b

    .line 549
    :cond_224
    instance-of v14, v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;

    .line 550
    .line 551
    if-eqz v14, :cond_23a

    .line 552
    .line 553
    check-cast v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;

    .line 554
    .line 555
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;->getMass()Landroid/health/connect/datatypes/units/Mass;

    .line 556
    .line 557
    .line 558
    move-result-object v8

    .line 559
    invoke-virtual {v8}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    .line 560
    .line 561
    .line 562
    move-result-wide v14

    .line 563
    invoke-static {v14, v15}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertDoubleToBytes(D)[B

    .line 564
    .line 565
    .line 566
    move-result-object v8

    .line 567
    invoke-virtual {v13, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 568
    .line 569
    .line 570
    goto :goto_24b

    .line 571
    :cond_23a
    instance-of v14, v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;

    .line 572
    .line 573
    if-eqz v14, :cond_24b

    .line 574
    .line 575
    check-cast v8, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;

    .line 576
    .line 577
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;->getRpe()I

    .line 578
    .line 579
    .line 580
    move-result v8

    .line 581
    invoke-static {v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertIntToBytes(I)[B

    .line 582
    .line 583
    .line 584
    move-result-object v8

    .line 585
    invoke-virtual {v13, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 586
    .line 587
    .line 588
    :cond_24b
    :goto_24b
    new-instance v8, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 589
    .line 590
    invoke-direct {v8, v10, v13}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 591
    .line 592
    .line 593
    iput-object v9, v8, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mParentCol:Ljava/lang/String;

    .line 594
    .line 595
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 596
    .line 597
    .line 598
    goto/16 :goto_181

    .line 599
    .line 600
    :cond_257
    iput-object v6, v7, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 601
    .line 602
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 603
    .line 604
    .line 605
    goto/16 :goto_50

    .line 606
    .line 607
    :cond_25e
    iput-object v3, v4, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 608
    .line 609
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 610
    .line 611
    .line 612
    goto/16 :goto_11

    .line 613
    .line 614
    :cond_265
    return-object v1
.end method

.method public final getChildTablesWithRowsToBeDeletedDuringUpdate(Landroid/util/ArrayMap;)Ljava/util/List;
    .registers 3

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;

    .line 2
    .line 3
    const-string p1, "planned_exercise_session_blocks_table"

    .line 4
    .line 5
    const-string v0, "block_parent_id"

    .line 6
    .line 7
    invoke-direct {p0, p1, v0}, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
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
    const-string v1, "has_explicit_time"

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
    const-string v0, "row_id"

    .line 4
    .line 5
    const-string v1, "block_parent_id"

    .line 6
    .line 7
    const-string v2, "planned_exercise_session_record_table"

    .line 8
    .line 9
    const-string v3, "planned_exercise_session_blocks_table"

    .line 10
    .line 11
    invoke-direct {p0, v2, v3, v0, v1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v0, "LEFT"

    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 17
    .line 18
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 19
    .line 20
    const-string v2, "block_row_id"

    .line 21
    .line 22
    const-string v4, "step_parent_id"

    .line 23
    .line 24
    const-string v5, "planned_exercise_session_steps_table"

    .line 25
    .line 26
    invoke-direct {v1, v3, v5, v2, v4}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 32
    .line 33
    .line 34
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 35
    .line 36
    const-string v2, "step_row_id"

    .line 37
    .line 38
    const-string v3, "goal_parent_id"

    .line 39
    .line 40
    const-string v4, "planned_exercise_session_goals_table"

    .line 41
    .line 42
    invoke-direct {v1, v5, v4, v2, v3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 48
    .line 49
    .line 50
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "planned_exercise_session_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getReadRequestsForRecordsModifiedByDeletion(Ljava/util/UUID;)Ljava/util/List;
    .registers 5

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    const-string v0, "exercise_session_record_table"

    .line 4
    .line 5
    invoke-direct {p0, v0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v0, "uuid"

    .line 9
    .line 10
    const-string v1, "app_info_id"

    .line 11
    .line 12
    const-string v2, "planned_exercise_session_id"

    .line 13
    .line 14
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 23
    .line 24
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 25
    .line 26
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 27
    .line 28
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 29
    .line 30
    .line 31
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-virtual {v0, v2, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 39
    .line 40
    new-instance p1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 41
    .line 42
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    const/16 v1, 0x25

    .line 47
    .line 48
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 53
    .line 54
    invoke-direct {p1, p0, v0}, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;)V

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

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 4

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 2
    .line 3
    const-string p0, "notes"

    .line 4
    .line 5
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getNotes()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getExerciseType()I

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
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getTitle()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getCompletedExerciseSessionId()Ljava/util/UUID;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    if-eqz p0, :cond_34

    .line 39
    .line 40
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getCompletedExerciseSessionId()Ljava/util/UUID;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    const-string v0, "completed_session_id"

    .line 49
    .line 50
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    :cond_34
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getHasExplicitTime()Z

    .line 54
    .line 55
    .line 56
    move-result p0

    .line 57
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    const-string p2, "has_explicit_time"

    .line 62
    .line 63
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 64
    .line 65
    .line 66
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 27

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    new-instance v1, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 4
    .line 5
    const-string v2, "repetitions"

    .line 6
    .line 7
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    invoke-interface {v0, v3}, Landroid/database/Cursor;->isNull(I)Z

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-eqz v3, :cond_14

    .line 16
    .line 17
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 18
    .line 19
    goto/16 :goto_2da

    .line 20
    .line 21
    :cond_14
    new-instance v3, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    const-string v5, "uuid"

    .line 27
    .line 28
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    move-result v6

    .line 32
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getBlob(I)[B

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    invoke-static {v6}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    :goto_27
    new-instance v7, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;

    .line 41
    .line 42
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    move-result v8

    .line 46
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getInt(I)I

    .line 47
    .line 48
    .line 49
    move-result v8

    .line 50
    invoke-direct {v7, v8}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;-><init>(I)V

    .line 51
    .line 52
    .line 53
    const-string v8, "block_description"

    .line 54
    .line 55
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result v8

    .line 59
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v8

    .line 63
    invoke-virtual {v7, v8}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->setDescription(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    const-string v8, "step_exercise_type"

    .line 67
    .line 68
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    move-result v9

    .line 72
    invoke-interface {v0, v9}, Landroid/database/Cursor;->isNull(I)Z

    .line 73
    .line 74
    .line 75
    move-result v9

    .line 76
    if-eqz v9, :cond_56

    .line 77
    .line 78
    sget-object v8, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 79
    .line 80
    move-object/from16 v22, v1

    .line 81
    .line 82
    move-object/from16 v16, v2

    .line 83
    .line 84
    move-object v10, v5

    .line 85
    goto/16 :goto_2ae

    .line 86
    .line 87
    :cond_56
    new-instance v9, Ljava/util/ArrayList;

    .line 88
    .line 89
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 90
    .line 91
    .line 92
    const-string v10, "block_row_id"

    .line 93
    .line 94
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 95
    .line 96
    .line 97
    move-result v10

    .line 98
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getInt(I)I

    .line 99
    .line 100
    .line 101
    move-result v10

    .line 102
    int-to-long v10, v10

    .line 103
    :goto_66
    const-string v12, "step_row_id"

    .line 104
    .line 105
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    move-result v13

    .line 109
    invoke-interface {v0, v13}, Landroid/database/Cursor;->getInt(I)I

    .line 110
    .line 111
    .line 112
    move-result v13

    .line 113
    int-to-long v13, v13

    .line 114
    new-instance v15, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;

    .line 115
    .line 116
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 117
    .line 118
    .line 119
    move-result v4

    .line 120
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 121
    .line 122
    .line 123
    move-result v4

    .line 124
    move-object/from16 v16, v2

    .line 125
    .line 126
    const-string v2, "category"

    .line 127
    .line 128
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 129
    .line 130
    .line 131
    move-result v2

    .line 132
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 133
    .line 134
    .line 135
    move-result v2

    .line 136
    move-object/from16 v17, v8

    .line 137
    .line 138
    const-string v8, "type_id"

    .line 139
    .line 140
    move-wide/from16 v18, v10

    .line 141
    .line 142
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    move-result v10

    .line 146
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getInt(I)I

    .line 147
    .line 148
    .line 149
    move-result v10

    .line 150
    const-string v11, "goal_min"

    .line 151
    .line 152
    packed-switch v10, :pswitch_data_332

    .line 153
    .line 154
    .line 155
    sget-object v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnknownGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnknownGoalInternal;

    .line 156
    .line 157
    move-object/from16 v22, v1

    .line 158
    .line 159
    move-wide/from16 v20, v13

    .line 160
    .line 161
    goto/16 :goto_17e

    .line 162
    .line 163
    :pswitch_a2
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 164
    .line 165
    .line 166
    move-result v10

    .line 167
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getBlob(I)[B

    .line 168
    .line 169
    .line 170
    move-result-object v10

    .line 171
    move-wide/from16 v20, v13

    .line 172
    .line 173
    const/16 v13, 0x8

    .line 174
    .line 175
    const/4 v14, 0x0

    .line 176
    invoke-static {v10, v14, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 177
    .line 178
    .line 179
    move-result-object v22

    .line 180
    invoke-static/range {v22 .. v22}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 181
    .line 182
    .line 183
    move-result-wide v22

    .line 184
    invoke-static/range {v22 .. v23}, Landroid/health/connect/datatypes/units/Length;->fromMeters(D)Landroid/health/connect/datatypes/units/Length;

    .line 185
    .line 186
    .line 187
    move-result-object v14

    .line 188
    move-object/from16 v22, v1

    .line 189
    .line 190
    const/16 v1, 0x10

    .line 191
    .line 192
    invoke-static {v10, v13, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 193
    .line 194
    .line 195
    move-result-object v1

    .line 196
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 197
    .line 198
    .line 199
    move-result-object v1

    .line 200
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getLong()J

    .line 201
    .line 202
    .line 203
    move-result-wide v23

    .line 204
    invoke-static/range {v23 .. v24}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    .line 205
    .line 206
    .line 207
    move-result-object v1

    .line 208
    new-instance v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;

    .line 209
    .line 210
    invoke-direct {v10, v14, v1}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceWithVariableRestGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Length;Ljava/time/Duration;)V

    .line 211
    .line 212
    .line 213
    goto/16 :goto_17e

    .line 214
    .line 215
    :pswitch_d6
    move-object/from16 v22, v1

    .line 216
    .line 217
    move-wide/from16 v20, v13

    .line 218
    .line 219
    new-instance v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;

    .line 220
    .line 221
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 222
    .line 223
    .line 224
    move-result v1

    .line 225
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 226
    .line 227
    .line 228
    move-result-object v1

    .line 229
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 230
    .line 231
    .line 232
    move-result-wide v13

    .line 233
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    .line 234
    .line 235
    .line 236
    move-result-object v1

    .line 237
    invoke-direct {v10, v1}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$ActiveCaloriesBurnedGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Energy;)V

    .line 238
    .line 239
    .line 240
    goto/16 :goto_17e

    .line 241
    .line 242
    :pswitch_f1
    move-object/from16 v22, v1

    .line 243
    .line 244
    move-wide/from16 v20, v13

    .line 245
    .line 246
    new-instance v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;

    .line 247
    .line 248
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 249
    .line 250
    .line 251
    move-result v1

    .line 252
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 253
    .line 254
    .line 255
    move-result-object v1

    .line 256
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 257
    .line 258
    .line 259
    move-result-wide v13

    .line 260
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    invoke-direct {v10, v1}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$TotalCaloriesBurnedGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Energy;)V

    .line 265
    .line 266
    .line 267
    goto/16 :goto_17e

    .line 268
    .line 269
    :pswitch_10c
    move-object/from16 v22, v1

    .line 270
    .line 271
    move-wide/from16 v20, v13

    .line 272
    .line 273
    new-instance v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;

    .line 274
    .line 275
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 276
    .line 277
    .line 278
    move-result v1

    .line 279
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 280
    .line 281
    .line 282
    move-result-object v1

    .line 283
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 284
    .line 285
    .line 286
    move-result-object v1

    .line 287
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 288
    .line 289
    .line 290
    move-result v1

    .line 291
    invoke-direct {v10, v1}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$RepetitionsGoalInternal;-><init>(I)V

    .line 292
    .line 293
    .line 294
    goto :goto_17e

    .line 295
    :pswitch_126
    move-object/from16 v22, v1

    .line 296
    .line 297
    move-wide/from16 v20, v13

    .line 298
    .line 299
    new-instance v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;

    .line 300
    .line 301
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 302
    .line 303
    .line 304
    move-result v1

    .line 305
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 306
    .line 307
    .line 308
    move-result-object v1

    .line 309
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 310
    .line 311
    .line 312
    move-result-object v1

    .line 313
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getLong()J

    .line 314
    .line 315
    .line 316
    move-result-wide v13

    .line 317
    invoke-static {v13, v14}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    .line 318
    .line 319
    .line 320
    move-result-object v1

    .line 321
    invoke-direct {v10, v1}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DurationGoalInternal;-><init>(Ljava/time/Duration;)V

    .line 322
    .line 323
    .line 324
    goto :goto_17e

    .line 325
    :pswitch_144
    move-object/from16 v22, v1

    .line 326
    .line 327
    move-wide/from16 v20, v13

    .line 328
    .line 329
    new-instance v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;

    .line 330
    .line 331
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 332
    .line 333
    .line 334
    move-result v1

    .line 335
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 336
    .line 337
    .line 338
    move-result-object v1

    .line 339
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 340
    .line 341
    .line 342
    move-result-object v1

    .line 343
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    .line 344
    .line 345
    .line 346
    move-result v1

    .line 347
    invoke-direct {v10, v1}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$StepsGoalInternal;-><init>(I)V

    .line 348
    .line 349
    .line 350
    goto :goto_17e

    .line 351
    :pswitch_15e
    move-object/from16 v22, v1

    .line 352
    .line 353
    move-wide/from16 v20, v13

    .line 354
    .line 355
    new-instance v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;

    .line 356
    .line 357
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 358
    .line 359
    .line 360
    move-result v1

    .line 361
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 362
    .line 363
    .line 364
    move-result-object v1

    .line 365
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 366
    .line 367
    .line 368
    move-result-wide v13

    .line 369
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Length;->fromMeters(D)Landroid/health/connect/datatypes/units/Length;

    .line 370
    .line 371
    .line 372
    move-result-object v1

    .line 373
    invoke-direct {v10, v1}, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$DistanceGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Length;)V

    .line 374
    .line 375
    .line 376
    goto :goto_17e

    .line 377
    :pswitch_178
    move-object/from16 v22, v1

    .line 378
    .line 379
    move-wide/from16 v20, v13

    .line 380
    .line 381
    sget-object v10, Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnspecifiedGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal$UnspecifiedGoalInternal;

    .line 382
    .line 383
    :goto_17e
    invoke-direct {v15, v4, v2, v10}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;-><init>(IILandroid/health/connect/internal/datatypes/ExerciseCompletionGoalInternal;)V

    .line 384
    .line 385
    .line 386
    const-string v1, "step_description"

    .line 387
    .line 388
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 389
    .line 390
    .line 391
    move-result v1

    .line 392
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 393
    .line 394
    .line 395
    move-result-object v1

    .line 396
    invoke-virtual {v15, v1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->setDescription(Ljava/lang/String;)V

    .line 397
    .line 398
    .line 399
    new-instance v1, Ljava/util/ArrayList;

    .line 400
    .line 401
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 402
    .line 403
    .line 404
    :goto_193
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    .line 405
    .line 406
    .line 407
    move-result v2

    .line 408
    if-eqz v2, :cond_27f

    .line 409
    .line 410
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 411
    .line 412
    .line 413
    move-result v2

    .line 414
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 415
    .line 416
    .line 417
    move-result v2

    .line 418
    int-to-long v13, v2

    .line 419
    cmp-long v2, v13, v20

    .line 420
    .line 421
    if-nez v2, :cond_27f

    .line 422
    .line 423
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 424
    .line 425
    .line 426
    move-result v2

    .line 427
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 428
    .line 429
    .line 430
    move-result v2

    .line 431
    const-string v4, "goal_max"

    .line 432
    .line 433
    packed-switch v2, :pswitch_data_346

    .line 434
    .line 435
    .line 436
    sget-object v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$UnknownGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$UnknownGoalInternal;

    .line 437
    .line 438
    :goto_1b5
    move-object v10, v5

    .line 439
    goto/16 :goto_279

    .line 440
    .line 441
    :pswitch_1b8
    sget-object v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$AmrapGoalInternal;->INSTANCE:Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$AmrapGoalInternal;

    .line 442
    .line 443
    goto :goto_1b5

    .line 444
    :pswitch_1bb
    new-instance v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;

    .line 445
    .line 446
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 447
    .line 448
    .line 449
    move-result v4

    .line 450
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 451
    .line 452
    .line 453
    move-result-object v4

    .line 454
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 455
    .line 456
    .line 457
    move-result-object v4

    .line 458
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    .line 459
    .line 460
    .line 461
    move-result v4

    .line 462
    invoke-direct {v2, v4}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$RateOfPerceivedExertionGoalInternal;-><init>(I)V

    .line 463
    .line 464
    .line 465
    goto :goto_1b5

    .line 466
    :pswitch_1d1
    new-instance v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;

    .line 467
    .line 468
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 469
    .line 470
    .line 471
    move-result v4

    .line 472
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 473
    .line 474
    .line 475
    move-result-object v4

    .line 476
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 477
    .line 478
    .line 479
    move-result-wide v13

    .line 480
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    .line 481
    .line 482
    .line 483
    move-result-object v4

    .line 484
    invoke-direct {v2, v4}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$WeightGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Mass;)V

    .line 485
    .line 486
    .line 487
    goto :goto_1b5

    .line 488
    :pswitch_1e7
    new-instance v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;

    .line 489
    .line 490
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 491
    .line 492
    .line 493
    move-result v10

    .line 494
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getBlob(I)[B

    .line 495
    .line 496
    .line 497
    move-result-object v10

    .line 498
    invoke-static {v10}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 499
    .line 500
    .line 501
    move-result-object v10

    .line 502
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->getInt()I

    .line 503
    .line 504
    .line 505
    move-result v10

    .line 506
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 507
    .line 508
    .line 509
    move-result v4

    .line 510
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 511
    .line 512
    .line 513
    move-result-object v4

    .line 514
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 515
    .line 516
    .line 517
    move-result-object v4

    .line 518
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    .line 519
    .line 520
    .line 521
    move-result v4

    .line 522
    invoke-direct {v2, v10, v4}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$HeartRateGoalInternal;-><init>(II)V

    .line 523
    .line 524
    .line 525
    goto :goto_1b5

    .line 526
    :pswitch_20d
    new-instance v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;

    .line 527
    .line 528
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 529
    .line 530
    .line 531
    move-result v10

    .line 532
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getBlob(I)[B

    .line 533
    .line 534
    .line 535
    move-result-object v10

    .line 536
    invoke-static {v10}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 537
    .line 538
    .line 539
    move-result-wide v13

    .line 540
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 541
    .line 542
    .line 543
    move-result v4

    .line 544
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 545
    .line 546
    .line 547
    move-result-object v4

    .line 548
    move-object v10, v5

    .line 549
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 550
    .line 551
    .line 552
    move-result-wide v4

    .line 553
    invoke-direct {v2, v13, v14, v4, v5}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$CadenceGoalInternal;-><init>(DD)V

    .line 554
    .line 555
    .line 556
    goto :goto_279

    .line 557
    :pswitch_22c
    move-object v10, v5

    .line 558
    new-instance v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;

    .line 559
    .line 560
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 561
    .line 562
    .line 563
    move-result v5

    .line 564
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getBlob(I)[B

    .line 565
    .line 566
    .line 567
    move-result-object v5

    .line 568
    invoke-static {v5}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 569
    .line 570
    .line 571
    move-result-wide v13

    .line 572
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Velocity;->fromMetersPerSecond(D)Landroid/health/connect/datatypes/units/Velocity;

    .line 573
    .line 574
    .line 575
    move-result-object v5

    .line 576
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 577
    .line 578
    .line 579
    move-result v4

    .line 580
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 581
    .line 582
    .line 583
    move-result-object v4

    .line 584
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 585
    .line 586
    .line 587
    move-result-wide v13

    .line 588
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Velocity;->fromMetersPerSecond(D)Landroid/health/connect/datatypes/units/Velocity;

    .line 589
    .line 590
    .line 591
    move-result-object v4

    .line 592
    invoke-direct {v2, v5, v4}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$SpeedGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Velocity;Landroid/health/connect/datatypes/units/Velocity;)V

    .line 593
    .line 594
    .line 595
    goto :goto_279

    .line 596
    :pswitch_253
    move-object v10, v5

    .line 597
    new-instance v2, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;

    .line 598
    .line 599
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 600
    .line 601
    .line 602
    move-result v5

    .line 603
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getBlob(I)[B

    .line 604
    .line 605
    .line 606
    move-result-object v5

    .line 607
    invoke-static {v5}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 608
    .line 609
    .line 610
    move-result-wide v13

    .line 611
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Power;->fromWatts(D)Landroid/health/connect/datatypes/units/Power;

    .line 612
    .line 613
    .line 614
    move-result-object v5

    .line 615
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 616
    .line 617
    .line 618
    move-result v4

    .line 619
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 620
    .line 621
    .line 622
    move-result-object v4

    .line 623
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToDouble([B)D

    .line 624
    .line 625
    .line 626
    move-result-wide v13

    .line 627
    invoke-static {v13, v14}, Landroid/health/connect/datatypes/units/Power;->fromWatts(D)Landroid/health/connect/datatypes/units/Power;

    .line 628
    .line 629
    .line 630
    move-result-object v4

    .line 631
    invoke-direct {v2, v5, v4}, Landroid/health/connect/internal/datatypes/ExercisePerformanceGoalInternal$PowerGoalInternal;-><init>(Landroid/health/connect/datatypes/units/Power;Landroid/health/connect/datatypes/units/Power;)V

    .line 632
    .line 633
    .line 634
    :goto_279
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    .line 636
    .line 637
    move-object v5, v10

    .line 638
    goto/16 :goto_193

    .line 639
    .line 640
    :cond_27f
    move-object v10, v5

    .line 641
    invoke-virtual {v15, v1}, Landroid/health/connect/internal/datatypes/PlannedExerciseStepInternal;->setPerformanceGoals(Ljava/util/List;)V

    .line 642
    .line 643
    .line 644
    invoke-interface {v0}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 645
    .line 646
    .line 647
    invoke-interface {v9, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 648
    .line 649
    .line 650
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    .line 651
    .line 652
    .line 653
    move-result v1

    .line 654
    if-eqz v1, :cond_2aa

    .line 655
    .line 656
    const-string v1, "step_parent_id"

    .line 657
    .line 658
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 659
    .line 660
    .line 661
    move-result v1

    .line 662
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 663
    .line 664
    .line 665
    move-result v1

    .line 666
    int-to-long v1, v1

    .line 667
    cmp-long v1, v18, v1

    .line 668
    .line 669
    if-eqz v1, :cond_29f

    .line 670
    .line 671
    goto :goto_2aa

    .line 672
    :cond_29f
    move-object v5, v10

    .line 673
    move-object/from16 v2, v16

    .line 674
    .line 675
    move-object/from16 v8, v17

    .line 676
    .line 677
    move-wide/from16 v10, v18

    .line 678
    .line 679
    move-object/from16 v1, v22

    .line 680
    .line 681
    goto/16 :goto_66

    .line 682
    .line 683
    :cond_2aa
    :goto_2aa
    invoke-interface {v0}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 684
    .line 685
    .line 686
    move-object v8, v9

    .line 687
    :goto_2ae
    invoke-virtual {v7, v8}, Landroid/health/connect/internal/datatypes/PlannedExerciseBlockInternal;->setExerciseSteps(Ljava/util/List;)V

    .line 688
    .line 689
    .line 690
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 691
    .line 692
    .line 693
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    .line 694
    .line 695
    .line 696
    move-result v1

    .line 697
    if-eqz v1, :cond_2d4

    .line 698
    .line 699
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 700
    .line 701
    .line 702
    move-result v1

    .line 703
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getBlob(I)[B

    .line 704
    .line 705
    .line 706
    move-result-object v1

    .line 707
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 708
    .line 709
    .line 710
    move-result-object v1

    .line 711
    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 712
    .line 713
    .line 714
    move-result v1

    .line 715
    if-nez v1, :cond_2cd

    .line 716
    .line 717
    goto :goto_2d4

    .line 718
    :cond_2cd
    move-object v5, v10

    .line 719
    move-object/from16 v2, v16

    .line 720
    .line 721
    move-object/from16 v1, v22

    .line 722
    .line 723
    goto/16 :goto_27

    .line 724
    .line 725
    :cond_2d4
    :goto_2d4
    invoke-interface {v0}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 726
    .line 727
    .line 728
    move-object v2, v3

    .line 729
    move-object/from16 v1, v22

    .line 730
    .line 731
    :goto_2da
    invoke-direct {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;-><init>(Ljava/util/List;)V

    .line 732
    .line 733
    .line 734
    const-string v2, "notes"

    .line 735
    .line 736
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 737
    .line 738
    .line 739
    move-result v2

    .line 740
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 741
    .line 742
    .line 743
    move-result-object v2

    .line 744
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 745
    .line 746
    .line 747
    const-string v2, "exercise_type"

    .line 748
    .line 749
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 750
    .line 751
    .line 752
    move-result v2

    .line 753
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 754
    .line 755
    .line 756
    move-result v2

    .line 757
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setExerciseType(I)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 758
    .line 759
    .line 760
    const-string v2, "title"

    .line 761
    .line 762
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 763
    .line 764
    .line 765
    move-result v2

    .line 766
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 767
    .line 768
    .line 769
    move-result-object v2

    .line 770
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 771
    .line 772
    .line 773
    const-string v2, "has_explicit_time"

    .line 774
    .line 775
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 776
    .line 777
    .line 778
    move-result v2

    .line 779
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 780
    .line 781
    .line 782
    move-result v2

    .line 783
    if-eqz v2, :cond_312

    .line 784
    .line 785
    const/4 v4, 0x1

    .line 786
    goto :goto_313

    .line 787
    :cond_312
    const/4 v4, 0x0

    .line 788
    :goto_313
    invoke-virtual {v1, v4}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setHasExplicitTime(Z)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 789
    .line 790
    .line 791
    const-string v2, "completed_session_id"

    .line 792
    .line 793
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 794
    .line 795
    .line 796
    move-result v3

    .line 797
    invoke-interface {v0, v3}, Landroid/database/Cursor;->isNull(I)Z

    .line 798
    .line 799
    .line 800
    move-result v3

    .line 801
    if-nez v3, :cond_331

    .line 802
    .line 803
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 804
    .line 805
    .line 806
    move-result v2

    .line 807
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getBlob(I)[B

    .line 808
    .line 809
    .line 810
    move-result-object v0

    .line 811
    invoke-static {v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 812
    .line 813
    .line 814
    move-result-object v0

    .line 815
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setCompletedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 816
    .line 817
    .line 818
    :cond_331
    return-object v1

    .line 819
    :pswitch_data_332
    .packed-switch 0x1
        :pswitch_178
        :pswitch_15e
        :pswitch_144
        :pswitch_126
        :pswitch_10c
        :pswitch_f1
        :pswitch_d6
        :pswitch_a2
    .end packed-switch

    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    .line 834
    .line 835
    .line 836
    .line 837
    .line 838
    .line 839
    :pswitch_data_346
    .packed-switch 0x1
        :pswitch_253
        :pswitch_22c
        :pswitch_20d
        :pswitch_1e7
        :pswitch_1d1
        :pswitch_1bb
        :pswitch_1b8
    .end packed-switch
.end method
