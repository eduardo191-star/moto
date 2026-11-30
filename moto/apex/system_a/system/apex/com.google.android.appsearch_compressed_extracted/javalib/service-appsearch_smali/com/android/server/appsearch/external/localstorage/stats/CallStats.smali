.class public final Lcom/android/server/appsearch/external/localstorage/stats/CallStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mCallReceivedTimestampMillis:J

.field public final mCallType:I

.field public final mDatabase:Ljava/lang/String;

.field public final mEstimatedBinderLatencyMillis:I

.field public final mExecutorAcquisitionLatencyMillis:I

.field public final mNumOperationsFailed:I

.field public final mNumOperationsSucceeded:I

.field public final mOnExecutorLatencyMillis:I

.field public final mPackageName:Ljava/lang/String;

.field public final mStatusCode:I

.field public final mTotalLatencyMillis:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mPackageName:Ljava/lang/String;

    .line 7
    .line 8
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mDatabase:Ljava/lang/String;

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mStatusCode:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mTotalLatencyMillis:I

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallType:I

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mEstimatedBinderLatencyMillis:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mNumOperationsSucceeded:I

    .line 31
    .line 32
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 33
    .line 34
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mNumOperationsFailed:I

    .line 35
    .line 36
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 37
    .line 38
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallReceivedTimestampMillis:J

    .line 39
    .line 40
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 41
    .line 42
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mExecutorAcquisitionLatencyMillis:I

    .line 43
    .line 44
    iget p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 45
    .line 46
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mOnExecutorLatencyMillis:I

    .line 47
    .line 48
    return-void
.end method

