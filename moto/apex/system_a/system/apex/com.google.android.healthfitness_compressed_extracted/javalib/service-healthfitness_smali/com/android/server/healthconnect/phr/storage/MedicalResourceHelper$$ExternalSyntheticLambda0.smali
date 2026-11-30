.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public synthetic f$1:Landroid/util/Pair;

.field public synthetic f$2:Z

.field public synthetic f$3:Ljava/util/Set;

.field public synthetic f$4:Ljava/lang/String;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$1:Landroid/util/Pair;

    .line 4
    .line 5
    iget-boolean v2, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$2:Z

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$3:Ljava/util/Set;

    .line 8
    .line 9
    iget-object v6, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    .line 10
    .line 11
    iget-object p0, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Ljava/lang/String;

    .line 14
    .line 15
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v1, [Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {p1, p0, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    :try_start_16
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResources(Landroid/database/Cursor;)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v1
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_5b

    .line 27
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 28
    .line 29
    .line 30
    if-nez v2, :cond_5a

    .line 31
    .line 32
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-nez p0, :cond_5a

    .line 37
    .line 38
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    if-nez p0, :cond_5a

    .line 43
    .line 44
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 49
    .line 50
    const/16 v4, 0xa

    .line 51
    .line 52
    invoke-direct {v2, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 53
    .line 54
    .line 55
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    check-cast p0, Ljava/util/Set;

    .line 68
    .line 69
    new-instance v7, Ljava/util/HashSet;

    .line 70
    .line 71
    invoke-direct {v7, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 72
    .line 73
    .line 74
    invoke-interface {v7, v3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 75
    .line 76
    .line 77
    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    .line 78
    .line 79
    .line 80
    move-result p0

    .line 81
    if-nez p0, :cond_5a

    .line 82
    .line 83
    iget-object v4, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 84
    .line 85
    const/4 v8, 0x2

    .line 86
    const/4 v9, 0x0

    .line 87
    move-object v5, p1

    .line 88
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 89
    .line 90
    .line 91
    :cond_5a
    return-object v1

    .line 92
    :catchall_5b
    move-exception v0

    .line 93
    move-object p1, v0

    .line 94
    if-eqz p0, :cond_68

    .line 95
    .line 96
    :try_start_5f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    .line 97
    .line 98
    .line 99
    goto :goto_68

    .line 100
    :catchall_63
    move-exception v0

    .line 101
    move-object p0, v0

    .line 102
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 103
    .line 104
    .line 105
    :cond_68
    :goto_68
    throw p1
.end method
