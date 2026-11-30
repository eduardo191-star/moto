.class public final Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final UNIQUE_COLUMN_INFO:Ljava/util/List;


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public volatile mHealthDataCategoryToAppIdPriorityMap:Ljava/util/concurrent/ConcurrentHashMap;

.field public mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

.field public mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

.field public mUserManager:Landroid/os/UserManager;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Landroid/util/Pair;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const-string v2, "health_data_category"

    .line 9
    .line 10
    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 18
    .line 19
    return-void
.end method

.method public static getContentValuesFor(ILjava/util/List;)Landroid/content/ContentValues;
    .registers 4

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "health_data_category"

    .line 7
    .line 8
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 13
    .line 14
    .line 15
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/StorageUtils$$ExternalSyntheticLambda2;

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    invoke-direct {p1, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils$$ExternalSyntheticLambda2;-><init>(I)V

    .line 23
    .line 24
    .line 25
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    const-string p1, ","

    .line 30
    .line 31
    invoke-static {p1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    check-cast p0, Ljava/lang/String;

    .line 40
    .line 41
    const-string p1, "app_id_priority_order"

    .line 42
    .line 43
    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    return-object v0
.end method


# virtual methods
.method public final declared-synchronized addContributingAppsIfCategoryListIsEmpty()V
    .registers 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 3
    .line 4
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getAllHealthDataCategories()Ljava/util/Set;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    new-instance v1, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda5;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p0, v1, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 14
    .line 15
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 16
    .line 17
    .line 18
    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    :cond_20
    :goto_20
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-eqz v2, :cond_6b

    .line 38
    .line 39
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    check-cast v2, Ljava/lang/Integer;

    .line 44
    .line 45
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 50
    .line 51
    move-object v5, v0

    .line 52
    check-cast v5, Ljava/util/concurrent/ConcurrentHashMap;

    .line 53
    .line 54
    invoke-virtual {v5, v2, v4}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    check-cast v4, Ljava/util/List;

    .line 59
    .line 60
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_20

    .line 65
    .line 66
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getAllContributorApps()Ljava/util/Map;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    new-instance v5, Ljava/util/HashSet;

    .line 71
    .line 72
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 73
    .line 74
    .line 75
    invoke-interface {v4, v2, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    check-cast v2, Ljava/util/Set;

    .line 80
    .line 81
    invoke-interface {v2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    invoke-interface {v2}, Ljava/util/stream/Stream;->sorted()Ljava/util/stream/Stream;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    new-instance v4, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;

    .line 90
    .line 91
    const/4 v5, 0x1

    .line 92
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 93
    .line 94
    .line 95
    iput-object p0, v4, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 96
    .line 97
    iput v3, v4, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda4;->f$1:I

    .line 98
    .line 99
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 100
    .line 101
    .line 102
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_68
    .catchall {:try_start_1 .. :try_end_68} :catchall_69

    .line 103
    .line 104
    .line 105
    goto :goto_20

    .line 106
    :catchall_69
    move-exception v0

    .line 107
    goto :goto_6d

    .line 108
    :cond_6b
    monitor-exit p0

    .line 109
    return-void

    .line 110
    :goto_6d
    :try_start_6d
    monitor-exit p0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_69

    .line 111
    throw v0
.end method

.method public appHasDataInCategory(Ljava/lang/String;I)Z
    .registers 3

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getDataCategoriesWithDataForPackage(Ljava/lang/String;)Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method public final declared-synchronized appendToPriorityList(Ljava/lang/String;ILandroid/os/UserHandle;)V
    .registers 5

    monitor-enter p0

    .line 117
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v0, p3}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result p3

    if-nez p3, :cond_16

    goto :goto_1e

    :cond_16
    const/4 p3, 0x0

    .line 118
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->appendToPriorityList(Ljava/lang/String;IZ)V
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1c

    .line 119
    monitor-exit p0

    return-void

    :catchall_1c
    move-exception p1

    goto :goto_20

    .line 120
    :cond_1e
    :goto_1e
    monitor-exit p0

    return-void

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1c

    throw p1
.end method

.method public final declared-synchronized appendToPriorityList(Ljava/lang/String;IZ)V
    .registers 9

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    new-instance v2, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    check-cast v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 16
    .line 17
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 21
    .line 22
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getOrInsertAppInfoId(Ljava/lang/String;)J

    .line 23
    .line 24
    .line 25
    move-result-wide v0

    .line 26
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    check-cast v2, Ljava/util/List;

    .line 39
    .line 40
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v2
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_57

    .line 48
    if-eqz v2, :cond_33

    .line 49
    .line 50
    monitor-exit p0

    .line 51
    return-void

    .line 52
    :cond_33
    :try_start_33
    new-instance v2, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    check-cast v3, Ljava/util/Collection;

    .line 67
    .line 68
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->isDefaultApp(Ljava/lang/String;)Z

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    if-eqz p1, :cond_59

    .line 76
    .line 77
    if-nez p3, :cond_59

    .line 78
    .line 79
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    const/4 p3, 0x0

    .line 84
    invoke-interface {v2, p3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    goto :goto_60

    .line 88
    :catchall_57
    move-exception p1

    .line 89
    goto :goto_72

    .line 90
    :cond_59
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    :goto_60
    new-instance p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 98
    .line 99
    const-string p3, "health_data_category_priority_table"

    .line 100
    .line 101
    invoke-static {p2, v2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getContentValuesFor(ILjava/util/List;)Landroid/content/ContentValues;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    sget-object v1, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 106
    .line 107
    invoke-direct {p1, p3, v0, v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p0, p1, p2, v2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->safelyUpdateDBAndUpdateCache(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;ILjava/util/List;)V
    :try_end_70
    .catchall {:try_start_33 .. :try_end_70} :catchall_57

    .line 111
    .line 112
    .line 113
    monitor-exit p0

    .line 114
    return-void

    .line 115
    :goto_72
    :try_start_72
    monitor-exit p0
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_57

    .line 116
    throw p1
.end method

.method public final declared-synchronized clearCache()V
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_2
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthDataCategoryToAppIdPriorityMap:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 4
    .line 5
    monitor-exit p0

    .line 6
    return-void

    .line 7
    :catchall_6
    move-exception v0

    .line 8
    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    .line 9
    throw v0
.end method

.method public final declared-synchronized clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-super {p0, p1}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V

    .line 3
    .line 4
    .line 5
    const-string p1, "HealthConnectPrioHelper"

    .line 6
    .line 7
    const-string v0, "Data cleared"

    .line 8
    .line 9
    invoke-static {p1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 10
    .line 11
    .line 12
    monitor-exit p0

    .line 13
    return-void

    .line 14
    :catchall_d
    move-exception p1

    .line 15
    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    .line 16
    throw p1
.end method

.method public getAllContributorApps()Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getRecordTypesToContributingPackagesMap()Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 10
    .line 11
    .line 12
    check-cast v0, Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_51

    .line 27
    .line 28
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Ljava/util/Map$Entry;

    .line 33
    .line 34
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 35
    .line 36
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    check-cast v4, Ljava/lang/Integer;

    .line 41
    .line 42
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 43
    .line 44
    .line 45
    move-result v4

    .line 46
    invoke-virtual {v3, v4}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordCategoryForRecordType(I)I

    .line 47
    .line 48
    .line 49
    move-result v3

    .line 50
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    check-cast v2, Ljava/util/Set;

    .line 55
    .line 56
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object v4

    .line 60
    new-instance v5, Ljava/util/HashSet;

    .line 61
    .line 62
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    check-cast v4, Ljava/util/Set;

    .line 70
    .line 71
    invoke-interface {v4, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 72
    .line 73
    .line 74
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 75
    .line 76
    .line 77
    move-result-object v2

    .line 78
    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    goto :goto_15

    .line 82
    :cond_51
    return-object v1
.end method

.method public getAllInactiveApps()Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getAllContributorApps()Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/util/HashMap;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_76

    .line 23
    .line 24
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Ljava/util/Map$Entry;

    .line 29
    .line 30
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    check-cast v3, Ljava/lang/Integer;

    .line 35
    .line 36
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    check-cast v2, Ljava/util/Set;

    .line 45
    .line 46
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    :cond_31
    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    if-eqz v5, :cond_11

    .line 55
    .line 56
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v5

    .line 60
    check-cast v5, Ljava/lang/String;

    .line 61
    .line 62
    const-string v6, "android"

    .line 63
    .line 64
    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    if-eqz v6, :cond_46

    .line 69
    .line 70
    goto :goto_31

    .line 71
    :cond_46
    iget-object v6, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 72
    .line 73
    iget-object v7, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 74
    .line 75
    invoke-virtual {v7}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    iget-object v8, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 80
    .line 81
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    invoke-static {v5, v7, v8}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoWithPermissionsAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 85
    .line 86
    .line 87
    move-result-object v6

    .line 88
    if-eqz v6, :cond_61

    .line 89
    .line 90
    iget-object v7, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 91
    .line 92
    invoke-static {v6, v4, v7}, Landroid/health/connect/HealthPermissions;->getPackageHasWriteHealthPermissionsForCategory(Landroid/content/pm/PackageInfo;ILandroid/content/Context;)Z

    .line 93
    .line 94
    .line 95
    move-result v6

    .line 96
    if-nez v6, :cond_31

    .line 97
    .line 98
    :cond_61
    new-instance v6, Ljava/util/HashSet;

    .line 99
    .line 100
    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v1, v3, v6}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v6

    .line 107
    check-cast v6, Ljava/util/Set;

    .line 108
    .line 109
    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result v5

    .line 113
    if-eqz v5, :cond_31

    .line 114
    .line 115
    invoke-interface {v1, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    goto :goto_31

    .line 119
    :cond_76
    return-object v1
.end method

.method public final getAppIdPriorityOrder(I)Ljava/util/List;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Ljava/util/List;

    .line 14
    .line 15
    if-nez p0, :cond_12

    .line 16
    .line 17
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 18
    .line 19
    :cond_12
    return-object p0
.end method

.method public getDataCategoriesWithDataForPackage(Ljava/lang/String;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getRecordTypesToContributingPackagesMap()Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Ljava/util/HashSet;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 10
    .line 11
    .line 12
    check-cast v0, Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_45

    .line 27
    .line 28
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Ljava/util/Map$Entry;

    .line 33
    .line 34
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/lang/Integer;

    .line 39
    .line 40
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    check-cast v2, Ljava/util/Set;

    .line 45
    .line 46
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 47
    .line 48
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    invoke-virtual {v4, v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordCategoryForRecordType(I)I

    .line 53
    .line 54
    .line 55
    move-result v3

    .line 56
    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_15

    .line 61
    .line 62
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    goto :goto_15

    .line 70
    :cond_45
    return-object v1
.end method

.method public final getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthDataCategoryToAppIdPriorityMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    if-nez v0, :cond_53

    .line 4
    .line 5
    monitor-enter p0

    .line 6
    :try_start_5
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthDataCategoryToAppIdPriorityMap:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_44

    .line 7
    .line 8
    if-eqz v0, :cond_b

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    goto :goto_53

    .line 12
    :cond_b
    :try_start_b
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    .line 14
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 18
    .line 19
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 20
    .line 21
    const-string v3, "health_data_category_priority_table"

    .line 22
    .line 23
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 27
    .line 28
    .line 29
    move-result-object v1
    :try_end_1d
    .catchall {:try_start_b .. :try_end_1d} :catchall_44

    .line 30
    :goto_1d
    :try_start_1d
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    if-eqz v2, :cond_3d

    .line 35
    .line 36
    const-string v2, "health_data_category"

    .line 37
    .line 38
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    const-string v3, "app_id_priority_order"

    .line 47
    .line 48
    invoke-static {v1, v3}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorLongList(Landroid/database/Cursor;Ljava/lang/String;)Ljava/util/List;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3a
    .catchall {:try_start_1d .. :try_end_3a} :catchall_3b

    .line 57
    .line 58
    .line 59
    goto :goto_1d

    .line 60
    :catchall_3b
    move-exception v0

    .line 61
    goto :goto_46

    .line 62
    :cond_3d
    :try_start_3d
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 63
    .line 64
    .line 65
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthDataCategoryToAppIdPriorityMap:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_44

    .line 66
    .line 67
    monitor-exit p0

    .line 68
    goto :goto_53

    .line 69
    :catchall_44
    move-exception v0

    .line 70
    goto :goto_51

    .line 71
    :goto_46
    if-eqz v1, :cond_50

    .line 72
    .line 73
    :try_start_48
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    .line 74
    .line 75
    .line 76
    goto :goto_50

    .line 77
    :catchall_4c
    move-exception v1

    .line 78
    :try_start_4d
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 79
    .line 80
    .line 81
    :cond_50
    :goto_50
    throw v0

    .line 82
    :goto_51
    monitor-exit p0
    :try_end_52
    .catchall {:try_start_4d .. :try_end_52} :catchall_44

    .line 83
    throw v0

    .line 84
    :cond_53
    :goto_53
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthDataCategoryToAppIdPriorityMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 85
    .line 86
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "health_data_category_priority_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public isDefaultApp(Ljava/lang/String;)Z
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v1, "android:string/config_defaultHealthConnectApp"

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-virtual {v0, v1, v2, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    return p0
.end method

.method public final declared-synchronized maybeRemoveAppFromPriorityList(Ljava/lang/String;I)V
    .registers 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    const-string v0, "android"

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 5
    .line 6
    .line 7
    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_27

    .line 8
    if-eqz v0, :cond_b

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-void

    .line 12
    :cond_b
    :try_start_b
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 13
    .line 14
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 15
    .line 16
    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-static {p1, v1, v2}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoWithPermissionsAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    if-eqz v0, :cond_29

    .line 30
    .line 31
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 32
    .line 33
    invoke-static {v0, p2, v1}, Landroid/health/connect/HealthPermissions;->getPackageHasWriteHealthPermissionsForCategory(Landroid/content/pm/PackageInfo;ILandroid/content/Context;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_2c

    .line 38
    .line 39
    goto :goto_29

    .line 40
    :catchall_27
    move-exception p1

    .line 41
    goto :goto_2e

    .line 42
    :cond_29
    :goto_29
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->removeAppFromPriorityListIfNoDataExists(Ljava/lang/String;I)V
    :try_end_2c
    .catchall {:try_start_b .. :try_end_2c} :catchall_27

    .line 43
    .line 44
    .line 45
    :cond_2c
    monitor-exit p0

    .line 46
    return-void

    .line 47
    :goto_2e
    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_27

    .line 48
    throw p1
.end method

.method public final declared-synchronized maybeRemoveAppWithoutWritePermissionsFromPriorityList(Ljava/lang/String;)V
    .registers 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_23

    .line 19
    .line 20
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Ljava/lang/Integer;

    .line 25
    .line 26
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-virtual {p0, p1, v1}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->removeAppFromPriorityListIfNoDataExists(Ljava/lang/String;I)V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_21

    .line 31
    .line 32
    .line 33
    goto :goto_d

    .line 34
    :catchall_21
    move-exception p1

    .line 35
    goto :goto_25

    .line 36
    :cond_23
    monitor-exit p0

    .line 37
    return-void

    .line 38
    :goto_25
    :try_start_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_21

    .line 39
    throw p1
.end method

.method public final declared-synchronized reSyncHealthDataPriorityTable()V
    .registers 9

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    check-cast v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v1, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda0;

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 20
    .line 21
    .line 22
    new-instance v2, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda0;

    .line 23
    .line 24
    const/4 v3, 0x1

    .line 25
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 26
    .line 27
    .line 28
    invoke-static {v1, v2}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, Ljava/util/Map;

    .line 37
    .line 38
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 39
    .line 40
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 41
    .line 42
    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackagesHoldingHealthPermissions(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/util/List;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    :cond_3a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    if-eqz v2, :cond_82

    .line 64
    .line 65
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    check-cast v2, Landroid/content/pm/PackageInfo;

    .line 70
    .line 71
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 72
    .line 73
    invoke-static {v2, v3}, Landroid/health/connect/HealthPermissions;->getDataCategoriesWithWritePermissionsForPackage(Landroid/content/pm/PackageInfo;Landroid/content/Context;)Ljava/util/Set;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 78
    .line 79
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v4, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getOrInsertAppInfoId(Ljava/lang/String;)J

    .line 82
    .line 83
    .line 84
    move-result-wide v4

    .line 85
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 86
    .line 87
    .line 88
    move-result-object v2

    .line 89
    :cond_58
    :goto_58
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 90
    .line 91
    .line 92
    move-result v3

    .line 93
    if-eqz v3, :cond_3a

    .line 94
    .line 95
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v3

    .line 99
    check-cast v3, Ljava/lang/Integer;

    .line 100
    .line 101
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    new-instance v6, Ljava/util/HashSet;

    .line 105
    .line 106
    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-interface {v0, v3, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v6

    .line 113
    check-cast v6, Ljava/util/Set;

    .line 114
    .line 115
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 116
    .line 117
    .line 118
    move-result-object v7

    .line 119
    invoke-interface {v6, v7}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    move-result v7

    .line 123
    if-eqz v7, :cond_58

    .line 124
    .line 125
    invoke-interface {v0, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    goto :goto_58

    .line 129
    :catchall_80
    move-exception v0

    .line 130
    goto :goto_d2

    .line 131
    :cond_82
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    :cond_8a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 140
    .line 141
    .line 142
    move-result v1

    .line 143
    if-eqz v1, :cond_cd

    .line 144
    .line 145
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v1

    .line 149
    check-cast v1, Ljava/util/Map$Entry;

    .line 150
    .line 151
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v2

    .line 155
    check-cast v2, Ljava/util/Set;

    .line 156
    .line 157
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    :goto_a0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 162
    .line 163
    .line 164
    move-result v3

    .line 165
    if-eqz v3, :cond_8a

    .line 166
    .line 167
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    move-result-object v3

    .line 171
    check-cast v3, Ljava/lang/Long;
    :try_end_ac
    .catchall {:try_start_1 .. :try_end_ac} :catchall_80

    .line 172
    .line 173
    :try_start_ac
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v4

    .line 177
    check-cast v4, Ljava/lang/Integer;

    .line 178
    .line 179
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 180
    .line 181
    .line 182
    move-result v4

    .line 183
    iget-object v5, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 184
    .line 185
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 186
    .line 187
    .line 188
    move-result-wide v6

    .line 189
    invoke-virtual {v5, v6, v7}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v3

    .line 193
    invoke-virtual {p0, v3, v4}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->removeAppFromPriorityListIfNoDataExists(Ljava/lang/String;I)V
    :try_end_c3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_ac .. :try_end_c3} :catch_c4
    .catchall {:try_start_ac .. :try_end_c3} :catchall_80

    .line 194
    .line 195
    .line 196
    goto :goto_a0

    .line 197
    :catch_c4
    move-exception v3

    .line 198
    :try_start_c5
    const-string v4, "HealthConnectPrioHelper"

    .line 199
    .line 200
    const-string v5, "Package name not found while syncing priority table"

    .line 201
    .line 202
    invoke-static {v4, v5, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 203
    .line 204
    .line 205
    goto :goto_a0

    .line 206
    :cond_cd
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->addContributingAppsIfCategoryListIsEmpty()V
    :try_end_d0
    .catchall {:try_start_c5 .. :try_end_d0} :catchall_80

    .line 207
    .line 208
    .line 209
    monitor-exit p0

    .line 210
    return-void

    .line 211
    :goto_d2
    :try_start_d2
    monitor-exit p0
    :try_end_d3
    .catchall {:try_start_d2 .. :try_end_d3} :catchall_80

    .line 212
    throw v0
.end method

.method public final declared-synchronized removeAppFromPriorityListIfNoDataExists(Ljava/lang/String;I)V
    .registers 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    const-string v0, "android"

    .line 3
    .line 4
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 5
    .line 6
    .line 7
    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_7f

    .line 8
    if-eqz v0, :cond_b

    .line 9
    .line 10
    monitor-exit p0

    .line 11
    return-void

    .line 12
    :cond_b
    :try_start_b
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->appHasDataInCategory(Ljava/lang/String;I)Z

    .line 13
    .line 14
    .line 15
    move-result v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_7f

    .line 16
    if-eqz v0, :cond_13

    .line 17
    .line 18
    monitor-exit p0

    .line 19
    return-void

    .line 20
    :cond_13
    :try_start_13
    new-instance v0, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 31
    .line 32
    check-cast v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 33
    .line 34
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    check-cast v1, Ljava/util/Collection;

    .line 39
    .line 40
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 41
    .line 42
    .line 43
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 44
    .line 45
    .line 46
    move-result v1
    :try_end_2e
    .catchall {:try_start_13 .. :try_end_2e} :catchall_7f

    .line 47
    if-eqz v1, :cond_32

    .line 48
    .line 49
    monitor-exit p0

    .line 50
    return-void

    .line 51
    :cond_32
    :try_start_32
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 52
    .line 53
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 54
    .line 55
    .line 56
    move-result-wide v1

    .line 57
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    if-eqz p1, :cond_81

    .line 69
    .line 70
    new-instance p1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 71
    .line 72
    const-string v0, "health_data_category_priority_table"

    .line 73
    .line 74
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    const-string v0, "health_data_category"

    .line 78
    .line 79
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getNormalisedString(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    iput-object v1, p1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIds:Ljava/util/List;

    .line 92
    .line 93
    iput-object v0, p1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 94
    .line 95
    monitor-enter p0
    :try_end_5f
    .catchall {:try_start_32 .. :try_end_5f} :catchall_7f

    .line 96
    :try_start_5f
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 97
    .line 98
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->delete(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 102
    .line 103
    .line 104
    move-result-object p1

    .line 105
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 106
    .line 107
    .line 108
    move-result-object p2

    .line 109
    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_6f} :catch_74
    .catchall {:try_start_5f .. :try_end_6f} :catchall_72

    .line 110
    .line 111
    .line 112
    :try_start_6f
    monitor-exit p0
    :try_end_70
    .catchall {:try_start_6f .. :try_end_70} :catchall_7f

    .line 113
    monitor-exit p0

    .line 114
    return-void

    .line 115
    :catchall_72
    move-exception p1

    .line 116
    goto :goto_7d

    .line 117
    :catch_74
    move-exception p1

    .line 118
    :try_start_75
    const-string p2, "HealthConnectPrioHelper"

    .line 119
    .line 120
    const-string v0, "Delete from priority DB failed: "

    .line 121
    .line 122
    invoke-static {p2, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 123
    .line 124
    .line 125
    throw p1

    .line 126
    :goto_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_75 .. :try_end_7e} :catchall_72

    .line 127
    :try_start_7e
    throw p1

    .line 128
    :catchall_7f
    move-exception p1

    .line 129
    goto :goto_93

    .line 130
    :cond_81
    new-instance p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 131
    .line 132
    const-string v1, "health_data_category_priority_table"

    .line 133
    .line 134
    invoke-static {p2, v0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getContentValuesFor(ILjava/util/List;)Landroid/content/ContentValues;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    sget-object v3, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 139
    .line 140
    invoke-direct {p1, v1, v2, v3}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->safelyUpdateDBAndUpdateCache(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;ILjava/util/List;)V
    :try_end_91
    .catchall {:try_start_7e .. :try_end_91} :catchall_7f

    .line 144
    .line 145
    .line 146
    monitor-exit p0

    .line 147
    return-void

    .line 148
    :goto_93
    :try_start_93
    monitor-exit p0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_7f

    .line 149
    throw p1
.end method

.method public final declared-synchronized safelyUpdateDBAndUpdateCache(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;ILjava/util/List;)V
    .registers 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 3
    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_d} :catch_25
    .catchall {:try_start_1 .. :try_end_d} :catchall_23

    .line 12
    .line 13
    .line 14
    :try_start_d
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrReplaceOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_27

    .line 18
    .line 19
    .line 20
    :try_start_13
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_21} :catch_25
    .catchall {:try_start_13 .. :try_end_21} :catchall_23

    .line 32
    .line 33
    .line 34
    monitor-exit p0

    .line 35
    return-void

    .line 36
    :catchall_23
    move-exception p1

    .line 37
    goto :goto_34

    .line 38
    :catch_25
    move-exception p1

    .line 39
    goto :goto_2c

    .line 40
    :catchall_27
    move-exception p1

    .line 41
    :try_start_28
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 42
    .line 43
    .line 44
    throw p1
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2c} :catch_25
    .catchall {:try_start_28 .. :try_end_2c} :catchall_23

    .line 45
    :goto_2c
    :try_start_2c
    const-string p2, "HealthConnectPrioHelper"

    .line 46
    .line 47
    const-string p3, "Priority update failed"

    .line 48
    .line 49
    invoke-static {p2, p3, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    .line 51
    .line 52
    throw p1

    .line 53
    :goto_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_23

    .line 54
    throw p1
.end method

.method public final setPriorityOrder(ILjava/util/List;)V
    .registers 7

    .line 1
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 6
    .line 7
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    new-instance v1, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda3;

    .line 11
    .line 12
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 18
    .line 19
    .line 20
    invoke-interface {p2, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-interface {p2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 25
    .line 26
    .line 27
    move-result-object p2

    .line 28
    new-instance v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 29
    .line 30
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getContentValuesFor(ILjava/util/List;)Landroid/content/ContentValues;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    sget-object v2, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 35
    .line 36
    const-string v3, "health_data_category_priority_table"

    .line 37
    .line 38
    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->safelyUpdateDBAndUpdateCache(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;ILjava/util/List;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public final declared-synchronized setupForUser(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->clearCache()V

    .line 5
    .line 6
    .line 7
    iget-object p1, p0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 8
    .line 9
    new-instance v0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda2;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p0, v0, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 15
    .line 16
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 20
    .line 21
    .line 22
    monitor-exit p0

    .line 23
    return-void

    .line 24
    :catchall_17
    move-exception p1

    .line 25
    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    .line 26
    throw p1
.end method
