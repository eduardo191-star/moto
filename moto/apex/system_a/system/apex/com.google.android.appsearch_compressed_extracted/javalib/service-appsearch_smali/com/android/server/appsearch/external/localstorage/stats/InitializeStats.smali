.class public final Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mHasReset:Z

.field public final mNativeDocumentStoreDataStatus:I

.field public final mNativeDocumentStoreRecoveryCause:I

.field public final mNativeDocumentStoreRecoveryLatencyMillis:I

.field public final mNativeEmbeddingIndexRestorationCause:I

.field public final mNativeIndexRestorationCause:I

.field public final mNativeIndexRestorationLatencyMillis:I

.field public final mNativeInitializeIcuDataStatusCode:I

.field public final mNativeIntegerIndexRestorationCause:I

.field public final mNativeLatencyMillis:I

.field public final mNativeNumDocuments:I

.field public final mNativeNumFailedReindexedDocuments:I

.field public final mNativeNumPreviousInitFailures:I

.field public final mNativeNumSchemaTypes:I

.field public final mNativeQualifiedIdJoinIndexRestorationCause:I

.field public final mNativeSchemaStoreRecoveryCause:I

.field public final mNativeSchemaStoreRecoveryLatencyMillis:I

.field public final mPrepareSchemaAndNamespacesLatencyMillis:I

.field public final mPrepareVisibilityStoreLatencyMillis:I

.field public final mResetStatusCode:I

.field public final mStatusCode:I

