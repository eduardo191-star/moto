.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$2:Ljava/util/List;


# virtual methods
.method public final run()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;->f$2:Ljava/util/List;

    .line 6
    .line 7
    iget-object v2, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 8
    .line 9
    new-instance v3, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v4, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda4;

    .line 15
    .line 16
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v3, v4, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    .line 20
    .line 21
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 22
    .line 23
    .line 24
    invoke-interface {p0, v4}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 25
    .line 26
    .line 27
    iget-object v2, v2, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 28
    .line 29
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 34
    .line 35
    .line 36
    :try_start_23
    new-instance v5, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;

    .line 37
    .line 38
    const/4 v6, 0x2

    .line 39
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 40
    .line 41
    .line 42
    iput-object v2, v5, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 43
    .line 44
    iput-object v4, v5, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 45
    .line 46
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_36
    .catchall {:try_start_23 .. :try_end_36} :catchall_58

    .line 53
    .line 54
    .line 55
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 56
    .line 57
    .line 58
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 63
    .line 64
    const/16 v3, 0xb

    .line 65
    .line 66
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 67
    .line 68
    .line 69
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-interface {p0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    check-cast p0, Ljava/util/Set;

    .line 82
    .line 83
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 84
    .line 85
    invoke-virtual {v0, p0, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->updateAppInfoRecordTypesUsedOnInsert(Ljava/util/Set;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :catchall_58
    move-exception p0

    .line 90
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 91
    .line 92
    .line 93
    throw p0
.end method
