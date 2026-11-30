.class public final Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mBlobStorePersistLatencyMillis:I

.field public final mDocumentLogChecksumUpdateLatencyMillis:I

.field public final mDocumentLogDataSyncLatencyMillis:I

.field public final mDocumentStoreChecksumUpdateLatencyMillis:I

.field public final mDocumentStoreComponentsPersistLatencyMillis:I

.field public final mDocumentStoreTotalPersistLatencyMillis:I

.field public final mEmbeddingIndexPersistLatencyMillis:I

.field public final mIndexPersistLatencyMillis:I

.field public final mIntegerIndexPersistLatencyMillis:I

.field public final mNativeLatencyMillis:I

.field public final mPackageName:Ljava/lang/String;

.field public final mPersistType:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

.field public final mQualifiedIdJoinIndexPersistLatencyMillis:I

.field public final mSchemaStorePersistLatencyMillis:I

.field public final mStatusCode:I

.field public final mTotalLatencyMillis:I

.field public final mTriggerCallType:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mPackageName:Ljava/lang/String;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mPackageName:Ljava/lang/String;

    .line 7
    .line 8
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mTriggerCallType:I

    .line 9
    .line 10
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mTriggerCallType:I

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mStatusCode:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mStatusCode:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mTotalLatencyMillis:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mTotalLatencyMillis:I

    .line 19
    .line 20
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mPersistType:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 21
    .line 22
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mPersistType:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mNativeLatencyMillis:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mNativeLatencyMillis:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mBlobStorePersistLatencyMillis:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mBlobStorePersistLatencyMillis:I

    .line 31
    .line 32
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentStoreTotalPersistLatencyMillis:I

    .line 33
    .line 34
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreTotalPersistLatencyMillis:I

    .line 35
    .line 36
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentStoreComponentsPersistLatencyMillis:I

    .line 37
    .line 38
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreComponentsPersistLatencyMillis:I

    .line 39
    .line 40
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentStoreChecksumUpdateLatencyMillis:I

    .line 41
    .line 42
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreChecksumUpdateLatencyMillis:I

    .line 43
    .line 44
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentLogChecksumUpdateLatencyMillis:I

    .line 45
    .line 46
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentLogChecksumUpdateLatencyMillis:I

    .line 47
    .line 48
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mDocumentLogDataSyncLatencyMillis:I

    .line 49
    .line 50
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentLogDataSyncLatencyMillis:I

    .line 51
    .line 52
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mSchemaStorePersistLatencyMillis:I

    .line 53
    .line 54
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mSchemaStorePersistLatencyMillis:I

    .line 55
    .line 56
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mIndexPersistLatencyMillis:I

    .line 57
    .line 58
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mIndexPersistLatencyMillis:I

    .line 59
    .line 60
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mIntegerIndexPersistLatencyMillis:I

    .line 61
    .line 62
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mIntegerIndexPersistLatencyMillis:I

    .line 63
    .line 64
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mQualifiedIdJoinIndexPersistLatencyMillis:I

    .line 65
    .line 66
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mQualifiedIdJoinIndexPersistLatencyMillis:I

    .line 67
    .line 68
    iget p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mEmbeddingIndexPersistLatencyMillis:I

    .line 69
    .line 70
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mEmbeddingIndexPersistLatencyMillis:I

    .line 71
    .line 72
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "PersistToDiskStats {\n  packageName=%s,\n  triggerCallType=%d,\n  statusCode=%d,\n  totalLatencyMillis=%d,\n  persistType=%s,\n  nativeLatencyMillis=%d,\n  blobStorePersistLatencyMillis=%d,\n  documentStoreTotalPersistLatencyMillis=%d,\n  documentStoreComponentsPersistLatencyMillis=%d,\n  documentStoreChecksumUpdateLatencyMillis=%d,\n  documentLogChecksumUpdateLatencyMillis=%d,\n  documentLogDataSyncLatencyMillis=%d,\n  schemaStorePersistLatencyMillis=%d,\n  indexPersistLatencyMillis=%d,\n  integerIndexPersistLatencyMillis=%d,\n  qualifiedIdJoinIndexPersistLatencyMillis=%d,\n  embeddingIndexPersistLatencyMillis=%d,\n"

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
    iget-object v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mPackageName:Ljava/lang/String;

    .line 27
    .line 28
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mTriggerCallType:I

    .line 29
    .line 30
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    iget v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mStatusCode:I

    .line 35
    .line 36
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    iget v5, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mTotalLatencyMillis:I

    .line 41
    .line 42
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    iget-object v6, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mPersistType:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 47
    .line 48
    invoke-virtual {v6}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    iget v7, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mNativeLatencyMillis:I

    .line 53
    .line 54
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object v7

    .line 58
    iget v8, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mBlobStorePersistLatencyMillis:I

    .line 59
    .line 60
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v8

    .line 64
    iget v9, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreTotalPersistLatencyMillis:I

    .line 65
    .line 66
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object v9

    .line 70
    iget v10, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreComponentsPersistLatencyMillis:I

    .line 71
    .line 72
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 73
    .line 74
    .line 75
    move-result-object v10

    .line 76
    iget v11, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentStoreChecksumUpdateLatencyMillis:I

    .line 77
    .line 78
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v11

    .line 82
    iget v12, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentLogChecksumUpdateLatencyMillis:I

    .line 83
    .line 84
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v12

    .line 88
    iget v13, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mDocumentLogDataSyncLatencyMillis:I

    .line 89
    .line 90
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v13

    .line 94
    iget v14, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mSchemaStorePersistLatencyMillis:I

    .line 95
    .line 96
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v14

    .line 100
    iget v15, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mIndexPersistLatencyMillis:I

    .line 101
    .line 102
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object v15

    .line 106
    move-object/from16 v16, v2

    .line 107
    .line 108
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mIntegerIndexPersistLatencyMillis:I

    .line 109
    .line 110
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 111
    .line 112
    .line 113
    move-result-object v2

    .line 114
    move-object/from16 v17, v2

    .line 115
    .line 116
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mQualifiedIdJoinIndexPersistLatencyMillis:I

    .line 117
    .line 118
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    iget v0, v0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;->mEmbeddingIndexPersistLatencyMillis:I

    .line 123
    .line 124
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object v18

    .line 128
    move-object/from16 v19, v17

    .line 129
    .line 130
    move-object/from16 v17, v2

    .line 131
    .line 132
    move-object/from16 v2, v16

    .line 133
    .line 134
    move-object/from16 v16, v19

    .line 135
    .line 136
    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v0

    .line 140
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    return-object v0
.end method
