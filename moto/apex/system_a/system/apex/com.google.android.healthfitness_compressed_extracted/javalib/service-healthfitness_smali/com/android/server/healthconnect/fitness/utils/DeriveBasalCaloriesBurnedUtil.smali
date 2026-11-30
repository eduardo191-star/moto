.class public final Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mColumnName:Ljava/lang/String;

.field public final mCursor:Landroid/database/Cursor;

.field public mRateOfEnergyBurntInWatts:D

.field public final mTimeColumnName:Ljava/lang/String;

.field public final mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public constructor <init>(Landroid/database/Cursor;Ljava/lang/String;Lcom/android/server/healthconnect/storage/TransactionManager;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-wide/16 v0, 0x0

    .line 5
    .line 6
    iput-wide v0, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 7
    .line 8
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 15
    .line 16
    const-string p1, "basal_metabolic_rate"

    .line 17
    .line 18
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mColumnName:Ljava/lang/String;

    .line 19
    .line 20
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTimeColumnName:Ljava/lang/String;

    .line 21
    .line 22
    iput-object p3, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 23
    .line 24
    return-void
.end method

.method public static getCaloriesFromHeightAndWeight(DDJJ)D
    .registers 12

    .line 1
    const-wide v0, 0x408f400000000000L    # 1000.0

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    div-double/2addr p2, v0

    .line 7
    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    .line 8
    .line 9
    mul-double/2addr p2, v2

    .line 10
    const-wide/high16 v2, 0x4019000000000000L    # 6.25

    .line 11
    .line 12
    mul-double/2addr p0, v2

    .line 13
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    .line 14
    .line 15
    mul-double/2addr p0, v2

    .line 16
    add-double/2addr p0, p2

    .line 17
    const-wide p2, 0x4062c00000000000L    # 150.0

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    sub-double/2addr p0, p2

    .line 23
    const-wide p2, -0x3fac800000000000L    # -78.0

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    add-double/2addr p0, p2

    .line 29
    mul-double/2addr p0, v0

    .line 30
    sub-long/2addr p6, p4

    .line 31
    long-to-double p2, p6

    .line 32
    const-wide/16 p4, 0x1

    .line 33
    .line 34
    invoke-static {p4, p5}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 35
    .line 36
    .line 37
    move-result-object p4

    .line 38
    invoke-virtual {p4}, Ljava/time/Duration;->toMillis()J

    .line 39
    .line 40
    .line 41
    move-result-wide p4

    .line 42
    long-to-double p4, p4

    .line 43
    div-double/2addr p2, p4

    .line 44
    mul-double/2addr p2, p0

    .line 45
    return-wide p2
.end method

.method public static getCurrentIntervalEnergy(DJJ)D
    .registers 8

    .line 1
    const-wide/high16 v0, 0x4038000000000000L    # 24.0

    .line 2
    .line 3
    mul-double/2addr p0, v0

    .line 4
    const-wide v0, 0x408ae00000000000L    # 860.0

    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    mul-double/2addr p0, v0

    .line 10
    sub-long/2addr p4, p2

    .line 11
    long-to-double p2, p4

    .line 12
    const-wide/16 p4, 0x1

    .line 13
    .line 14
    invoke-static {p4, p5}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 15
    .line 16
    .line 17
    move-result-object p4

    .line 18
    invoke-virtual {p4}, Ljava/time/Duration;->toMillis()J

    .line 19
    .line 20
    .line 21
    move-result-wide p4

    .line 22
    long-to-double p4, p4

    .line 23
    div-double/2addr p2, p4

    .line 24
    mul-double/2addr p2, p0

    .line 25
    return-wide p2
.end method


# virtual methods
.method public final derivedBasalCaloriesBurnedFromLeanBodyMass(JJ)D
    .registers 30

    .line 1
    const-string v5, "lean_body_mass_record_table"

    .line 2
    .line 3
    const-string v6, "mass"

    .line 4
    .line 5
    move-object/from16 v0, p0

    .line 6
    .line 7
    move-wide/from16 v1, p1

    .line 8
    .line 9
    move-wide/from16 v3, p3

    .line 10
    .line 11
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getReadCursorForDerivingBMR(JJLjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 12
    .line 13
    .line 14
    move-result-object v5

    .line 15
    :try_start_e
    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-nez v3, :cond_20

    .line 20
    .line 21
    invoke-virtual/range {p0 .. p4}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->derivedBasalCaloriesBurnedFromProfile(JJ)D

    .line 22
    .line 23
    .line 24
    move-result-wide v0
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_1c

    .line 25
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 26
    .line 27
    .line 28
    return-wide v0

    .line 29
    :catchall_1c
    move-exception v0

    .line 30
    move-object v1, v0

    .line 31
    goto/16 :goto_9b

    .line 32
    .line 33
    :cond_20
    const-wide/16 v6, 0x0

    .line 34
    .line 35
    move-wide v8, v6

    .line 36
    const-wide/16 v10, -0x1

    .line 37
    .line 38
    :goto_25
    :try_start_25
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    .line 39
    .line 40
    .line 41
    move-result v12

    .line 42
    const-wide/16 v13, 0x1

    .line 43
    .line 44
    if-eqz v12, :cond_84

    .line 45
    .line 46
    const-string v12, "mass"

    .line 47
    .line 48
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result v12

    .line 52
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getDouble(I)D

    .line 53
    .line 54
    .line 55
    move-result-wide v15

    .line 56
    iget-object v12, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTimeColumnName:Ljava/lang/String;

    .line 57
    .line 58
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 59
    .line 60
    .line 61
    move-result v12

    .line 62
    const-wide/16 v17, -0x1

    .line 63
    .line 64
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getLong(I)J

    .line 65
    .line 66
    .line 67
    move-result-wide v3

    .line 68
    cmp-long v12, v10, v17

    .line 69
    .line 70
    const-wide v19, 0x408f400000000000L    # 1000.0

    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    const-wide v21, 0x403599999999999aL    # 21.6

    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    const-wide v23, 0x4077200000000000L    # 370.0

    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    if-nez v12, :cond_6b

    .line 86
    .line 87
    cmp-long v8, v3, v1

    .line 88
    .line 89
    if-lez v8, :cond_61

    .line 90
    .line 91
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->derivedBasalCaloriesBurnedFromProfile(JJ)D

    .line 92
    .line 93
    .line 94
    move-result-wide v8

    .line 95
    add-double/2addr v6, v8

    .line 96
    move-wide v10, v3

    .line 97
    goto :goto_62

    .line 98
    :cond_61
    move-wide v10, v1

    .line 99
    :goto_62
    div-double v15, v15, v19

    .line 100
    .line 101
    mul-double v15, v15, v21

    .line 102
    .line 103
    add-double v15, v15, v23

    .line 104
    .line 105
    mul-double v8, v15, v19

    .line 106
    .line 107
    goto :goto_25

    .line 108
    :cond_6b
    sub-long v10, v3, v10

    .line 109
    .line 110
    long-to-double v10, v10

    .line 111
    invoke-static {v13, v14}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 112
    .line 113
    .line 114
    move-result-object v12

    .line 115
    invoke-virtual {v12}, Ljava/time/Duration;->toMillis()J

    .line 116
    .line 117
    .line 118
    move-result-wide v12

    .line 119
    long-to-double v12, v12

    .line 120
    div-double/2addr v10, v12

    .line 121
    mul-double/2addr v10, v8

    .line 122
    add-double/2addr v6, v10

    .line 123
    div-double v15, v15, v19

    .line 124
    .line 125
    mul-double v15, v15, v21

    .line 126
    .line 127
    add-double v15, v15, v23

    .line 128
    .line 129
    mul-double v8, v15, v19

    .line 130
    .line 131
    move-wide v10, v3

    .line 132
    goto :goto_25

    .line 133
    :cond_84
    cmp-long v0, v10, p3

    .line 134
    .line 135
    if-gez v0, :cond_97

    .line 136
    .line 137
    sub-long v0, p3, v10

    .line 138
    .line 139
    long-to-double v0, v0

    .line 140
    invoke-static {v13, v14}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 141
    .line 142
    .line 143
    move-result-object v2

    .line 144
    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    .line 145
    .line 146
    .line 147
    move-result-wide v2
    :try_end_93
    .catchall {:try_start_25 .. :try_end_93} :catchall_1c

    .line 148
    long-to-double v2, v2

    .line 149
    div-double/2addr v0, v2

    .line 150
    mul-double/2addr v0, v8

    .line 151
    add-double/2addr v6, v0

    .line 152
    :cond_97
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 153
    .line 154
    .line 155
    return-wide v6

    .line 156
    :goto_9b
    if-eqz v5, :cond_a5

    .line 157
    .line 158
    :try_start_9d
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_a1

    .line 159
    .line 160
    .line 161
    goto :goto_a5

    .line 162
    :catchall_a1
    move-exception v0

    .line 163
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 164
    .line 165
    .line 166
    :cond_a5
    :goto_a5
    throw v1
.end method

.method public final derivedBasalCaloriesBurnedFromProfile(JJ)D
    .registers 29

    .line 1
    const-string v5, "height_record_table"

    .line 2
    .line 3
    const-string v6, "height"

    .line 4
    .line 5
    move-object/from16 v0, p0

    .line 6
    .line 7
    move-wide/from16 v1, p1

    .line 8
    .line 9
    move-wide/from16 v3, p3

    .line 10
    .line 11
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getReadCursorForDerivingBMR(JJLjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 12
    .line 13
    .line 14
    move-result-object v8

    .line 15
    :try_start_e
    const-string v5, "weight_record_table"

    .line 16
    .line 17
    const-string v6, "weight"

    .line 18
    .line 19
    move-object/from16 v0, p0

    .line 20
    .line 21
    move-wide/from16 v1, p1

    .line 22
    .line 23
    move-wide/from16 v3, p3

    .line 24
    .line 25
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getReadCursorForDerivingBMR(JJLjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 26
    .line 27
    .line 28
    move-result-object v9
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_41

    .line 29
    :try_start_1c
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-nez v0, :cond_49

    .line 34
    .line 35
    invoke-interface {v9}, Landroid/database/Cursor;->getCount()I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-nez v0, :cond_49

    .line 40
    .line 41
    const-wide v0, 0x3ffb333333333333L    # 1.7

    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    const-wide v2, 0x40f1d28000000000L    # 73000.0

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    move-wide/from16 v4, p1

    .line 52
    .line 53
    move-wide/from16 v6, p3

    .line 54
    .line 55
    invoke-static/range {v0 .. v7}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCaloriesFromHeightAndWeight(DDJJ)D

    .line 56
    .line 57
    .line 58
    move-result-wide v0
    :try_end_3a
    .catchall {:try_start_1c .. :try_end_3a} :catchall_45

    .line 59
    :try_start_3a
    invoke-interface {v9}, Landroid/database/Cursor;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_41

    .line 60
    .line 61
    .line 62
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 63
    .line 64
    .line 65
    return-wide v0

    .line 66
    :catchall_41
    move-exception v0

    .line 67
    move-object v1, v0

    .line 68
    goto/16 :goto_160

    .line 69
    .line 70
    :catchall_45
    move-exception v0

    .line 71
    move-object v1, v0

    .line 72
    goto/16 :goto_155

    .line 73
    .line 74
    :cond_49
    move-wide/from16 v1, p1

    .line 75
    .line 76
    :try_start_4b
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    .line 81
    .line 82
    .line 83
    move-result v3

    .line 84
    const-wide v4, 0x7fffffffffffffffL

    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    const-wide/16 v6, 0x0

    .line 90
    .line 91
    const-wide/16 v10, -0x1

    .line 92
    .line 93
    const-wide v12, 0x3ffb333333333333L    # 1.7

    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    const-wide v14, 0x40f1d28000000000L    # 73000.0

    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    move-wide/from16 v16, v12

    .line 104
    .line 105
    move-wide/from16 v18, v14

    .line 106
    .line 107
    move-wide v12, v6

    .line 108
    move-wide v14, v10

    .line 109
    move v10, v0

    .line 110
    move v11, v3

    .line 111
    move-wide v6, v4

    .line 112
    :goto_6f
    if-nez v10, :cond_94

    .line 113
    .line 114
    if-eqz v11, :cond_7a

    .line 115
    .line 116
    move/from16 v22, v10

    .line 117
    .line 118
    move-wide/from16 v2, v18

    .line 119
    .line 120
    :goto_77
    move-object/from16 v10, p0

    .line 121
    .line 122
    goto :goto_99

    .line 123
    :cond_7a
    cmp-long v0, v14, p3

    .line 124
    .line 125
    if-gez v0, :cond_8d

    .line 126
    .line 127
    invoke-static {v1, v2, v14, v15}, Ljava/lang/Math;->max(JJ)J

    .line 128
    .line 129
    .line 130
    move-result-wide v4

    .line 131
    move-wide/from16 v6, p3

    .line 132
    .line 133
    move-wide/from16 v0, v16

    .line 134
    .line 135
    move-wide/from16 v2, v18

    .line 136
    .line 137
    invoke-static/range {v0 .. v7}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCaloriesFromHeightAndWeight(DDJJ)D

    .line 138
    .line 139
    .line 140
    move-result-wide v0
    :try_end_8c
    .catchall {:try_start_4b .. :try_end_8c} :catchall_45

    .line 141
    add-double/2addr v12, v0

    .line 142
    :cond_8d
    :try_start_8d
    invoke-interface {v9}, Landroid/database/Cursor;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_41

    .line 143
    .line 144
    .line 145
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 146
    .line 147
    .line 148
    return-wide v12

    .line 149
    :cond_94
    move-wide/from16 v2, v18

    .line 150
    .line 151
    move/from16 v22, v10

    .line 152
    .line 153
    goto :goto_77

    .line 154
    :goto_99
    iget-object v0, v10, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTimeColumnName:Ljava/lang/String;

    .line 155
    .line 156
    if-eqz v22, :cond_a5

    .line 157
    .line 158
    :try_start_9d
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 159
    .line 160
    .line 161
    move-result v1

    .line 162
    invoke-interface {v8, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 163
    .line 164
    .line 165
    move-result-wide v4

    .line 166
    :cond_a5
    if-eqz v11, :cond_b0

    .line 167
    .line 168
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 169
    .line 170
    .line 171
    move-result v0

    .line 172
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 173
    .line 174
    .line 175
    move-result-wide v0

    .line 176
    goto :goto_b1

    .line 177
    :cond_b0
    move-wide v0, v6

    .line 178
    :goto_b1
    cmp-long v6, v14, p1

    .line 179
    .line 180
    if-gez v6, :cond_d4

    .line 181
    .line 182
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    .line 183
    .line 184
    .line 185
    move-result-wide v6

    .line 186
    cmp-long v14, v6, p1

    .line 187
    .line 188
    if-lez v14, :cond_ce

    .line 189
    .line 190
    move-wide v14, v4

    .line 191
    move/from16 v23, v11

    .line 192
    .line 193
    move-wide/from16 v4, p1

    .line 194
    .line 195
    move-wide v10, v0

    .line 196
    move-wide/from16 v0, v16

    .line 197
    .line 198
    invoke-static/range {v0 .. v7}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCaloriesFromHeightAndWeight(DDJJ)D

    .line 199
    .line 200
    .line 201
    move-result-wide v16

    .line 202
    add-double v12, v12, v16

    .line 203
    .line 204
    move-wide v4, v14

    .line 205
    move-wide v14, v0

    .line 206
    goto :goto_eb

    .line 207
    :cond_ce
    move/from16 v23, v11

    .line 208
    .line 209
    move-wide v10, v0

    .line 210
    move-wide/from16 v14, v16

    .line 211
    .line 212
    goto :goto_eb

    .line 213
    :cond_d4
    move/from16 v23, v11

    .line 214
    .line 215
    move-wide v10, v0

    .line 216
    move-wide/from16 v0, v16

    .line 217
    .line 218
    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->min(JJ)J

    .line 219
    .line 220
    .line 221
    move-result-wide v20

    .line 222
    move-wide/from16 v16, v2

    .line 223
    .line 224
    move-wide/from16 v18, v14

    .line 225
    .line 226
    move-wide v14, v0

    .line 227
    invoke-static/range {v14 .. v21}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCaloriesFromHeightAndWeight(DDJJ)D

    .line 228
    .line 229
    .line 230
    move-result-wide v0
    :try_end_e6
    .catchall {:try_start_9d .. :try_end_e6} :catchall_45

    .line 231
    move-wide/from16 v2, v16

    .line 232
    .line 233
    add-double/2addr v12, v0

    .line 234
    move-wide/from16 v6, v20

    .line 235
    .line 236
    :goto_eb
    cmp-long v0, v4, v10

    .line 237
    .line 238
    const-string v1, "height"

    .line 239
    .line 240
    if-gez v0, :cond_10a

    .line 241
    .line 242
    if-eqz v22, :cond_10a

    .line 243
    .line 244
    :try_start_f3
    invoke-interface {v8, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 245
    .line 246
    .line 247
    move-result v0

    .line 248
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getDouble(I)D

    .line 249
    .line 250
    .line 251
    move-result-wide v16

    .line 252
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    .line 253
    .line 254
    .line 255
    move-result v0
    :try_end_ff
    .catchall {:try_start_f3 .. :try_end_ff} :catchall_45

    .line 256
    move-wide/from16 v18, v2

    .line 257
    .line 258
    move-wide v14, v6

    .line 259
    move-wide v6, v10

    .line 260
    move/from16 v11, v23

    .line 261
    .line 262
    move-wide/from16 v1, p1

    .line 263
    .line 264
    move v10, v0

    .line 265
    goto/16 :goto_6f

    .line 266
    .line 267
    :cond_10a
    cmp-long v0, v10, v4

    .line 268
    .line 269
    move/from16 v16, v0

    .line 270
    .line 271
    const-string v0, "weight"

    .line 272
    .line 273
    if-gez v16, :cond_12b

    .line 274
    .line 275
    if-eqz v23, :cond_12b

    .line 276
    .line 277
    :try_start_114
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 278
    .line 279
    .line 280
    move-result v0

    .line 281
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getDouble(I)D

    .line 282
    .line 283
    .line 284
    move-result-wide v18

    .line 285
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    .line 286
    .line 287
    .line 288
    move-result v0

    .line 289
    :cond_120
    move-wide/from16 v1, p1

    .line 290
    .line 291
    move-wide/from16 v16, v14

    .line 292
    .line 293
    move-wide v14, v6

    .line 294
    move-wide v6, v10

    .line 295
    move/from16 v10, v22

    .line 296
    .line 297
    move v11, v0

    .line 298
    goto/16 :goto_6f

    .line 299
    .line 300
    :cond_12b
    if-eqz v23, :cond_13c

    .line 301
    .line 302
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 303
    .line 304
    .line 305
    move-result v0

    .line 306
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getDouble(I)D

    .line 307
    .line 308
    .line 309
    move-result-wide v2

    .line 310
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    .line 311
    .line 312
    .line 313
    move-result v0

    .line 314
    :goto_139
    move-wide/from16 v18, v2

    .line 315
    .line 316
    goto :goto_13f

    .line 317
    :cond_13c
    move/from16 v0, v23

    .line 318
    .line 319
    goto :goto_139

    .line 320
    :goto_13f
    if-eqz v22, :cond_120

    .line 321
    .line 322
    invoke-interface {v8, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 323
    .line 324
    .line 325
    move-result v1

    .line 326
    invoke-interface {v8, v1}, Landroid/database/Cursor;->getDouble(I)D

    .line 327
    .line 328
    .line 329
    move-result-wide v16

    .line 330
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    .line 331
    .line 332
    .line 333
    move-result v1
    :try_end_14d
    .catchall {:try_start_114 .. :try_end_14d} :catchall_45

    .line 334
    move-wide v14, v6

    .line 335
    move-wide v6, v10

    .line 336
    move v11, v0

    .line 337
    move v10, v1

    .line 338
    move-wide/from16 v1, p1

    .line 339
    .line 340
    goto/16 :goto_6f

    .line 341
    .line 342
    :goto_155
    if-eqz v9, :cond_15f

    .line 343
    .line 344
    :try_start_157
    invoke-interface {v9}, Landroid/database/Cursor;->close()V
    :try_end_15a
    .catchall {:try_start_157 .. :try_end_15a} :catchall_15b

    .line 345
    .line 346
    .line 347
    goto :goto_15f

    .line 348
    :catchall_15b
    move-exception v0

    .line 349
    :try_start_15c
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 350
    .line 351
    .line 352
    :cond_15f
    :goto_15f
    throw v1
    :try_end_160
    .catchall {:try_start_15c .. :try_end_160} :catchall_41

    .line 353
    :goto_160
    if-eqz v8, :cond_16a

    .line 354
    .line 355
    :try_start_162
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_165
    .catchall {:try_start_162 .. :try_end_165} :catchall_166

    .line 356
    .line 357
    .line 358
    goto :goto_16a

    .line 359
    :catchall_166
    move-exception v0

    .line 360
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 361
    .line 362
    .line 363
    :cond_16a
    :goto_16a
    throw v1
.end method

.method public final derivedBasalCaloriesViaReadBack(JJ)D
    .registers 11

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 2
    .line 3
    const-wide/16 v2, 0x0

    .line 4
    .line 5
    cmpl-double v2, v0, v2

    .line 6
    .line 7
    if-eqz v2, :cond_f

    .line 8
    .line 9
    move-wide v2, p1

    .line 10
    move-wide v4, p3

    .line 11
    invoke-static/range {v0 .. v5}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCurrentIntervalEnergy(DJJ)D

    .line 12
    .line 13
    .line 14
    move-result-wide p0

    .line 15
    return-wide p0

    .line 16
    :cond_f
    move-wide v2, p1

    .line 17
    move-wide v4, p3

    .line 18
    new-instance p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 19
    .line 20
    const-string p2, "basal_metabolic_rate_record_table"

    .line 21
    .line 22
    invoke-direct {p1, p2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const-string p2, "basal_metabolic_rate"

    .line 26
    .line 27
    invoke-static {p2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object p3

    .line 31
    iput-object p3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 32
    .line 33
    new-instance p3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 34
    .line 35
    sget-object p4, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 36
    .line 37
    invoke-direct {p3, p4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 38
    .line 39
    .line 40
    iget-object p4, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTimeColumnName:Ljava/lang/String;

    .line 41
    .line 42
    invoke-virtual {p3, p4, v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLessThanOrEqualClause(Ljava/lang/String;J)V

    .line 43
    .line 44
    .line 45
    iput-object p3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 46
    .line 47
    const/4 p3, 0x1

    .line 48
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object p3

    .line 52
    iput-object p3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 53
    .line 54
    new-instance p3, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 55
    .line 56
    invoke-direct {p3}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 57
    .line 58
    .line 59
    const/4 v0, 0x0

    .line 60
    invoke-virtual {p3, p4, v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 61
    .line 62
    .line 63
    iput-object p3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 64
    .line 65
    iget-object p3, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 66
    .line 67
    invoke-virtual {p3, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    :try_start_46
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    .line 72
    .line 73
    .line 74
    move-result p3

    .line 75
    if-nez p3, :cond_57

    .line 76
    .line 77
    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->derivedBasalCaloriesBurnedFromLeanBodyMass(JJ)D

    .line 78
    .line 79
    .line 80
    move-result-wide p2
    :try_end_50
    .catchall {:try_start_46 .. :try_end_50} :catchall_54

    .line 81
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 82
    .line 83
    .line 84
    return-wide p2

    .line 85
    :catchall_54
    move-exception v0

    .line 86
    move-object p0, v0

    .line 87
    goto :goto_6c

    .line 88
    :cond_57
    :try_start_57
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 89
    .line 90
    .line 91
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 92
    .line 93
    .line 94
    move-result p2

    .line 95
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 96
    .line 97
    .line 98
    move-result-wide v0

    .line 99
    iput-wide v0, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 100
    .line 101
    invoke-static/range {v0 .. v5}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCurrentIntervalEnergy(DJJ)D

    .line 102
    .line 103
    .line 104
    move-result-wide p2
    :try_end_68
    .catchall {:try_start_57 .. :try_end_68} :catchall_54

    .line 105
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 106
    .line 107
    .line 108
    return-wide p2

    .line 109
    :goto_6c
    if-eqz p1, :cond_77

    .line 110
    .line 111
    :try_start_6e
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_72

    .line 112
    .line 113
    .line 114
    goto :goto_77

    .line 115
    :catchall_72
    move-exception v0

    .line 116
    move-object p1, v0

    .line 117
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 118
    .line 119
    .line 120
    :cond_77
    :goto_77
    throw p0
.end method

.method public final getBasalCaloriesBurned(JJ)D
    .registers 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-wide/from16 v2, p1

    .line 4
    .line 5
    cmp-long v1, v2, p3

    .line 6
    .line 7
    const-wide/16 v4, 0x0

    .line 8
    .line 9
    if-ltz v1, :cond_b

    .line 10
    .line 11
    return-wide v4

    .line 12
    :cond_b
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 13
    .line 14
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-nez v1, :cond_18

    .line 19
    .line 20
    invoke-virtual/range {p0 .. p4}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->derivedBasalCaloriesViaReadBack(JJ)D

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    return-wide v0

    .line 25
    :cond_18
    const-wide/16 v6, -0x1

    .line 26
    .line 27
    move-wide v14, v4

    .line 28
    move-wide v10, v6

    .line 29
    :goto_1c
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 30
    .line 31
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eqz v1, :cond_77

    .line 36
    .line 37
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 38
    .line 39
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTimeColumnName:Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {v1, v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorLong(Landroid/database/Cursor;Ljava/lang/String;)J

    .line 42
    .line 43
    .line 44
    move-result-wide v12

    .line 45
    cmp-long v1, v10, v6

    .line 46
    .line 47
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mColumnName:Ljava/lang/String;

    .line 48
    .line 49
    if-nez v1, :cond_5b

    .line 50
    .line 51
    cmp-long v1, v12, v2

    .line 52
    .line 53
    if-lez v1, :cond_51

    .line 54
    .line 55
    iget-wide v9, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 56
    .line 57
    cmpl-double v1, v9, v4

    .line 58
    .line 59
    if-nez v1, :cond_51

    .line 60
    .line 61
    cmp-long v1, v12, p3

    .line 62
    .line 63
    if-lez v1, :cond_4a

    .line 64
    .line 65
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 66
    .line 67
    invoke-interface {v1}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 68
    .line 69
    .line 70
    invoke-virtual/range {p0 .. p4}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->derivedBasalCaloriesViaReadBack(JJ)D

    .line 71
    .line 72
    .line 73
    move-result-wide v0

    .line 74
    return-wide v0

    .line 75
    :cond_4a
    invoke-virtual {v0, v2, v3, v12, v13}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->derivedBasalCaloriesViaReadBack(JJ)D

    .line 76
    .line 77
    .line 78
    move-result-wide v9

    .line 79
    add-double/2addr v14, v9

    .line 80
    move-wide v10, v12

    .line 81
    goto :goto_52

    .line 82
    :cond_51
    move-wide v10, v2

    .line 83
    :goto_52
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 84
    .line 85
    invoke-static {v1, v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorDouble(Landroid/database/Cursor;Ljava/lang/String;)D

    .line 86
    .line 87
    .line 88
    move-result-wide v8

    .line 89
    iput-wide v8, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 90
    .line 91
    goto :goto_1c

    .line 92
    :cond_5b
    cmp-long v1, v12, p3

    .line 93
    .line 94
    if-ltz v1, :cond_65

    .line 95
    .line 96
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 97
    .line 98
    invoke-interface {v1}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 99
    .line 100
    .line 101
    goto :goto_77

    .line 102
    :cond_65
    move-object v1, v8

    .line 103
    iget-wide v8, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 104
    .line 105
    invoke-static/range {v8 .. v13}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCurrentIntervalEnergy(DJJ)D

    .line 106
    .line 107
    .line 108
    move-result-wide v8

    .line 109
    add-double/2addr v14, v8

    .line 110
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mCursor:Landroid/database/Cursor;

    .line 111
    .line 112
    invoke-static {v8, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorDouble(Landroid/database/Cursor;Ljava/lang/String;)D

    .line 113
    .line 114
    .line 115
    move-result-wide v8

    .line 116
    iput-wide v8, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 117
    .line 118
    move-wide v10, v12

    .line 119
    goto :goto_1c

    .line 120
    :cond_77
    :goto_77
    cmp-long v1, v10, v6

    .line 121
    .line 122
    if-nez v1, :cond_85

    .line 123
    .line 124
    iget-wide v0, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 125
    .line 126
    move-wide/from16 v4, p3

    .line 127
    .line 128
    invoke-static/range {v0 .. v5}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCurrentIntervalEnergy(DJJ)D

    .line 129
    .line 130
    .line 131
    move-result-wide v0

    .line 132
    :goto_83
    add-double/2addr v14, v0

    .line 133
    return-wide v14

    .line 134
    :cond_85
    cmp-long v1, v10, p3

    .line 135
    .line 136
    if-gez v1, :cond_92

    .line 137
    .line 138
    iget-wide v8, v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mRateOfEnergyBurntInWatts:D

    .line 139
    .line 140
    move-wide/from16 v12, p3

    .line 141
    .line 142
    invoke-static/range {v8 .. v13}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getCurrentIntervalEnergy(DJJ)D

    .line 143
    .line 144
    .line 145
    move-result-wide v0

    .line 146
    goto :goto_83

    .line 147
    :cond_92
    return-wide v14
.end method

.method public final getReadCursorForDerivingBMR(JJLjava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 16

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    invoke-direct {v0, p5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTimeColumnName:Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {p6, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    iput-object v2, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 13
    .line 14
    new-instance v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 15
    .line 16
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 17
    .line 18
    invoke-direct {v3, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 19
    .line 20
    .line 21
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTimeColumnName:Ljava/lang/String;

    .line 22
    .line 23
    move-wide v5, p1

    .line 24
    move-wide v7, p3

    .line 25
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereBetweenTimeClause(Ljava/lang/String;JJ)V

    .line 26
    .line 27
    .line 28
    iput-object v3, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 29
    .line 30
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 31
    .line 32
    invoke-direct {p1}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 33
    .line 34
    .line 35
    const/4 p2, 0x1

    .line 36
    invoke-virtual {p1, v1, p2}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 37
    .line 38
    .line 39
    iput-object p1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 40
    .line 41
    new-instance p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 42
    .line 43
    invoke-direct {p1, p5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-static {p6, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object p3

    .line 50
    iput-object p3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 51
    .line 52
    new-instance p3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 53
    .line 54
    invoke-direct {p3, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p3, v1, v5, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLessThanOrEqualClause(Ljava/lang/String;J)V

    .line 58
    .line 59
    .line 60
    iput-object p3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 61
    .line 62
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object p2

    .line 66
    iput-object p2, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 67
    .line 68
    new-instance p2, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 69
    .line 70
    invoke-direct {p2}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 71
    .line 72
    .line 73
    const/4 p3, 0x0

    .line 74
    invoke-virtual {p2, v1, p3}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 75
    .line 76
    .line 77
    iput-object p2, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 78
    .line 79
    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    iput-object p1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mUnionReadRequests:Ljava/util/List;

    .line 84
    .line 85
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 86
    .line 87
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    return-object p0
.end method