.field public final mTotalLatencyMillis:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mStatusCode:I

    .line 5
    .line 6
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mStatusCode:I

    .line 7
    .line 8
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mTotalLatencyMillis:I

    .line 9
    .line 10
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mTotalLatencyMillis:I

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mPrepareSchemaAndNamespacesLatencyMillis:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mPrepareSchemaAndNamespacesLatencyMillis:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mPrepareVisibilityStoreLatencyMillis:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mPrepareVisibilityStoreLatencyMillis:I

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeLatencyMillis:I

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeLatencyMillis:I

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeDocumentStoreRecoveryCause:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreRecoveryCause:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeIndexRestorationCause:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIndexRestorationCause:I

    .line 31
    .line 32
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeSchemaStoreRecoveryCause:I

    .line 33
    .line 34
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeSchemaStoreRecoveryCause:I

    .line 35
    .line 36
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeDocumentStoreRecoveryLatencyMillis:I

    .line 37
    .line 38
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreRecoveryLatencyMillis:I

    .line 39
    .line 40
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeIndexRestorationLatencyMillis:I

    .line 41
    .line 42
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIndexRestorationLatencyMillis:I

    .line 43
    .line 44
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeSchemaStoreRecoveryLatencyMillis:I

    .line 45
    .line 46
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeSchemaStoreRecoveryLatencyMillis:I

    .line 47
    .line 48
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeDocumentStoreDataStatus:I

    .line 49
    .line 50
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreDataStatus:I

    .line 51
    .line 52
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumDocuments:I

    .line 53
    .line 54
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumDocuments:I

    .line 55
    .line 56
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumSchemaTypes:I

    .line 57
    .line 58
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumSchemaTypes:I

    .line 59
    .line 60
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumPreviousInitFailures:I

    .line 61
    .line 62
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumPreviousInitFailures:I

    .line 63
    .line 64
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeIntegerIndexRestorationCause:I

    .line 65
    .line 66
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIntegerIndexRestorationCause:I

    .line 67
    .line 68
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeQualifiedIdJoinIndexRestorationCause:I

    .line 69
    .line 70
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeQualifiedIdJoinIndexRestorationCause:I

    .line 71
    .line 72
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeEmbeddingIndexRestorationCause:I

    .line 73
    .line 74
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeEmbeddingIndexRestorationCause:I

    .line 75
    .line 76
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeInitializeIcuDataStatusCode:I

    .line 77
    .line 78
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeInitializeIcuDataStatusCode:I

    .line 79
    .line 80
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeNumFailedReindexedDocuments:I

    .line 81
    .line 82
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumFailedReindexedDocuments:I

    .line 83
    .line 84
    iget-boolean v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mHasReset:Z

    .line 85
    .line 86
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mHasReset:Z

    .line 87
    .line 88
    iget p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mResetStatusCode:I

    .line 89
    .line 90
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mResetStatusCode:I

    .line 91
    .line 92
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "InitializeStats {\n  statusCode=%d,\n  totalLatencyMillis=%d,\n  hasDeSync=%b,\n  prepareSchemaAndNamespacesLatencyMillis=%d,\n  prepareVisibilityStoreLatencyMillis=%d,\n  nativeLatencyMillis=%d,\n  nativeDocumentStoreRecoveryCause=%d,\n  nativeIndexRestorationCause=%d,\n  nativeSchemaStoreRecoveryCause=%d,\n  nativeDocumentStoreRecoveryLatencyMillis=%d,\n  nativeIndexRestorationLatencyMillis=%d,\n  nativeSchemaStoreRecoveryLatencyMillis=%d,\n  nativeDocumentStoreDataStatus=%d,\n  nativeNumDocuments=%d,\n  nativeNumSchemaTypes=%d,\n  nativeNumPreviousInitFailures=%d,\n  nativeIntegerIndexRestorationCause=%d,\n  nativeQualifiedIdJoinIndexRestorationCause=%d,\n  nativeEmbeddingIndexRestorationCause=%d,\n  nativeInitializeIcuDataStatusCode=%d,\n  nativeNumFailedReindexedDocuments=%d,\n  hasReset=%b,\n  resetStatusCode=%d,\n"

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
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mStatusCode:I

    .line 27
    .line 28
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mTotalLatencyMillis:I

    .line 33
    .line 34
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 39
    .line 40
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mPrepareSchemaAndNamespacesLatencyMillis:I

    .line 41
    .line 42
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v6

    .line 46
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mPrepareVisibilityStoreLatencyMillis:I

    .line 47
    .line 48
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object v7

    .line 52
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeLatencyMillis:I

    .line 53
    .line 54
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object v8

    .line 58
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreRecoveryCause:I

    .line 59
    .line 60
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v9

    .line 64
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIndexRestorationCause:I

    .line 65
    .line 66
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object v10

    .line 70
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeSchemaStoreRecoveryCause:I

    .line 71
    .line 72
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 73
    .line 74
    .line 75
    move-result-object v11

    .line 76
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreRecoveryLatencyMillis:I

    .line 77
    .line 78
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v12

    .line 82
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIndexRestorationLatencyMillis:I

    .line 83
    .line 84
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v13

    .line 88
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeSchemaStoreRecoveryLatencyMillis:I

    .line 89
    .line 90
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v14

    .line 94
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeDocumentStoreDataStatus:I

    .line 95
    .line 96
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v15

    .line 100
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumDocuments:I

    .line 101
    .line 102
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object v16

    .line 106
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumSchemaTypes:I

    .line 107
    .line 108
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v17

    .line 112
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumPreviousInitFailures:I

    .line 113
    .line 114
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v18

    .line 118
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeIntegerIndexRestorationCause:I

    .line 119
    .line 120
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 121
    .line 122
    .line 123
    move-result-object v19

    .line 124
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeQualifiedIdJoinIndexRestorationCause:I

    .line 125
    .line 126
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 127
    .line 128
    .line 129
    move-result-object v20

    .line 130
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeEmbeddingIndexRestorationCause:I

    .line 131
    .line 132
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 133
    .line 134
    .line 135
    move-result-object v21

    .line 136
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeInitializeIcuDataStatusCode:I

    .line 137
    .line 138
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 139
    .line 140
    .line 141
    move-result-object v22

    .line 142
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mNativeNumFailedReindexedDocuments:I

    .line 143
    .line 144
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 145
    .line 146
    .line 147
    move-result-object v23

    .line 148
    iget-boolean v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mHasReset:Z

    .line 149
    .line 150
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 151
    .line 152
    .line 153
    move-result-object v24

    .line 154
    iget v0, v0, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats;->mResetStatusCode:I

    .line 155
    .line 156
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v25

    .line 160
    filled-new-array/range {v3 .. v25}, [Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    return-object v0
.end method
