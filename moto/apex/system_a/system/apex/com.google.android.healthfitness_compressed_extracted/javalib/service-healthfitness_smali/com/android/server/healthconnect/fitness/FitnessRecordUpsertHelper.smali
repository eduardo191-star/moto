.class public final Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final enforcePreUpsertChecks(Ljava/util/Map;)V
    .registers 5

    .line 1
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isSymptomsEnabled()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    goto :goto_3b

    .line 8
    :cond_7
    check-cast p1, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_3b

    .line 23
    .line 24
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    check-cast v0, Ljava/util/Map$Entry;

    .line 29
    .line 30
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 31
    .line 32
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    check-cast v2, Ljava/lang/Integer;

    .line 37
    .line 38
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 47
    .line 48
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    check-cast v0, Ljava/util/List;

    .line 53
    .line 54
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 55
    .line 56
    invoke-virtual {v1, v0, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->enforcePreUpsertChecks(Ljava/util/List;Lcom/android/server/healthconnect/storage/TransactionManager;)V

    .line 57
    .line 58
    .line 59
    goto :goto_11

    .line 60
    :cond_3b
    :goto_3b
    return-void
.end method

.method public final insertRecords(Ljava/lang/String;Ljava/util/List;Landroid/util/ArrayMap;Z)Ljava/util/List;
    .registers 14

    .line 1
    new-instance v2, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v4

    .line 14
    if-eqz v4, :cond_33

    .line 15
    .line 16
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    check-cast v4, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 21
    .line 22
    invoke-virtual {v4, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 23
    .line 24
    .line 25
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->addNameBasedUUIDTo(Landroid/health/connect/internal/datatypes/RecordInternal;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v4}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    new-instance v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda0;

    .line 37
    .line 38
    const/4 v7, 0x1

    .line 39
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2, v5, v6}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    check-cast v5, Ljava/util/List;

    .line 47
    .line 48
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    goto :goto_9

    .line 52
    :cond_33
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->enforcePreUpsertChecks(Ljava/util/Map;)V

    .line 53
    .line 54
    .line 55
    const/4 v6, 0x1

    .line 56
    const/4 v7, 0x1

    .line 57
    const/4 v3, 0x1

    .line 58
    const/4 v5, 0x1

    .line 59
    move-object v0, p0

    .line 60
    move-object v1, p1

    .line 61
    move-object v2, p2

    .line 62
    move-object v8, p3

    .line 63
    move v4, p4

    .line 64
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->upsert(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/util/ArrayMap;)Ljava/util/List;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 69
    .line 70
    new-instance v4, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;

    .line 71
    .line 72
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 73
    .line 74
    .line 75
    iput-object p0, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 76
    .line 77
    iput-object p1, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    .line 78
    .line 79
    iput-object p2, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda3;->f$2:Ljava/util/List;

    .line 80
    .line 81
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v2, v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 85
    .line 86
    .line 87
    return-object v3
.end method

.method public final insertRecordsUnrestricted(Ljava/util/List;Z)Ljava/util/List;
    .registers 14

    .line 1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_18

    .line 10
    .line 11
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 16
    .line 17
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    goto :goto_4

    .line 25
    :cond_18
    const/4 v9, 0x0

    .line 26
    const/4 v10, 0x0

    .line 27
    const/4 v3, 0x0

    .line 28
    const/4 v5, 0x1

    .line 29
    const/4 v6, 0x0

    .line 30
    const/4 v8, 0x0

    .line 31
    move-object v2, p0

    .line 32
    move-object v4, p1

    .line 33
    move v7, p2

    .line 34
    invoke-virtual/range {v2 .. v10}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->upsert(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/util/ArrayMap;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public final updateRecords(Ljava/lang/String;Ljava/util/List;Landroid/util/ArrayMap;Z)Ljava/util/List;
    .registers 14

    .line 1
    new-instance v1, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object v2

    .line 10
    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    if-eqz v3, :cond_4d

    .line 15
    .line 16
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    check-cast v3, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 21
    .line 22
    invoke-virtual {v3, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 30
    .line 31
    .line 32
    move-result v6

    .line 33
    if-eqz v6, :cond_23

    .line 34
    .line 35
    goto :goto_35

    .line 36
    :cond_23
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getPackageName()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 44
    .line 45
    .line 46
    move-result v7

    .line 47
    invoke-static {v7, v6, v5}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getUUID(ILjava/lang/String;Ljava/lang/String;)Ljava/util/UUID;

    .line 48
    .line 49
    .line 50
    move-result-object v5

    .line 51
    invoke-virtual {v3, v5}, Landroid/health/connect/internal/datatypes/RecordInternal;->setUuid(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 52
    .line 53
    .line 54
    :goto_35
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 55
    .line 56
    .line 57
    move-result v5

    .line 58
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    new-instance v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda0;

    .line 63
    .line 64
    const/4 v7, 0x0

    .line 65
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v5

    .line 72
    check-cast v5, Ljava/util/List;

    .line 73
    .line 74
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    goto :goto_9

    .line 78
    :cond_4d
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->enforcePreUpsertChecks(Ljava/util/Map;)V

    .line 79
    .line 80
    .line 81
    const/4 v6, 0x1

    .line 82
    const/4 v7, 0x1

    .line 83
    const/4 v3, 0x0

    .line 84
    const/4 v5, 0x1

    .line 85
    move-object v0, p0

    .line 86
    move-object v1, p1

    .line 87
    move-object v2, p2

    .line 88
    move-object v8, p3

    .line 89
    move v4, p4

    .line 90
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->upsert(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/util/ArrayMap;)Ljava/util/List;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 95
    .line 96
    new-instance v3, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda1;

    .line 97
    .line 98
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 99
    .line 100
    .line 101
    iput-object p0, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 102
    .line 103
    iput-object p2, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 104
    .line 105
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 109
    .line 110
    .line 111
    return-object v1
.end method

.method public final upsert(Ljava/lang/String;Ljava/util/List;ZZZZZLandroid/util/ArrayMap;)Ljava/util/List;
    .registers 14

    .line 1
    if-eqz p4, :cond_5

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    :cond_5
    new-instance v0, Landroid/util/ArraySet;

    .line 7
    .line 8
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_3e

    .line 20
    .line 21
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    check-cast v2, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 26
    .line 27
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 28
    .line 29
    const/4 v4, 0x1

    .line 30
    invoke-virtual {v3, v2, v4}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->populateAppInfoId(Landroid/health/connect/internal/datatypes/RecordInternal;Z)V

    .line 31
    .line 32
    .line 33
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 34
    .line 35
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoId(Landroid/health/connect/internal/datatypes/RecordInternal;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    if-eqz p7, :cond_e

    .line 50
    .line 51
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 56
    .line 57
    .line 58
    move-result-wide v3

    .line 59
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/RecordInternal;->setLastModifiedTime(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 60
    .line 61
    .line 62
    goto :goto_e

    .line 63
    :cond_3e
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 64
    .line 65
    .line 66
    move-result-object p7

    .line 67
    new-instance v1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 68
    .line 69
    const/4 v2, 0x0

    .line 70
    invoke-direct {v1, v2, p7}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;-><init>(ILjava/time/Instant;)V

    .line 71
    .line 72
    .line 73
    new-instance v3, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 74
    .line 75
    invoke-direct {v3, v2, p7}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;-><init>(ILjava/time/Instant;)V

    .line 76
    .line 77
    .line 78
    iget-object p7, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 79
    .line 80
    new-instance v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;

    .line 81
    .line 82
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 83
    .line 84
    .line 85
    iput-object p0, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 86
    .line 87
    iput-object p2, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    .line 88
    .line 89
    iput-boolean p3, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$2:Z

    .line 90
    .line 91
    iput-object p8, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$3:Landroid/util/ArrayMap;

    .line 92
    .line 93
    iput-boolean p5, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$4:Z

    .line 94
    .line 95
    iput-object v1, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$5:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 96
    .line 97
    iput-object v3, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$6:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 98
    .line 99
    iput-boolean p6, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$7:Z

    .line 100
    .line 101
    iput-boolean p4, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$8:Z

    .line 102
    .line 103
    iput-object p1, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$9:Ljava/lang/String;

    .line 104
    .line 105
    iput-object v0, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$10:Ljava/util/Set;

    .line 106
    .line 107
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p7, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    check-cast p0, Ljava/util/List;

    .line 115
    .line 116
    return-object p0
.end method
