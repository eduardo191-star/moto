.class public final Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;
.super Landroid/app/appsearch/stats/BaseStats;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mCallReceivedTimestampMillis:J

.field public final mExecutorAcquisitionLatencyMillis:I

.field public final mIndexRestorationMode:I

.field public final mNativeDeletedDocumentCount:I

.field public final mNativeDocumentStoreOptimizeLatencyMillis:I

.field public final mNativeExpiredDocumentCount:I

.field public final mNativeIndexRestorationLatencyMillis:I

.field public final mNativeLatencyMillis:I

.field public final mNativeOriginalDocumentCount:I

.field public final mNativeStorageSizeAfterBytes:J

.field public final mNativeStorageSizeBeforeBytes:J

.field public final mNativeTimeSinceLastOptimizeMillis:J

.field public final mNumDeletedNamespaces:I

.field public final mNumOriginalNamespaces:I

.field public final mOnExecutorLatencyMillis:I

.field public final mStatusCode:I

.field public final mTotalLatencyMillis:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Landroid/app/appsearch/stats/BaseStats;-><init>(Landroid/app/appsearch/stats/BaseStats$Builder;)V

    .line 2
    .line 3
    .line 4
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mStatusCode:I

    .line 5
    .line 6
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mStatusCode:I

    .line 7
    .line 8
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mTotalLatencyMillis:I

    .line 9
    .line 10
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mTotalLatencyMillis:I

    .line 11
    .line 12
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeLatencyMillis:I

    .line 13
    .line 14
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeLatencyMillis:I

    .line 15
    .line 16
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeDocumentStoreOptimizeLatencyMillis:I

    .line 17
    .line 18
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDocumentStoreOptimizeLatencyMillis:I

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeIndexRestorationLatencyMillis:I

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeIndexRestorationLatencyMillis:I

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeOriginalDocumentCount:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeDeletedDocumentCount:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 31
    .line 32
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeExpiredDocumentCount:I

    .line 33
    .line 34
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 35
    .line 36
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeStorageSizeBeforeBytes:J

    .line 37
    .line 38
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeStorageSizeBeforeBytes:J

    .line 39
    .line 40
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeStorageSizeAfterBytes:J

    .line 41
    .line 42
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeStorageSizeAfterBytes:J

    .line 43
    .line 44
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNativeTimeSinceLastOptimizeMillis:J

    .line 45
    .line 46
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeTimeSinceLastOptimizeMillis:J

    .line 47
    .line 48
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mIndexRestorationMode:I

    .line 49
    .line 50
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mIndexRestorationMode:I

    .line 51
    .line 52
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNumOriginalNamespaces:I

    .line 53
    .line 54
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNumOriginalNamespaces:I

    .line 55
    .line 56
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mNumDeletedNamespaces:I

    .line 57
    .line 58
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNumDeletedNamespaces:I

    .line 59
    .line 60
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mCallReceivedTimestampMillis:J

    .line 61
    .line 62
    iput-wide v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mCallReceivedTimestampMillis:J

    .line 63
    .line 64
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 65
    .line 66
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mExecutorAcquisitionLatencyMillis:I

    .line 67
    .line 68
    iget p1, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mOnExecutorLatencyMillis:I

    .line 69
    .line 70
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mOnExecutorLatencyMillis:I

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
    const-string v2, "OptimizeStats {\n  statusCode=%d,\n  totalLatencyMillis=%d,\n  nativeLatencyMillis=%d,\n  nativeDocumentStoreOptimizeLatencyMillis=%d,\n  nativeIndexRestorationLatencyMillis=%d,\n  nativeOriginalDocumentCount=%d,\n  nativeDeletedDocumentCount=%d,\n  nativeExpiredDocumentCount=%d,\n  nativeStorageSizeBeforeBytes=%d,\n  nativeStorageSizeAfterBytes=%d,\n  nativeTimeSinceLastOptimizeMillis=%d,\n  indexRestorationMode=%d,\n  numOriginalNamespaces=%d,\n  numDeletedNamespaces=%d,\n  callReceivedTimestampMillis=%d,\n  executorAcquisitionLatencyMillis=%d,\n  onExecutorLatencyMillis=%d,\n"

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
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mStatusCode:I

    .line 27
    .line 28
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mTotalLatencyMillis:I

    .line 33
    .line 34
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeLatencyMillis:I

    .line 39
    .line 40
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDocumentStoreOptimizeLatencyMillis:I

    .line 45
    .line 46
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeIndexRestorationLatencyMillis:I

    .line 51
    .line 52
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object v7

    .line 56
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 57
    .line 58
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v8

    .line 62
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 63
    .line 64
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object v9

    .line 68
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 69
    .line 70
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    .line 72
    .line 73
    move-result-object v10

    .line 74
    iget-wide v11, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeStorageSizeBeforeBytes:J

    .line 75
    .line 76
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 77
    .line 78
    .line 79
    move-result-object v11

    .line 80
    iget-wide v12, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeStorageSizeAfterBytes:J

    .line 81
    .line 82
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 83
    .line 84
    .line 85
    move-result-object v12

    .line 86
    iget-wide v13, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeTimeSinceLastOptimizeMillis:J

    .line 87
    .line 88
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 89
    .line 90
    .line 91
    move-result-object v13

    .line 92
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mIndexRestorationMode:I

    .line 93
    .line 94
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 95
    .line 96
    .line 97
    move-result-object v14

    .line 98
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNumOriginalNamespaces:I

    .line 99
    .line 100
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 101
    .line 102
    .line 103
    move-result-object v15

    .line 104
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNumDeletedNamespaces:I

    .line 105
    .line 106
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v16

    .line 110
    move-object/from16 v17, v3

    .line 111
    .line 112
    iget-wide v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mCallReceivedTimestampMillis:J

    .line 113
    .line 114
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    iget v3, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mExecutorAcquisitionLatencyMillis:I

    .line 119
    .line 120
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 121
    .line 122
    .line 123
    move-result-object v18

    .line 124
    iget v0, v0, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mOnExecutorLatencyMillis:I

    .line 125
    .line 126
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 127
    .line 128
    .line 129
    move-result-object v19

    .line 130
    move-object/from16 v3, v17

    .line 131
    .line 132
    move-object/from16 v17, v2

    .line 133
    .line 134
    filled-new-array/range {v3 .. v19}, [Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    return-object v0
.end method