.method public static getAllApiCallTypes()Ljava/util/Set;
    .registers 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/util/ArraySet;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    const/4 v1, 0x2

    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    const/4 v1, 0x3

    .line 14
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    const/4 v1, 0x4

    .line 19
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object v5

    .line 23
    const/4 v1, 0x5

    .line 24
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    const/16 v1, 0x9

    .line 29
    .line 30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v7

    .line 34
    const/16 v1, 0xb

    .line 35
    .line 36
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 37
    .line 38
    .line 39
    move-result-object v8

    .line 40
    const/16 v1, 0xc

    .line 41
    .line 42
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v9

    .line 46
    const/16 v1, 0xd

    .line 47
    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object v10

    .line 52
    const/16 v1, 0xf

    .line 53
    .line 54
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object v11

    .line 58
    const/16 v1, 0x11

    .line 59
    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v12

    .line 64
    const/16 v1, 0x12

    .line 65
    .line 66
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object v13

    .line 70
    const/16 v1, 0x13

    .line 71
    .line 72
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 73
    .line 74
    .line 75
    move-result-object v14

    .line 76
    const/16 v1, 0x14

    .line 77
    .line 78
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v15

    .line 82
    const/16 v1, 0x15

    .line 83
    .line 84
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v16

    .line 88
    const/16 v1, 0x16

    .line 89
    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v17

    .line 94
    const/16 v1, 0x17

    .line 95
    .line 96
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v18

    .line 100
    const/16 v1, 0x18

    .line 101
    .line 102
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object v19

    .line 106
    const/16 v1, 0x19

    .line 107
    .line 108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v20

    .line 112
    const/16 v1, 0x1a

    .line 113
    .line 114
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v21

    .line 118
    const/16 v1, 0x1b

    .line 119
    .line 120
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 121
    .line 122
    .line 123
    move-result-object v22

    .line 124
    const/16 v1, 0x1c

    .line 125
    .line 126
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 127
    .line 128
    .line 129
    move-result-object v23

    .line 130
    const/16 v1, 0x1d

    .line 131
    .line 132
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 133
    .line 134
    .line 135
    move-result-object v24

    .line 136
    const/16 v1, 0x1e

    .line 137
    .line 138
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 139
    .line 140
    .line 141
    move-result-object v25

    .line 142
    const/16 v1, 0x1f

    .line 143
    .line 144
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 145
    .line 146
    .line 147
    move-result-object v26

    .line 148
    const/16 v1, 0x20

    .line 149
    .line 150
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 151
    .line 152
    .line 153
    move-result-object v27

    .line 154
    const/16 v1, 0x21

    .line 155
    .line 156
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v28

    .line 160
    const/16 v1, 0x22

    .line 161
    .line 162
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    .line 164
    .line 165
    move-result-object v29

    .line 166
    const/16 v1, 0x23

    .line 167
    .line 168
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 169
    .line 170
    .line 171
    move-result-object v30

    .line 172
    const/16 v1, 0x24

    .line 173
    .line 174
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 175
    .line 176
    .line 177
    move-result-object v31

    .line 178
    const/16 v1, 0x25

    .line 179
    .line 180
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 181
    .line 182
    .line 183
    move-result-object v32

    .line 184
    const/16 v1, 0x26

    .line 185
    .line 186
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 187
    .line 188
    .line 189
    move-result-object v33

    .line 190
    const/16 v1, 0x27

    .line 191
    .line 192
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 193
    .line 194
    .line 195
    move-result-object v34

    .line 196
    const/16 v1, 0x28

    .line 197
    .line 198
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 199
    .line 200
    .line 201
    move-result-object v35

    .line 202
    const/16 v1, 0x29

    .line 203
    .line 204
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 205
    .line 206
    .line 207
    move-result-object v36

    .line 208
    const/16 v1, 0x2a

    .line 209
    .line 210
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 211
    .line 212
    .line 213
    move-result-object v37

    .line 214
    filled-new-array/range {v2 .. v37}, [Ljava/lang/Integer;

    .line 215
    .line 216
    .line 217
    move-result-object v1

    .line 218
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 219
    .line 220
    .line 221
    move-result-object v1

    .line 222
    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 223
    .line 224
    .line 225
    return-object v0
.end method

.method public static getApiCallTypeFromName(Ljava/lang/String;)I
    .registers 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    const/16 v2, 0x1b

    .line 11
    .line 12
    const/16 v3, 0x1a

    .line 13
    .line 14
    const/16 v4, 0x19

    .line 15
    .line 16
    const/16 v5, 0x18

    .line 17
    .line 18
    const/16 v6, 0x17

    .line 19
    .line 20
    const/16 v7, 0x16

    .line 21
    .line 22
    const/16 v8, 0x15

    .line 23
    .line 24
    const/16 v9, 0x14

    .line 25
    .line 26
    const/16 v10, 0x13

    .line 27
    .line 28
    const/16 v11, 0x12

    .line 29
    .line 30
    const/16 v12, 0x11

    .line 31
    .line 32
    const/16 v13, 0xf

    .line 33
    .line 34
    const/16 v14, 0xd

    .line 35
    .line 36
    const/16 v15, 0xc

    .line 37
    .line 38
    const/16 v16, 0xb

    .line 39
    .line 40
    const/16 v17, 0x9

    .line 41
    .line 42
    const/16 v18, 0x5

    .line 43
    .line 44
    const/16 v19, 0x4

    .line 45
    .line 46
    const/16 v20, 0x3

    .line 47
    .line 48
    const/16 v21, 0x2

    .line 49
    .line 50
    const/16 v22, 0x1

    .line 51
    .line 52
    const/16 v23, 0x0

    .line 53
    .line 54
    const/16 v24, -0x1

    .line 55
    .line 56
    sparse-switch v1, :sswitch_data_2ae

    .line 57
    .line 58
    .line 59
    goto/16 :goto_25c

    .line 60
    .line 61
    :sswitch_3c
    const-string v1, "appOpenEventIndexer"

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-nez v0, :cond_46

    .line 68
    .line 69
    goto/16 :goto_25c

    .line 70
    .line 71
    :cond_46
    const/16 v24, 0x27

    .line 72
    .line 73
    goto/16 :goto_25c

    .line 74
    .line 75
    :sswitch_4a
    const-string v1, "localReportUsage"

    .line 76
    .line 77
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-nez v0, :cond_54

    .line 82
    .line 83
    goto/16 :goto_25c

    .line 84
    .line 85
    :cond_54
    const/16 v24, 0x26

    .line 86
    .line 87
    goto/16 :goto_25c

    .line 88
    .line 89
    :sswitch_58
    const-string v1, "localSearchSuggestion"

    .line 90
    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    if-nez v0, :cond_62

    .line 96
    .line 97
    goto/16 :goto_25c

    .line 98
    .line 99
    :cond_62
    const/16 v24, 0x25

    .line 100
    .line 101
    goto/16 :goto_25c

    .line 102
    .line 103
    :sswitch_66
    const-string v1, "openReadBlob"

    .line 104
    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    if-nez v0, :cond_70

    .line 110
    .line 111
    goto/16 :goto_25c

    .line 112
    .line 113
    :cond_70
    const/16 v24, 0x24

    .line 114
    .line 115
    goto/16 :goto_25c

    .line 116
    .line 117
    :sswitch_74
    const-string v1, "executeAppFunction"

    .line 118
    .line 119
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    if-nez v0, :cond_7e

    .line 124
    .line 125
    goto/16 :goto_25c

    .line 126
    .line 127
    :cond_7e
    const/16 v24, 0x23

    .line 128
    .line 129
    goto/16 :goto_25c

    .line 130
    .line 131
    :sswitch_82
    const-string v1, "localSearch"

    .line 132
    .line 133
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    if-nez v0, :cond_8c

    .line 138
    .line 139
    goto/16 :goto_25c

    .line 140
    .line 141
    :cond_8c
    const/16 v24, 0x22

    .line 142
    .line 143
    goto/16 :goto_25c

    .line 144
    .line 145
    :sswitch_90
    const-string v1, "localRemoveBySearch"

    .line 146
    .line 147
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    move-result v0

    .line 151
    if-nez v0, :cond_9a

    .line 152
    .line 153
    goto/16 :goto_25c

    .line 154
    .line 155
    :cond_9a
    const/16 v24, 0x21

    .line 156
    .line 157
    goto/16 :goto_25c

    .line 158
    .line 159
    :sswitch_9e
    const-string v1, "manuallyScheduleFlush"

    .line 160
    .line 161
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    move-result v0

    .line 165
    if-nez v0, :cond_a8

    .line 166
    .line 167
    goto/16 :goto_25c

    .line 168
    .line 169
    :cond_a8
    const/16 v24, 0x20

    .line 170
    .line 171
    goto/16 :goto_25c

    .line 172
    .line 173
    :sswitch_ac
    const-string v1, "localGetNextPage"

    .line 174
    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    move-result v0

    .line 179
    if-nez v0, :cond_b6

    .line 180
    .line 181
    goto/16 :goto_25c

    .line 182
    .line 183
    :cond_b6
    const/16 v24, 0x1f

    .line 184
    .line 185
    goto/16 :goto_25c

    .line 186
    .line 187
    :sswitch_ba
    const-string v1, "localPutDocumentsFromFile"

    .line 188
    .line 189
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 190
    .line 191
    .line 192
    move-result v0

    .line 193
    if-nez v0, :cond_c4

    .line 194
    .line 195
    goto/16 :goto_25c

    .line 196
    .line 197
    :cond_c4
    const/16 v24, 0x1e

    .line 198
    .line 199
    goto/16 :goto_25c

    .line 200
    .line 201
    :sswitch_c8
    const-string v1, "removeBlob"

    .line 202
    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    move-result v0

    .line 207
    if-nez v0, :cond_d2

    .line 208
    .line 209
    goto/16 :goto_25c

    .line 210
    .line 211
    :cond_d2
    const/16 v24, 0x1d

    .line 212
    .line 213
    goto/16 :goto_25c

    .line 214
    .line 215
    :sswitch_d6
    const-string v1, "commitBlob"

    .line 216
    .line 217
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    move-result v0

    .line 221
    if-nez v0, :cond_e0

    .line 222
    .line 223
    goto/16 :goto_25c

    .line 224
    .line 225
    :cond_e0
    const/16 v24, 0x1c

    .line 226
    .line 227
    goto/16 :goto_25c

    .line 228
    .line 229
    :sswitch_e4
    const-string v1, "initialize"

    .line 230
    .line 231
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 232
    .line 233
    .line 234
    move-result v0

    .line 235
    if-nez v0, :cond_ee

    .line 236
    .line 237
    goto/16 :goto_25c

    .line 238
    .line 239
    :cond_ee
    move/from16 v24, v2

    .line 240
    .line 241
    goto/16 :goto_25c

    .line 242
    .line 243
    :sswitch_f2
    const-string v1, "onUserUnlocking"

    .line 244
    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    move-result v0

    .line 249
    if-nez v0, :cond_fc

    .line 250
    .line 251
    goto/16 :goto_25c

    .line 252
    .line 253
    :cond_fc
    move/from16 v24, v3

    .line 254
    .line 255
    goto/16 :goto_25c

    .line 256
    .line 257
    :sswitch_100
    const-string v1, "scheduledFlush"

    .line 258
    .line 259
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 260
    .line 261
    .line 262
    move-result v0

    .line 263
    if-nez v0, :cond_10a

    .line 264
    .line 265
    goto/16 :goto_25c

    .line 266
    .line 267
    :cond_10a
    move/from16 v24, v4

    .line 268
    .line 269
    goto/16 :goto_25c

    .line 270
    .line 271
    :sswitch_10e
    const-string v1, "localWriteSearchResultsToFile"

    .line 272
    .line 273
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 274
    .line 275
    .line 276
    move-result v0

    .line 277
    if-nez v0, :cond_118

    .line 278
    .line 279
    goto/16 :goto_25c

    .line 280
    .line 281
    :cond_118
    move/from16 v24, v5

    .line 282
    .line 283
    goto/16 :goto_25c

    .line 284
    .line 285
    :sswitch_11c
    const-string v1, "globalUnregisterObserverCallback"

    .line 286
    .line 287
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 288
    .line 289
    .line 290
    move-result v0

    .line 291
    if-nez v0, :cond_126

    .line 292
    .line 293
    goto/16 :goto_25c

    .line 294
    .line 295
    :cond_126
    move/from16 v24, v6

    .line 296
    .line 297
    goto/16 :goto_25c

    .line 298
    .line 299
    :sswitch_12a
    const-string v1, "persistToDiskJob"

    .line 300
    .line 301
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 302
    .line 303
    .line 304
    move-result v0

    .line 305
    if-nez v0, :cond_134

    .line 306
    .line 307
    goto/16 :goto_25c

    .line 308
    .line 309
    :cond_134
    move/from16 v24, v7

    .line 310
    .line 311
    goto/16 :goto_25c

    .line 312
    .line 313
    :sswitch_138
    const-string v1, "localGetStorageInfo"

    .line 314
    .line 315
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 316
    .line 317
    .line 318
    move-result v0

    .line 319
    if-nez v0, :cond_142

    .line 320
    .line 321
    goto/16 :goto_25c

    .line 322
    .line 323
    :cond_142
    move/from16 v24, v8

    .line 324
    .line 325
    goto/16 :goto_25c

    .line 326
    .line 327
    :sswitch_146
    const-string v1, "setBlobVisibility"

    .line 328
    .line 329
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result v0

    .line 333
    if-nez v0, :cond_150

    .line 334
    .line 335
    goto/16 :goto_25c

    .line 336
    .line 337
    :cond_150
    move/from16 v24, v9

    .line 338
    .line 339
    goto/16 :goto_25c

    .line 340
    .line 341
    :sswitch_154
    const-string v1, "prunePackageData"

    .line 342
    .line 343
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 344
    .line 345
    .line 346
    move-result v0

    .line 347
    if-nez v0, :cond_15e

    .line 348
    .line 349
    goto/16 :goto_25c

    .line 350
    .line 351
    :cond_15e
    move/from16 v24, v10

    .line 352
    .line 353
    goto/16 :goto_25c

    .line 354
    .line 355
    :sswitch_162
    const-string v1, "localGetDocuments"

    .line 356
    .line 357
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 358
    .line 359
    .line 360
    move-result v0

    .line 361
    if-nez v0, :cond_16c

    .line 362
    .line 363
    goto/16 :goto_25c

    .line 364
    .line 365
    :cond_16c
    move/from16 v24, v11

    .line 366
    .line 367
    goto/16 :goto_25c

    .line 368
    .line 369
    :sswitch_170
    const-string v1, "flush"

    .line 370
    .line 371
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 372
    .line 373
    .line 374
    move-result v0

    .line 375
    if-nez v0, :cond_17a

    .line 376
    .line 377
    goto/16 :goto_25c

    .line 378
    .line 379
    :cond_17a
    move/from16 v24, v12

    .line 380
    .line 381
    goto/16 :goto_25c

    .line 382
    .line 383
    :sswitch_17e
    const-string v1, "close"

    .line 384
    .line 385
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 386
    .line 387
    .line 388
    move-result v0

    .line 389
    if-nez v0, :cond_188

    .line 390
    .line 391
    goto/16 :goto_25c

    .line 392
    .line 393
    :cond_188
    const/16 v24, 0x10

    .line 394
    .line 395
    goto/16 :goto_25c

    .line 396
    .line 397
    :sswitch_18c
    const-string v1, "globalReportUsage"

    .line 398
    .line 399
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 400
    .line 401
    .line 402
    move-result v0

    .line 403
    if-nez v0, :cond_196

    .line 404
    .line 405
    goto/16 :goto_25c

    .line 406
    .line 407
    :cond_196
    move/from16 v24, v13

    .line 408
    .line 409
    goto/16 :goto_25c

    .line 410
    .line 411
    :sswitch_19a
    const-string v1, "globalOpenReadBlob"

    .line 412
    .line 413
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 414
    .line 415
    .line 416
    move-result v0

    .line 417
    if-nez v0, :cond_1a4

    .line 418
    .line 419
    goto/16 :goto_25c

    .line 420
    .line 421
    :cond_1a4
    const/16 v24, 0xe

    .line 422
    .line 423
    goto/16 :goto_25c

    .line 424
    .line 425
    :sswitch_1a8
    const-string v1, "isolatedStorageDataMigration"

    .line 426
    .line 427
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 428
    .line 429
    .line 430
    move-result v0

    .line 431
    if-nez v0, :cond_1b2

    .line 432
    .line 433
    goto/16 :goto_25c

    .line 434
    .line 435
    :cond_1b2
    move/from16 v24, v14

    .line 436
    .line 437
    goto/16 :goto_25c

    .line 438
    .line 439
    :sswitch_1b6
    const-string v1, "globalGetSchema"

    .line 440
    .line 441
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 442
    .line 443
    .line 444
    move-result v0

    .line 445
    if-nez v0, :cond_1c0

    .line 446
    .line 447
    goto/16 :goto_25c

    .line 448
    .line 449
    :cond_1c0
    move/from16 v24, v15

    .line 450
    .line 451
    goto/16 :goto_25c

    .line 452
    .line 453
    :sswitch_1c4
    const-string v1, "invalidateNextPageToken"

    .line 454
    .line 455
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 456
    .line 457
    .line 458
    move-result v0

    .line 459
    if-nez v0, :cond_1ce

    .line 460
    .line 461
    goto/16 :goto_25c

    .line 462
    .line 463
    :cond_1ce
    move/from16 v24, v16

    .line 464
    .line 465
    goto/16 :goto_25c

    .line 466
    .line 467
    :sswitch_1d2
    const-string v1, "globalGetNextPage"

    .line 468
    .line 469
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 470
    .line 471
    .line 472
    move-result v0

    .line 473
    if-nez v0, :cond_1dc

    .line 474
    .line 475
    goto/16 :goto_25c

    .line 476
    .line 477
    :cond_1dc
    const/16 v24, 0xa

    .line 478
    .line 479
    goto/16 :goto_25c

    .line 480
    .line 481
    :sswitch_1e0
    const-string v1, "globalSearch"

    .line 482
    .line 483
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 484
    .line 485
    .line 486
    move-result v0

    .line 487
    if-nez v0, :cond_1ea

    .line 488
    .line 489
    goto/16 :goto_25c

    .line 490
    .line 491
    :cond_1ea
    move/from16 v24, v17

    .line 492
    .line 493
    goto/16 :goto_25c

    .line 494
    .line 495
    :sswitch_1ee
    const-string v1, "localGetSchema"

    .line 496
    .line 497
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 498
    .line 499
    .line 500
    move-result v0

    .line 501
    if-nez v0, :cond_1f8

    .line 502
    .line 503
    goto/16 :goto_25c

    .line 504
    .line 505
    :cond_1f8
    const/16 v24, 0x8

    .line 506
    .line 507
    goto/16 :goto_25c

    .line 508
    .line 509
    :sswitch_1fc
    const-string v1, "globalGetDocuments"

    .line 510
    .line 511
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 512
    .line 513
    .line 514
    move-result v0

    .line 515
    if-nez v0, :cond_206

    .line 516
    .line 517
    goto/16 :goto_25c

    .line 518
    .line 519
    :cond_206
    const/16 v24, 0x7

    .line 520
    .line 521
    goto :goto_25c

    .line 522
    :sswitch_209
    const-string v1, "localSetSchema"

    .line 523
    .line 524
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 525
    .line 526
    .line 527
    move-result v0

    .line 528
    if-nez v0, :cond_212

    .line 529
    .line 530
    goto :goto_25c

    .line 531
    :cond_212
    const/16 v24, 0x6

    .line 532
    .line 533
    goto :goto_25c

    .line 534
    :sswitch_215
    const-string v1, "localRemoveByDocumentId"

    .line 535
    .line 536
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 537
    .line 538
    .line 539
    move-result v0

    .line 540
    if-nez v0, :cond_21e

    .line 541
    .line 542
    goto :goto_25c

    .line 543
    :cond_21e
    move/from16 v24, v18

    .line 544
    .line 545
    goto :goto_25c

    .line 546
    :sswitch_221
    const-string v1, "openWriteBlob"

    .line 547
    .line 548
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 549
    .line 550
    .line 551
    move-result v0

    .line 552
    if-nez v0, :cond_22a

    .line 553
    .line 554
    goto :goto_25c

    .line 555
    :cond_22a
    move/from16 v24, v19

    .line 556
    .line 557
    goto :goto_25c

    .line 558
    :sswitch_22d
    const-string v1, "localGetNamespaces"

    .line 559
    .line 560
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 561
    .line 562
    .line 563
    move-result v0

    .line 564
    if-nez v0, :cond_236

    .line 565
    .line 566
    goto :goto_25c

    .line 567
    :cond_236
    move/from16 v24, v20

    .line 568
    .line 569
    goto :goto_25c

    .line 570
    :sswitch_239
    const-string v1, "handlePackageRemoved"

    .line 571
    .line 572
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 573
    .line 574
    .line 575
    move-result v0

    .line 576
    if-nez v0, :cond_242

    .line 577
    .line 578
    goto :goto_25c

    .line 579
    :cond_242
    move/from16 v24, v21

    .line 580
    .line 581
    goto :goto_25c

    .line 582
    :sswitch_245
    const-string v1, "localPutDocuments"

    .line 583
    .line 584
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 585
    .line 586
    .line 587
    move-result v0

    .line 588
    if-nez v0, :cond_24e

    .line 589
    .line 590
    goto :goto_25c

    .line 591
    :cond_24e
    move/from16 v24, v22

    .line 592
    .line 593
    goto :goto_25c

    .line 594
    :sswitch_251
    const-string v1, "globalRegisterObserverCallback"

    .line 595
    .line 596
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 597
    .line 598
    .line 599
    move-result v0

    .line 600
    if-nez v0, :cond_25a

    .line 601
    .line 602
    goto :goto_25c

    .line 603
    :cond_25a
    move/from16 v24, v23

    .line 604
    .line 605
    :goto_25c
    packed-switch v24, :pswitch_data_350

    .line 606
    .line 607
    .line 608
    return v23

    .line 609
    :pswitch_260
    const/16 v0, 0x26

    .line 610
    .line 611
    return v0

    .line 612
    :pswitch_263
    return v3

    .line 613
    :pswitch_264
    return v5

    .line 614
    :pswitch_265
    const/16 v0, 0x22

    .line 615
    .line 616
    return v0

    .line 617
    :pswitch_268
    const/16 v0, 0x1f

    .line 618
    .line 619
    return v0

    .line 620
    :pswitch_26b
    return v17

    .line 621
    :pswitch_26c
    return v14

    .line 622
    :pswitch_26d
    const/16 v0, 0x2e

    .line 623
    .line 624
    return v0

    .line 625
    :pswitch_270
    return v9

    .line 626
    :pswitch_271
    return v6

    .line 627
    :pswitch_272
    const/16 v0, 0x24

    .line 628
    .line 629
    return v0

    .line 630
    :pswitch_275
    const/16 v0, 0x21

    .line 631
    .line 632
    return v0

    .line 633
    :pswitch_278
    return v22

    .line 634
    :pswitch_279
    const/16 v0, 0x2b

    .line 635
    .line 636
    return v0

    .line 637
    :pswitch_27c
    const/16 v0, 0x2d

    .line 638
    .line 639
    return v0

    .line 640
    :pswitch_27f
    return v7

    .line 641
    :pswitch_280
    const/16 v0, 0x1d

    .line 642
    .line 643
    return v0

    .line 644
    :pswitch_283
    const/16 v0, 0x2a

    .line 645
    .line 646
    return v0

    .line 647
    :pswitch_286
    return v2

    .line 648
    :pswitch_287
    const/16 v0, 0x25

    .line 649
    .line 650
    return v0

    .line 651
    :pswitch_28a
    const/16 v0, 0x28

    .line 652
    .line 653
    return v0

    .line 654
    :pswitch_28d
    return v19

    .line 655
    :pswitch_28e
    return v16

    .line 656
    :pswitch_28f
    const/16 v0, 0x29

    .line 657
    .line 658
    return v0

    .line 659
    :pswitch_292
    return v4

    .line 660
    :pswitch_293
    const/16 v0, 0x23

    .line 661
    .line 662
    return v0

    .line 663
    :pswitch_296
    const/16 v0, 0x27

    .line 664
    .line 665
    return v0

    .line 666
    :pswitch_299
    return v12

    .line 667
    :pswitch_29a
    return v8

    .line 668
    :pswitch_29b
    const/16 v0, 0x1e

    .line 669
    .line 670
    return v0

    .line 671
    :pswitch_29e
    return v15

    .line 672
    :pswitch_29f
    return v11

    .line 673
    :pswitch_2a0
    return v13

    .line 674
    :pswitch_2a1
    return v21

    .line 675
    :pswitch_2a2
    return v18

    .line 676
    :pswitch_2a3
    const/16 v0, 0x20

    .line 677
    .line 678
    return v0

    .line 679
    :pswitch_2a6
    return v10

    .line 680
    :pswitch_2a7
    const/16 v0, 0x2c

    .line 681
    .line 682
    return v0

    .line 683
    :pswitch_2aa
    return v20

    .line 684
    :pswitch_2ab
    const/16 v0, 0x1c

    .line 685
    .line 686
    return v0

    .line 687
    :sswitch_data_2ae
    .sparse-switch
        -0x76d3633f -> :sswitch_251
        -0x60ecd48c -> :sswitch_245
        -0x60cf6a7e -> :sswitch_239
        -0x6008fb3d -> :sswitch_22d
        -0x5e179f0e -> :sswitch_221
        -0x54aefb44 -> :sswitch_215
        -0x3ea90a88 -> :sswitch_209
        -0x37a040bb -> :sswitch_1fc
        -0x31de3e94 -> :sswitch_1ee
        -0x282e30d5 -> :sswitch_1e0
        -0x2254020b -> :sswitch_1d2
        -0x221a0a84 -> :sswitch_1c4
        -0x124823cc -> :sswitch_1b6
        -0x10d02cbe -> :sswitch_1a8
        -0xeb82200 -> :sswitch_19a
        -0x25296d6 -> :sswitch_18c
        0x5a5ddf8 -> :sswitch_17e
        0x5d03b04 -> :sswitch_170
        0xb892f0d -> :sswitch_162
        0xcd63f06 -> :sswitch_154
        0xcd78391 -> :sswitch_146
        0x106d80de -> :sswitch_138
        0x10d3e271 -> :sswitch_12a
        0x13300b9a -> :sswitch_11c
        0x1e5ed591 -> :sswitch_10e
        0x222fee57 -> :sswitch_100
        0x22576ef4 -> :sswitch_f2
        0x33ebcb90 -> :sswitch_e4
        0x3ca95974 -> :sswitch_d6
        0x4172ba41 -> :sswitch_c8
        0x435e77da -> :sswitch_ba
        0x4b31752d -> :sswitch_ac
        0x4ddde19a -> :sswitch_9e
        0x4f4aedce -> :sswitch_90
        0x539cb4f3 -> :sswitch_82
        0x54b48664 -> :sswitch_74
        0x6092e2bd -> :sswitch_66
        0x61970757 -> :sswitch_58
        0x6b32e062 -> :sswitch_4a
        0x7044e4b0 -> :sswitch_3c
    .end sparse-switch

    .line 688
    .line 689
    .line 690
    .line 691
    .line 692
    .line 693
    .line 694
    .line 695
    .line 696
    .line 697
    .line 698
    .line 699
    .line 700
    .line 701
    .line 702
    .line 703
    .line 704
    .line 705
    .line 706
    .line 707
    .line 708
    .line 709
    .line 710
    .line 711
    .line 712
    .line 713
    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    .line 744
    .line 745
    .line 746
    .line 747
    .line 748
    .line 749
    .line 750
    .line 751
    .line 752
    .line 753
    .line 754
    .line 755
    .line 756
    .line 757
    .line 758
    .line 759
    .line 760
    .line 761
    .line 762
    .line 763
    .line 764
    .line 765
    .line 766
    .line 767
    .line 768
    .line 769
    .line 770
    .line 771
    .line 772
    .line 773
    .line 774
    .line 775
    .line 776
    .line 777
    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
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
    .line 840
    .line 841
    .line 842
    .line 843
    .line 844
    .line 845
    .line 846
    .line 847
    .line 848
    .line 849
    :pswitch_data_350
    .packed-switch 0x0
        :pswitch_2ab
        :pswitch_2aa
        :pswitch_2a7
        :pswitch_2a6
        :pswitch_2a3
        :pswitch_2a2
        :pswitch_2a1
        :pswitch_2a0
        :pswitch_29f
        :pswitch_29e
        :pswitch_29b
        :pswitch_29a
        :pswitch_299
        :pswitch_296
        :pswitch_293
        :pswitch_292
        :pswitch_28f
        :pswitch_28e
        :pswitch_28d
        :pswitch_28a
        :pswitch_287
        :pswitch_286
        :pswitch_283
        :pswitch_280
        :pswitch_27f
        :pswitch_27c
        :pswitch_279
        :pswitch_278
        :pswitch_275
        :pswitch_272
        :pswitch_271
        :pswitch_270
        :pswitch_26d
        :pswitch_26c
        :pswitch_26b
        :pswitch_268
        :pswitch_265
        :pswitch_264
        :pswitch_263
        :pswitch_260
    .end packed-switch
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "CallStats {\n  packageName=%s,\n  database=%s,\n  statusCode=%d,\n  totalLatencyMillis=%d,\n  callType=%d,\n  estimatedBinderLatencyMillis=%d,\n  numOperationsSucceeded=%d,\n  numOperationsFailed=%d,\n  callReceivedTimestampMillis=%d,\n  lastCallTypeHoldExecutor=%d,\n  executorAcquisitionLatencyMillis=%d,\n  onExecutorLatencyMillis=%d,\n  getUserInstanceLatencyMillis=%d,\n  pvmBinderLatencyMillis=%d,\n  requestPayloadSize=%d,\n  responsePayloadSize=%d,\n"

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-super {v0}, Landroid/app/appsearch/stats/BaseStats;->toString()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v2, "}"

    .line 18
    .line 19
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    iget-object v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mPackageName:Ljava/lang/String;

    .line 27
    .line 28
    iget-object v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mDatabase:Ljava/lang/String;

    .line 29
    .line 30
    iget v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mStatusCode:I

    .line 31
    .line 32
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    iget v5, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mTotalLatencyMillis:I

    .line 37
    .line 38
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    iget v6, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallType:I

    .line 43
    .line 44
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v6

    .line 48
    iget v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mEstimatedBinderLatencyMillis:I

    .line 49
    .line 50
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    iget v8, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mNumOperationsSucceeded:I

    .line 55
    .line 56
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v8

    .line 60
    iget v9, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mNumOperationsFailed:I

    .line 61
    .line 62
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v9

    .line 66
    iget-wide v10, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallReceivedTimestampMillis:J

    .line 67
    .line 68
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 69
    .line 70
    .line 71
    move-result-object v10

    .line 72
    const/4 v11, 0x0

    .line 73
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object v11

    .line 77
    iget v12, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mExecutorAcquisitionLatencyMillis:I

    .line 78
    .line 79
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 80
    .line 81
    .line 82
    move-result-object v12

    .line 83
    iget v0, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mOnExecutorLatencyMillis:I

    .line 84
    .line 85
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 86
    .line 87
    .line 88
    move-result-object v13

    .line 89
    const-wide/16 v14, 0x0

    .line 90
    .line 91
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 92
    .line 93
    .line 94
    move-result-object v16

    .line 95
    move-object v14, v11

    .line 96
    move-object v15, v11

    .line 97
    move-object/from16 v17, v16

    .line 98
    .line 99
    filled-new-array/range {v2 .. v17}, [Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    return-object v0
.end method
