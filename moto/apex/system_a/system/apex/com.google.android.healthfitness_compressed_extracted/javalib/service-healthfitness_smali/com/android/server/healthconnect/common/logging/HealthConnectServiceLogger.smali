.class public final Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final MEDICAL_RESOURCE_TYPE_NOT_ASSIGNED_DEFAULT_VALUE:I = -0x1

.field public static final PHR_APIS:Ljava/util/Set;


# instance fields
.field public mCallerForegroundState:I

.field public mDuration:J

.field public mErrorCode:I

.field public mHealthDataServiceApiMethod:I

.field public mHealthDataServiceApiStatus:I

.field public mHoldsDataManagementPermission:Z

.field public mMedicalResourceTypes:Ljava/util/Set;

.field public mNumberOfRecords:I

.field public mPackageName:Ljava/lang/String;

.field public mRateLimit:I

.field public mRecordTypes:[I

.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 1
    const/16 v0, 0xa

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/16 v0, 0xb

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    const/16 v0, 0xc

    .line 14
    .line 15
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    const/16 v0, 0xd

    .line 20
    .line 21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    const/16 v0, 0xe

    .line 26
    .line 27
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    const/16 v0, 0xf

    .line 32
    .line 33
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    const/16 v0, 0x10

    .line 38
    .line 39
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v7

    .line 43
    const/16 v0, 0x11

    .line 44
    .line 45
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 46
    .line 47
    .line 48
    move-result-object v8

    .line 49
    const/16 v0, 0x12

    .line 50
    .line 51
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v9

    .line 55
    invoke-static/range {v1 .. v9}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    sput-object v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->PHR_APIS:Ljava/util/Set;

    .line 60
    .line 61
    return-void
.end method


# virtual methods
.method public final log()V
    .registers 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mRecordTypes:[I

    .line 4
    .line 5
    iget-boolean v2, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHoldsDataManagementPermission:Z

    .line 6
    .line 7
    if-eqz v2, :cond_a

    .line 8
    .line 9
    goto/16 :goto_e7

    .line 10
    .line 11
    :cond_a
    iget-object v3, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 12
    .line 13
    iget v5, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiMethod:I

    .line 14
    .line 15
    iget v6, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiStatus:I

    .line 16
    .line 17
    iget v7, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mErrorCode:I

    .line 18
    .line 19
    iget-wide v8, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mDuration:J

    .line 20
    .line 21
    iget v10, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mNumberOfRecords:I

    .line 22
    .line 23
    iget v11, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mRateLimit:I

    .line 24
    .line 25
    iget v12, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mCallerForegroundState:I

    .line 26
    .line 27
    iget-object v13, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mPackageName:Ljava/lang/String;

    .line 28
    .line 29
    const/16 v4, 0x268

    .line 30
    .line 31
    invoke-virtual/range {v3 .. v13}, Landroid/health/HealthFitnessStatsLog;->write(IIIIJIIILjava/lang/String;)V

    .line 32
    .line 33
    .line 34
    sget-object v2, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->PHR_APIS:Ljava/util/Set;

    .line 35
    .line 36
    iget v3, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiMethod:I

    .line 37
    .line 38
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    const/4 v3, 0x5

    .line 47
    const/4 v4, 0x4

    .line 48
    const/4 v5, 0x3

    .line 49
    const/4 v6, 0x2

    .line 50
    const/4 v7, 0x1

    .line 51
    const/4 v8, 0x0

    .line 52
    if-nez v2, :cond_88

    .line 53
    .line 54
    iget-object v2, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mMedicalResourceTypes:Ljava/util/Set;

    .line 55
    .line 56
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-nez v2, :cond_3e

    .line 61
    .line 62
    goto :goto_88

    .line 63
    :cond_3e
    iget-object v9, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 64
    .line 65
    iget v11, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiMethod:I

    .line 66
    .line 67
    iget v12, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiStatus:I

    .line 68
    .line 69
    iget v13, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mErrorCode:I

    .line 70
    .line 71
    iget-wide v14, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mDuration:J

    .line 72
    .line 73
    iget-object v0, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mPackageName:Ljava/lang/String;

    .line 74
    .line 75
    aget v2, v1, v8

    .line 76
    .line 77
    const/4 v8, -0x1

    .line 78
    if-ne v2, v8, :cond_50

    .line 79
    .line 80
    const/4 v2, 0x1

    .line 81
    :cond_50
    move/from16 v17, v2

    .line 82
    .line 83
    aget v2, v1, v7

    .line 84
    .line 85
    const/4 v8, -0x1

    .line 86
    if-ne v2, v8, :cond_5a

    .line 87
    .line 88
    move/from16 v18, v7

    .line 89
    .line 90
    goto :goto_5c

    .line 91
    :cond_5a
    move/from16 v18, v2

    .line 92
    .line 93
    :goto_5c
    aget v2, v1, v6

    .line 94
    .line 95
    if-ne v2, v8, :cond_63

    .line 96
    .line 97
    move/from16 v19, v7

    .line 98
    .line 99
    goto :goto_65

    .line 100
    :cond_63
    move/from16 v19, v2

    .line 101
    .line 102
    :goto_65
    aget v2, v1, v5

    .line 103
    .line 104
    if-ne v2, v8, :cond_6c

    .line 105
    .line 106
    move/from16 v20, v7

    .line 107
    .line 108
    goto :goto_6e

    .line 109
    :cond_6c
    move/from16 v20, v2

    .line 110
    .line 111
    :goto_6e
    aget v2, v1, v4

    .line 112
    .line 113
    if-ne v2, v8, :cond_75

    .line 114
    .line 115
    move/from16 v21, v7

    .line 116
    .line 117
    goto :goto_77

    .line 118
    :cond_75
    move/from16 v21, v2

    .line 119
    .line 120
    :goto_77
    aget v1, v1, v3

    .line 121
    .line 122
    if-ne v1, v8, :cond_7e

    .line 123
    .line 124
    move/from16 v22, v7

    .line 125
    .line 126
    goto :goto_80

    .line 127
    :cond_7e
    move/from16 v22, v1

    .line 128
    .line 129
    :goto_80
    const/16 v10, 0x283

    .line 130
    .line 131
    move-object/from16 v16, v0

    .line 132
    .line 133
    invoke-virtual/range {v9 .. v22}, Landroid/health/HealthFitnessStatsLog;->write(IIIIJLjava/lang/String;IIIIII)V

    .line 134
    .line 135
    .line 136
    return-void

    .line 137
    :cond_88
    :goto_88
    iget-object v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mMedicalResourceTypes:Ljava/util/Set;

    .line 138
    .line 139
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    .line 140
    .line 141
    .line 142
    move-result v1

    .line 143
    if-eqz v1, :cond_9f

    .line 144
    .line 145
    iget-object v9, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 146
    .line 147
    iget v11, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiMethod:I

    .line 148
    .line 149
    iget v12, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiStatus:I

    .line 150
    .line 151
    iget-object v13, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mPackageName:Ljava/lang/String;

    .line 152
    .line 153
    const/16 v10, 0x3d4

    .line 154
    .line 155
    const/4 v14, -0x1

    .line 156
    invoke-virtual/range {v9 .. v14}, Landroid/health/HealthFitnessStatsLog;->write(IIILjava/lang/String;I)V

    .line 157
    .line 158
    .line 159
    return-void

    .line 160
    :cond_9f
    iget-object v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mMedicalResourceTypes:Ljava/util/Set;

    .line 161
    .line 162
    check-cast v1, Ljava/util/HashSet;

    .line 163
    .line 164
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 165
    .line 166
    .line 167
    move-result-object v1

    .line 168
    :goto_a7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 169
    .line 170
    .line 171
    move-result v2

    .line 172
    if-eqz v2, :cond_e7

    .line 173
    .line 174
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object v2

    .line 178
    check-cast v2, Ljava/lang/Integer;

    .line 179
    .line 180
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 181
    .line 182
    .line 183
    move-result v2

    .line 184
    packed-switch v2, :pswitch_data_e8

    .line 185
    .line 186
    .line 187
    move v14, v8

    .line 188
    goto :goto_d9

    .line 189
    :pswitch_bc
    const/16 v2, 0xc

    .line 190
    .line 191
    :goto_be
    move v14, v2

    .line 192
    goto :goto_d9

    .line 193
    :pswitch_c0
    const/16 v2, 0xb

    .line 194
    .line 195
    goto :goto_be

    .line 196
    :pswitch_c3
    const/16 v2, 0xa

    .line 197
    .line 198
    goto :goto_be

    .line 199
    :pswitch_c6
    const/16 v2, 0x9

    .line 200
    .line 201
    goto :goto_be

    .line 202
    :pswitch_c9
    const/16 v2, 0x8

    .line 203
    .line 204
    goto :goto_be

    .line 205
    :pswitch_cc
    const/4 v2, 0x7

    .line 206
    goto :goto_be

    .line 207
    :pswitch_ce
    const/4 v2, 0x6

    .line 208
    goto :goto_be

    .line 209
    :pswitch_d0
    move v14, v3

    .line 210
    goto :goto_d9

    .line 211
    :pswitch_d2
    move v14, v4

    .line 212
    goto :goto_d9

    .line 213
    :pswitch_d4
    move v14, v5

    .line 214
    goto :goto_d9

    .line 215
    :pswitch_d6
    move v14, v6

    .line 216
    goto :goto_d9

    .line 217
    :pswitch_d8
    move v14, v7

    .line 218
    :goto_d9
    iget-object v9, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 219
    .line 220
    iget v11, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiMethod:I

    .line 221
    .line 222
    iget v12, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mHealthDataServiceApiStatus:I

    .line 223
    .line 224
    iget-object v13, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->mPackageName:Ljava/lang/String;

    .line 225
    .line 226
    const/16 v10, 0x3d4

    .line 227
    .line 228
    invoke-virtual/range {v9 .. v14}, Landroid/health/HealthFitnessStatsLog;->write(IIILjava/lang/String;I)V

    .line 229
    .line 230
    .line 231
    goto :goto_a7

    .line 232
    :cond_e7
    :goto_e7
    return-void

    .line 233
    :pswitch_data_e8
    .packed-switch 0x1
        :pswitch_d8
        :pswitch_d6
        :pswitch_d4
        :pswitch_d2
        :pswitch_d0
        :pswitch_ce
        :pswitch_cc
        :pswitch_c9
        :pswitch_c6
        :pswitch_c3
        :pswitch_c0
        :pswitch_bc
    .end packed-switch
.end method
