.class public final Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public delete(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;ZZ)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;ZZ)I"
        }
    .end annotation

    .line 1
    if-eqz p4, :cond_5

    .line 2
    .line 3
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    :cond_5
    if-nez p4, :cond_9

    .line 7
    .line 8
    if-eqz p5, :cond_c

    .line 9
    .line 10
    :cond_9
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    :cond_c
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    new-instance v1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    invoke-direct {v1, v2, v0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;-><init>(ILjava/time/Instant;)V

    .line 21
    .line 22
    .line 23
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    invoke-direct {v2, v3, v0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;-><init>(ILjava/time/Instant;)V

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 30
    .line 31
    new-instance v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;

    .line 32
    .line 33
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object p0, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 37
    .line 38
    iput-object p2, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 39
    .line 40
    iput-boolean p5, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$2:Z

    .line 41
    .line 42
    iput-object p1, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    .line 43
    .line 44
    iput-object v1, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 45
    .line 46
    iput-object v2, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$5:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 47
    .line 48
    iput-boolean p4, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$6:Z

    .line 49
    .line 50
    iput-object p3, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$7:Ljava/util/Set;

    .line 51
    .line 52
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    check-cast p0, Ljava/lang/Integer;

    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 62
    .line 63
    .line 64
    move-result p0

    .line 65
    return p0
.end method

.method public deleteByNonIdFilter(Ljava/lang/String;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Ljava/util/Set;ZJ)I
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;ZJ)I"
        }
    .end annotation

    .line 1
    move-object v0, p2

    .line 2
    new-instance p2, Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-virtual {v0}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 13
    .line 14
    .line 15
    move-object v1, p3

    .line 16
    new-instance p3, Ljava/util/HashSet;

    .line 17
    .line 18
    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    if-eqz v2, :cond_20

    .line 26
    .line 27
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-eqz v3, :cond_31

    .line 32
    .line 33
    :cond_20
    new-instance v2, Ljava/util/ArrayList;

    .line 34
    .line 35
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 48
    .line 49
    .line 50
    :cond_31
    new-instance v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;

    .line 51
    .line 52
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 53
    .line 54
    .line 55
    iput-object p0, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 56
    .line 57
    iput-object p2, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 58
    .line 59
    iput-object v0, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$2:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 60
    .line 61
    iput-wide p5, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$3:J

    .line 62
    .line 63
    iput-object v1, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$4:Ljava/util/Set;

    .line 64
    .line 65
    iput-object p3, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda0;->f$5:Ljava/util/Set;

    .line 66
    .line 67
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 68
    .line 69
    .line 70
    invoke-interface {v2, v3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 71
    .line 72
    .line 73
    const/4 p5, 0x0

    .line 74
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->delete(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;ZZ)I

    .line 75
    .line 76
    .line 77
    move-result p0

    .line 78
    return p0
.end method

.method public final postDeleteTasks(Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_29

    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->syncAppInfoRecordTypesUsed()V

    .line 16
    .line 17
    .line 18
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->reSyncByRecordTypeIds(Ljava/util/List;)V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_29
    invoke-virtual {p1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    new-instance v1, Ljava/util/HashSet;

    .line 47
    .line 48
    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->syncAppInfoRecordTypesUsed(Ljava/util/Set;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->reSyncByRecordTypeIds(Ljava/util/List;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method
