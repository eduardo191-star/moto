.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$2:Ljava/util/List;

.field public synthetic f$3:Ljava/lang/Long;

.field public synthetic f$4:Ljava/lang/String;

.field public synthetic f$5:[Ljava/lang/String;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 2
    .line 3
    iget-object v3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v7, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$2:Ljava/util/List;

    .line 6
    .line 7
    iget-object v8, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Long;

    .line 8
    .line 9
    iget-object v9, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$5:[Ljava/lang/String;

    .line 12
    .line 13
    if-eqz v3, :cond_6d

    .line 14
    .line 15
    invoke-static {v7, v8}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->makeParametersAndArgs(Ljava/util/List;Ljava/lang/Long;)Landroid/util/Pair;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    new-instance v2, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v4, "SELECT DISTINCT medical_resource_type FROM "

    .line 22
    .line 23
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    sget-object v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->RESOURCES_JOIN_DATA_SOURCES_JOIN_INDICES:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    const-string v4, " WHERE "

    .line 32
    .line 33
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    sget-object v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->SELECT_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

    .line 37
    .line 38
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    iget-object v4, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v4, Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    new-instance v4, Ljava/util/HashSet;

    .line 53
    .line 54
    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 55
    .line 56
    .line 57
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v1, [Ljava/lang/String;

    .line 60
    .line 61
    invoke-virtual {p1, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    :goto_40
    :try_start_40
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    if-eqz v2, :cond_5b

    .line 70
    .line 71
    const-string v2, "medical_resource_type"

    .line 72
    .line 73
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    move-result v2

    .line 77
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_57
    .catchall {:try_start_40 .. :try_end_57} :catchall_58

    .line 86
    .line 87
    .line 88
    goto :goto_40

    .line 89
    :catchall_58
    move-exception v0

    .line 90
    move-object p0, v0

    .line 91
    goto :goto_6f

    .line 92
    :cond_5b
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 93
    .line 94
    .line 95
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    .line 96
    .line 97
    .line 98
    move-result v1

    .line 99
    if-nez v1, :cond_6d

    .line 100
    .line 101
    iget-object v1, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 102
    .line 103
    const/4 v5, 0x1

    .line 104
    const/4 v6, 0x0

    .line 105
    move-object v2, p1

    .line 106
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 107
    .line 108
    .line 109
    goto :goto_7b

    .line 110
    :cond_6d
    move-object v2, p1

    .line 111
    goto :goto_7b

    .line 112
    :goto_6f
    if-eqz v1, :cond_7a

    .line 113
    .line 114
    :try_start_71
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_75

    .line 115
    .line 116
    .line 117
    goto :goto_7a

    .line 118
    :catchall_75
    move-exception v0

    .line 119
    move-object p1, v0

    .line 120
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 121
    .line 122
    .line 123
    :cond_7a
    :goto_7a
    throw p0

    .line 124
    :goto_7b
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 125
    .line 126
    .line 127
    move-result p1

    .line 128
    if-eqz p1, :cond_8a

    .line 129
    .line 130
    iget-object p1, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mMedicalChangeLogsHelper:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 131
    .line 132
    invoke-virtual {v0, v7, v8}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readMedicalResourcesByIds(Ljava/util/List;Ljava/lang/Long;)Ljava/util/List;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    invoke-virtual {p1, v2, v0, v8}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->generateDeletionChangeLogsForMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;Ljava/lang/Long;)V

    .line 137
    .line 138
    .line 139
    :cond_8a
    const-string p1, "medical_resource_table"

    .line 140
    .line 141
    invoke-virtual {v2, p1, v9, p0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    return-void
.end method
