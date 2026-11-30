.class public final Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final UNIQUE_COLUMN_INFO:Ljava/util/List;


# instance fields
.field public volatile mDdpCache:Ljava/util/concurrent/ConcurrentHashMap;

.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 5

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
    const-string v2, "source_package_name"

    .line 9
    .line 10
    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    new-instance v2, Landroid/util/Pair;

    .line 14
    .line 15
    const-string v3, "app_info_id"

    .line 16
    .line 17
    invoke-direct {v2, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    new-instance v3, Landroid/util/Pair;

    .line 21
    .line 22
    const-string v4, "data_type"

    .line 23
    .line 24
    invoke-direct {v3, v4, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    invoke-static {v0, v2, v3}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    sput-object v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 32
    .line 33
    return-void
.end method

.method public static getContentValues(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Landroid/content/ContentValues;
    .registers 4

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetkey(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-static {v1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetappInfoId(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)J

    .line 11
    .line 12
    .line 13
    move-result-wide v1

    .line 14
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const-string v2, "app_info_id"

    .line 19
    .line 20
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 21
    .line 22
    .line 23
    invoke-static {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetkey(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {v1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetsourcePackageName(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const-string v2, "source_package_name"

    .line 32
    .line 33
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-static {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetkey(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-static {v1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetdataType(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    const-string v2, "data_type"

    .line 49
    .line 50
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 51
    .line 52
    .line 53
    invoke-static {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetisAvailable(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Z

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    const-string v2, "is_available"

    .line 62
    .line 63
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 64
    .line 65
    .line 66
    invoke-static {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetisUserEnabled(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Z

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    const-string v2, "is_user_enabled"

    .line 75
    .line 76
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 77
    .line 78
    .line 79
    invoke-static {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetisVisibleByDefaultInMatchmaking(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Z

    .line 80
    .line 81
    .line 82
    move-result p0

    .line 83
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    const-string v1, "is_visible_by_default_in_matchmaking"

    .line 88
    .line 89
    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 90
    .line 91
    .line 92
    return-object v0
.end method


# virtual methods
.method public final declared-synchronized clearCache()V
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_2
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mDdpCache:Ljava/util/concurrent/ConcurrentHashMap;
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
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 3
    .line 4
    .line 5
    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_e

    .line 6
    if-nez v0, :cond_9

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    return-void

    .line 10
    :cond_9
    :try_start_9
    invoke-super {p0, p1}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_e

    .line 11
    .line 12
    .line 13
    monitor-exit p0

    .line 14
    return-void

    .line 15
    :catchall_e
    move-exception p1

    .line 16
    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    .line 17
    throw p1
.end method

.method public final declared-synchronized delete(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)V
    .registers 8

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 3
    .line 4
    new-instance v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 5
    .line 6
    const-string v2, "device_data_sources_table"

    .line 7
    .line 8
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    new-instance v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 12
    .line 13
    sget-object v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 14
    .line 15
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 16
    .line 17
    .line 18
    const-string v3, "source_package_name"

    .line 19
    .line 20
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetsourcePackageName(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    invoke-virtual {v2, v3, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string v3, "app_info_id"

    .line 28
    .line 29
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetappInfoId(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)J

    .line 30
    .line 31
    .line 32
    move-result-wide v4

    .line 33
    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    invoke-virtual {v2, v3, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const-string v3, "data_type"

    .line 41
    .line 42
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetdataType(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)I

    .line 43
    .line 44
    .line 45
    move-result v4

    .line 46
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    invoke-virtual {v2, v3, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    iget-object v3, v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mExtraWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 54
    .line 55
    filled-new-array {v2}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->delete(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_49

    .line 70
    .line 71
    .line 72
    monitor-exit p0

    .line 73
    return-void

    .line 74
    :catchall_49
    move-exception p1

    .line 75
    :try_start_4a
    monitor-exit p0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    .line 76
    throw p1
.end method

.method public final declared-synchronized deleteObsoleteAdvertisements(Ljava/lang/String;JLandroid/health/connect/device/DeviceDataAdvertisement;)V
    .registers 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getExistingAdvertisements(Ljava/lang/String;J)Ljava/util/List;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    invoke-virtual {p4}, Landroid/health/connect/device/DeviceDataAdvertisement;->getDeviceDataTypeAdvertisements()Ljava/util/Set;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    new-instance p3, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda0;

    .line 15
    .line 16
    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p0, p3, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 20
    .line 21
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 22
    .line 23
    .line 24
    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 25
    .line 26
    .line 27
    move-result-object p2

    .line 28
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 29
    .line 30
    .line 31
    move-result-object p3

    .line 32
    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p2

    .line 36
    check-cast p2, Ljava/util/Set;

    .line 37
    .line 38
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    :cond_29
    :goto_29
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result p3

    .line 46
    if-eqz p3, :cond_49

    .line 47
    .line 48
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p3

    .line 52
    check-cast p3, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 53
    .line 54
    invoke-static {p3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetdataType(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)I

    .line 55
    .line 56
    .line 57
    move-result p4

    .line 58
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object p4

    .line 62
    invoke-interface {p2, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result p4

    .line 66
    if-nez p4, :cond_29

    .line 67
    .line 68
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->delete(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)V
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_47

    .line 69
    .line 70
    .line 71
    goto :goto_29

    .line 72
    :catchall_47
    move-exception p1

    .line 73
    goto :goto_4b

    .line 74
    :cond_49
    monitor-exit p0

    .line 75
    return-void

    .line 76
    :goto_4b
    :try_start_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_47

    .line 77
    throw p1
.end method

.method public final declared-synchronized getAppInfoIds(Ljava/lang/String;)Ljava/util/List;
    .registers 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    :cond_12
    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-eqz v2, :cond_36

    .line 24
    .line 25
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v2, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 30
    .line 31
    invoke-static {v2}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetsourcePackageName(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-eqz v3, :cond_12

    .line 40
    .line 41
    invoke-static {v2}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->-$$Nest$fgetappInfoId(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)J

    .line 42
    .line 43
    .line 44
    move-result-wide v2

    .line 45
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_34

    .line 50
    .line 51
    .line 52
    goto :goto_12

    .line 53
    :catchall_34
    move-exception p1

    .line 54
    goto :goto_38

    .line 55
    :cond_36
    monitor-exit p0

    .line 56
    return-object v0

    .line 57
    :goto_38
    :try_start_38
    monitor-exit p0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_34

    .line 58
    throw p1
.end method

.method public getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;",
            "Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mDdpCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    if-nez v0, :cond_8e

    .line 4
    .line 5
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 6
    .line 7
    monitor-enter p0

    .line 8
    :try_start_7
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 14
    .line 15
    const-string v3, "device_data_sources_table"

    .line 16
    .line 17
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 21
    .line 22
    .line 23
    move-result-object v0
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_7f

    .line 24
    :goto_17
    :try_start_17
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    if-eqz v2, :cond_78

    .line 29
    .line 30
    const-string v2, "app_info_id"

    .line 31
    .line 32
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    int-to-long v2, v2

    .line 41
    const-string v4, "source_package_name"

    .line 42
    .line 43
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    const-string v5, "data_type"

    .line 52
    .line 53
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    move-result v5

    .line 57
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getInt(I)I

    .line 58
    .line 59
    .line 60
    move-result v5

    .line 61
    iget-object v6, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 62
    .line 63
    invoke-virtual {v6}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 68
    .line 69
    .line 70
    move-result-object v7

    .line 71
    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    check-cast v6, Ljava/lang/Class;

    .line 76
    .line 77
    if-nez v6, :cond_58

    .line 78
    .line 79
    const-string v2, "DeviceDataSourcesHelper"

    .line 80
    .line 81
    const-string v3, "Encountered unrecognised record type"

    .line 82
    .line 83
    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    goto :goto_17

    .line 87
    :catchall_56
    move-exception v1

    .line 88
    goto :goto_81

    .line 89
    :cond_58
    const-string v6, "is_available"

    .line 90
    .line 91
    invoke-static {v0, v6}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getIntegerAndConvertToBoolean(Landroid/database/Cursor;Ljava/lang/String;)Z

    .line 92
    .line 93
    .line 94
    move-result v6

    .line 95
    const-string v7, "is_user_enabled"

    .line 96
    .line 97
    invoke-static {v0, v7}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getIntegerAndConvertToBoolean(Landroid/database/Cursor;Ljava/lang/String;)Z

    .line 98
    .line 99
    .line 100
    move-result v7

    .line 101
    const-string v8, "is_visible_by_default_in_matchmaking"

    .line 102
    .line 103
    invoke-static {v0, v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getIntegerAndConvertToBoolean(Landroid/database/Cursor;Ljava/lang/String;)Z

    .line 104
    .line 105
    .line 106
    move-result v8

    .line 107
    new-instance v9, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 108
    .line 109
    invoke-direct {v9, v5, v2, v3, v4}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;-><init>(IJLjava/lang/String;)V

    .line 110
    .line 111
    .line 112
    new-instance v2, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;

    .line 113
    .line 114
    invoke-direct {v2, v9, v6, v7, v8}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;-><init>(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;ZZZ)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v1, v9, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_77
    .catchall {:try_start_17 .. :try_end_77} :catchall_56

    .line 118
    .line 119
    .line 120
    goto :goto_17

    .line 121
    :cond_78
    :try_start_78
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_7f

    .line 122
    .line 123
    .line 124
    monitor-exit p0

    .line 125
    iput-object v1, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mDdpCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 126
    .line 127
    goto :goto_8e

    .line 128
    :catchall_7f
    move-exception v0

    .line 129
    goto :goto_8c

    .line 130
    :goto_81
    if-eqz v0, :cond_8b

    .line 131
    .line 132
    :try_start_83
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_87

    .line 133
    .line 134
    .line 135
    goto :goto_8b

    .line 136
    :catchall_87
    move-exception v0

    .line 137
    :try_start_88
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 138
    .line 139
    .line 140
    :cond_8b
    :goto_8b
    throw v1

    .line 141
    :goto_8c
    monitor-exit p0
    :try_end_8d
    .catchall {:try_start_88 .. :try_end_8d} :catchall_7f

    .line 142
    throw v0

    .line 143
    :cond_8e
    :goto_8e
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mDdpCache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 144
    .line 145
    return-object p0
.end method

.method public final getExistingAdvertisements(Ljava/lang/String;J)Ljava/util/List;
    .registers 5

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    new-instance v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda3;

    .line 14
    .line 15
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object p1, v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda3;->f$0:Ljava/lang/String;

    .line 19
    .line 20
    iput-wide p2, v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda3;->f$1:J

    .line 21
    .line 22
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 23
    .line 24
    .line 25
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    check-cast p0, Ljava/util/List;

    .line 38
    .line 39
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "device_data_sources_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final declared-synchronized insertOrUpdate(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)V
    .registers 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetkey(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 14
    .line 15
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 16
    .line 17
    const-string v2, "device_data_sources_table"

    .line 18
    .line 19
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getContentValues(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Landroid/content/ContentValues;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    sget-object v4, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 24
    .line 25
    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_38

    .line 33
    .line 34
    .line 35
    :try_start_22
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrReplaceOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_3a

    .line 39
    .line 40
    .line 41
    :try_start_28
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-static {p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->-$$Nest$fgetkey(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_36
    .catchall {:try_start_28 .. :try_end_36} :catchall_38

    .line 53
    .line 54
    .line 55
    monitor-exit p0

    .line 56
    return-void

    .line 57
    :catchall_38
    move-exception p1

    .line 58
    goto :goto_3f

    .line 59
    :catchall_3a
    move-exception p1

    .line 60
    :try_start_3b
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 61
    .line 62
    .line 63
    throw p1

    .line 64
    :goto_3f
    monitor-exit p0
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_38

    .line 65
    throw p1
.end method
