.class public final Lcom/android/server/appsearch/util/ApiCallRecord;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mCallType:I

.field public final mDatabaseName:Ljava/lang/String;

.field public final mEnabledFeatures:J

.field public final mOnExecutorLatencyMillis:I

.field public final mPackageName:Ljava/lang/String;

.field public final mStatusCode:I

.field public final mTimeMillis:J

.field public final mTotalLatencyMillis:I


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallReceivedTimestampMillis:J

    .line 5
    .line 6
    iput-wide v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mTimeMillis:J

    .line 7
    .line 8
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mCallType:I

    .line 9
    .line 10
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mCallType:I

    .line 11
    .line 12
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mPackageName:Ljava/lang/String;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mPackageName:Ljava/lang/String;

    .line 15
    .line 16
    iget-object v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mDatabase:Ljava/lang/String;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mDatabaseName:Ljava/lang/String;

    .line 19
    .line 20
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mStatusCode:I

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mStatusCode:I

    .line 23
    .line 24
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mTotalLatencyMillis:I

    .line 25
    .line 26
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mTotalLatencyMillis:I

    .line 27
    .line 28
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;->mOnExecutorLatencyMillis:I

    .line 29
    .line 30
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mOnExecutorLatencyMillis:I

    .line 31
    .line 32
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 33
    .line 34
    .line 35
    move-result-wide v0

    .line 36
    iput-wide v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mEnabledFeatures:J

    .line 37
    .line 38
    return-void
.end method

.method public constructor <init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V
    .registers 4

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iget-wide v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mCallReceivedTimestampMillis:J

    .line 41
    iput-wide v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mTimeMillis:J

    const/16 v0, 0xa

    .line 42
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mCallType:I

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mPackageName:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mDatabaseName:Ljava/lang/String;

    .line 45
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mStatusCode:I

    .line 46
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mStatusCode:I

    .line 47
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mTotalLatencyMillis:I

    .line 48
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mTotalLatencyMillis:I

    .line 49
    iget v0, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mOnExecutorLatencyMillis:I

    .line 50
    iput v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mOnExecutorLatencyMillis:I

    .line 51
    invoke-virtual {p1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mEnabledFeatures:J

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Time: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-wide v1, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mTimeMillis:J

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", CallType: "

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget v1, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mCallType:I

    .line 19
    .line 20
    packed-switch v1, :pswitch_data_84

    .line 21
    .line 22
    .line 23
    const-string v2, "unknown_type_"

    .line 24
    .line 25
    invoke-static {v2, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    goto :goto_4c

    .line 30
    :pswitch_1d
    const-string v1, "schema_migration"

    .line 31
    .line 32
    goto :goto_4c

    .line 33
    :pswitch_20
    const-string v1, "global_get_document_by_id"

    .line 34
    .line 35
    goto :goto_4c

    .line 36
    :pswitch_23
    const-string v1, "remove_document_by_search"

    .line 37
    .line 38
    goto :goto_4c

    .line 39
    :pswitch_26
    const-string v1, "remove_documents_by_search"

    .line 40
    .line 41
    goto :goto_4c

    .line 42
    :pswitch_29
    const-string v1, "global_search"

    .line 43
    .line 44
    goto :goto_4c

    .line 45
    :pswitch_2c
    const-string v1, "flush"

    .line 46
    .line 47
    goto :goto_4c

    .line 48
    :pswitch_2f
    const-string v1, "optimize"

    .line 49
    .line 50
    goto :goto_4c

    .line 51
    :pswitch_32
    const-string v1, "search"

    .line 52
    .line 53
    goto :goto_4c

    .line 54
    :pswitch_35
    const-string v1, "remove_document_by_id"

    .line 55
    .line 56
    goto :goto_4c

    .line 57
    :pswitch_38
    const-string v1, "get_document"

    .line 58
    .line 59
    goto :goto_4c

    .line 60
    :pswitch_3b
    const-string v1, "put_document"

    .line 61
    .line 62
    goto :goto_4c

    .line 63
    :pswitch_3e
    const-string v1, "remove_documents_by_id"

    .line 64
    .line 65
    goto :goto_4c

    .line 66
    :pswitch_41
    const-string v1, "get_documents"

    .line 67
    .line 68
    goto :goto_4c

    .line 69
    :pswitch_44
    const-string v1, "put_documents"

    .line 70
    .line 71
    goto :goto_4c

    .line 72
    :pswitch_47
    const-string v1, "set_schema"

    .line 73
    .line 74
    goto :goto_4c

    .line 75
    :pswitch_4a
    const-string v1, "initialize"

    .line 76
    .line 77
    :goto_4c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    iget-object v1, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mPackageName:Ljava/lang/String;

    .line 81
    .line 82
    if-eqz v1, :cond_5b

    .line 83
    .line 84
    const-string v2, ", PackageName: "

    .line 85
    .line 86
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    :cond_5b
    iget-object v1, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mDatabaseName:Ljava/lang/String;

    .line 93
    .line 94
    if-eqz v1, :cond_6b

    .line 95
    .line 96
    const-string v2, ", DatabaseName: "

    .line 97
    .line 98
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-static {v1}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    :cond_6b
    const-string v1, ", StatusCode: "

    .line 109
    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    .line 112
    .line 113
    iget v1, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mStatusCode:I

    .line 114
    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    const-string v1, ", TotalLatencyMillis: "

    .line 119
    .line 120
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    iget p0, p0, Lcom/android/server/appsearch/util/ApiCallRecord;->mTotalLatencyMillis:I

    .line 124
    .line 125
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    return-object p0

    .line 133
    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
    .end packed-switch
.end method
