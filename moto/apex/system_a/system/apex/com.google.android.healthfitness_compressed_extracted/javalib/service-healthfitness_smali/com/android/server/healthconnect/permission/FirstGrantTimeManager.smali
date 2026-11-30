.class public final Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mContext:Landroid/content/Context;

.field public mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

.field public mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

.field public mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

.field public mRestoredAndValidatedUsers:Ljava/util/Set;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

.field public mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

.field public mUserManager:Landroid/os/UserManager;


# direct methods
.method public static collectSharedUserNameToUidsMappingForUser(Ljava/util/List;)Ljava/util/Map;
    .registers 5

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_3d

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 21
    .line 22
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    .line 23
    .line 24
    if-eqz v2, :cond_9

    .line 25
    .line 26
    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    if-nez v2, :cond_29

    .line 31
    .line 32
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    .line 33
    .line 34
    new-instance v3, Landroid/util/ArraySet;

    .line 35
    .line 36
    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    :cond_29
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    check-cast v2, Ljava/util/Set;

    .line 49
    .line 50
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 51
    .line 52
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 53
    .line 54
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    goto :goto_9

    .line 62
    :cond_3d
    return-object v0
.end method


# virtual methods
.method public final getGrantTimeReadLocked(Ljava/lang/Integer;)Ljava/util/Optional;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 8
    .line 9
    .line 10
    :try_start_9
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 11
    .line 12
    iget-object v0, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 13
    .line 14
    check-cast v0, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    check-cast p1, Ljava/time/Instant;

    .line 21
    .line 22
    if-nez p1, :cond_1c

    .line 23
    .line 24
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    goto :goto_20

    .line 29
    :cond_1c
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 30
    .line 31
    .line 32
    move-result-object p1
    :try_end_20
    .catchall {:try_start_9 .. :try_end_20} :catchall_2a

    .line 33
    :goto_20
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 40
    .line 41
    .line 42
    return-object p1

    .line 43
    :catchall_2a
    move-exception p1

    .line 44
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 51
    .line 52
    .line 53
    throw p1
.end method

.method public final getGrantTimeStateForUser(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;
    .registers 10

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->initAndValidateUserStateIfNeedLocked(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    new-instance v0, Landroid/util/ArrayMap;

    .line 10
    .line 11
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v1, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 17
    .line 18
    .line 19
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 20
    .line 21
    check-cast v2, Landroid/util/ArrayMap;

    .line 22
    .line 23
    invoke-virtual {v2}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    :cond_1e
    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    if-eqz v3, :cond_6b

    .line 36
    .line 37
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    check-cast v3, Ljava/util/Map$Entry;

    .line 42
    .line 43
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    check-cast v4, Ljava/lang/Integer;

    .line 48
    .line 49
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    check-cast v3, Ljava/time/Instant;

    .line 54
    .line 55
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 56
    .line 57
    .line 58
    move-result v5

    .line 59
    invoke-static {v5}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 60
    .line 61
    .line 62
    move-result-object v5

    .line 63
    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v5

    .line 67
    if-nez v5, :cond_45

    .line 68
    .line 69
    goto :goto_1e

    .line 70
    :cond_45
    iget-object v5, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->this$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 71
    .line 72
    iget-object v6, v5, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 73
    .line 74
    iget-object v5, v5, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 75
    .line 76
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 77
    .line 78
    .line 79
    move-result v4

    .line 80
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    .line 82
    .line 83
    invoke-static {v5, p1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageManagerAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    .line 84
    .line 85
    .line 86
    move-result-object v5

    .line 87
    invoke-virtual {v5, v4}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    const/4 v5, 0x0

    .line 92
    if-eqz v4, :cond_5e

    .line 93
    .line 94
    goto :goto_60

    .line 95
    :cond_5e
    new-array v4, v5, [Ljava/lang/String;

    .line 96
    .line 97
    :goto_60
    array-length v6, v4

    .line 98
    :goto_61
    if-ge v5, v6, :cond_1e

    .line 99
    .line 100
    aget-object v7, v4, v5

    .line 101
    .line 102
    invoke-virtual {v1, v7, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    add-int/lit8 v5, v5, 0x1

    .line 106
    .line 107
    goto :goto_61

    .line 108
    :cond_6b
    new-instance p0, Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 109
    .line 110
    const/4 p1, 0x1

    .line 111
    invoke-direct {p0, v1, v0, p1}, Lcom/android/server/healthconnect/permission/UserGrantTimeState;-><init>(Ljava/util/Map;Ljava/util/Map;I)V

    .line 112
    .line 113
    .line 114
    return-object p0
.end method

.method public final initAndValidateUserStateIfNeedLocked(Landroid/os/UserHandle;)V
    .registers 7

    .line 1
    const-string v0, "HealthFirstGrantTimeMan"

    .line 2
    .line 3
    const-string v1, "State for user: "

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUserManager:Landroid/os/UserManager;

    .line 6
    .line 7
    invoke-virtual {v2, p1}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-nez v2, :cond_d

    .line 12
    .line 13
    goto :goto_31

    .line 14
    :cond_d
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 15
    .line 16
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 21
    .line 22
    .line 23
    :try_start_16
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mRestoredAndValidatedUsers:Ljava/util/Set;

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    check-cast v2, Landroid/util/ArraySet;

    .line 34
    .line 35
    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v2
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_ca

    .line 39
    iget-object v3, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 40
    .line 41
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 46
    .line 47
    .line 48
    if-eqz v2, :cond_32

    .line 49
    .line 50
    :goto_31
    return-void

    .line 51
    :cond_32
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 52
    .line 53
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 58
    .line 59
    .line 60
    :try_start_3b
    new-instance v2, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string v1, " has not been restored and validated."

    .line 73
    .line 74
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_53
    .catchall {:try_start_3b .. :try_end_53} :catchall_bf

    .line 82
    .line 83
    .line 84
    :try_start_53
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 85
    .line 86
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    const-string v2, "health-permissions-first-grant-times.xml"

    .line 90
    .line 91
    new-instance v3, Ljava/io/File;

    .line 92
    .line 93
    iget-object v1, v1, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 94
    .line 95
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 96
    .line 97
    .line 98
    move-result v4

    .line 99
    invoke-static {v1, v4}, Lcom/android/server/healthconnect/utils/FilesUtil;->getDataSystemCeHCDirectoryForUser(Ljava/io/File;I)Ljava/io/File;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-static {v3}, Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;->parseGrantTime(Ljava/io/File;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    if-nez v1, :cond_8c

    .line 111
    .line 112
    new-instance v1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 113
    .line 114
    invoke-direct {v1}, Lcom/android/server/healthconnect/permission/UserGrantTimeState;-><init>()V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_74} :catch_75
    .catchall {:try_start_53 .. :try_end_74} :catchall_bf

    .line 115
    .line 116
    .line 117
    goto :goto_8c

    .line 118
    :catch_75
    move-exception v1

    .line 119
    :try_start_76
    new-instance v2, Ljava/lang/StringBuilder;

    .line 120
    .line 121
    const-string v3, "Error while reading from datastore: "

    .line 122
    .line 123
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    new-instance v1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 137
    .line 138
    invoke-direct {v1}, Lcom/android/server/healthconnect/permission/UserGrantTimeState;-><init>()V

    .line 139
    .line 140
    .line 141
    :cond_8c
    :goto_8c
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 142
    .line 143
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 144
    .line 145
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    .line 147
    .line 148
    invoke-static {v2, p1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackagesHoldingHealthPermissions(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/util/List;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    invoke-virtual {p0, v1, v0, p1}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->validateAndCorrectRecordedStateForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Ljava/util/List;Landroid/os/UserHandle;)V

    .line 156
    .line 157
    .line 158
    invoke-static {v0}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->collectSharedUserNameToUidsMappingForUser(Ljava/util/List;)Ljava/util/Map;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 163
    .line 164
    invoke-virtual {v2, v1, v0, p1}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->populateFromUserGrantTimeState(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Ljava/util/Map;Landroid/os/UserHandle;)V

    .line 165
    .line 166
    .line 167
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mRestoredAndValidatedUsers:Ljava/util/Set;

    .line 168
    .line 169
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 170
    .line 171
    .line 172
    move-result p1

    .line 173
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    check-cast v0, Landroid/util/ArraySet;

    .line 178
    .line 179
    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_b5
    .catchall {:try_start_76 .. :try_end_b5} :catchall_bf

    .line 180
    .line 181
    .line 182
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 183
    .line 184
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 185
    .line 186
    .line 187
    move-result-object p0

    .line 188
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 189
    .line 190
    .line 191
    return-void

    .line 192
    :catchall_bf
    move-exception p1

    .line 193
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 194
    .line 195
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 196
    .line 197
    .line 198
    move-result-object p0

    .line 199
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 200
    .line 201
    .line 202
    throw p1

    .line 203
    :catchall_ca
    move-exception p1

    .line 204
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 205
    .line 206
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 207
    .line 208
    .line 209
    move-result-object p0

    .line 210
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 211
    .line 212
    .line 213
    throw p1
.end method

.method public final setFirstGrantTime(Ljava/lang/String;Ljava/time/Instant;Landroid/os/UserHandle;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-static {p1, p3, v2}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageUid(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    if-eqz v1, :cond_44

    .line 15
    .line 16
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->initAndValidateUserStateIfNeedLocked(Landroid/os/UserHandle;)V

    .line 17
    .line 18
    .line 19
    iget-object p1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 26
    .line 27
    .line 28
    :try_start_1b
    iget-object p1, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 29
    .line 30
    check-cast p1, Landroid/util/ArrayMap;

    .line 31
    .line 32
    invoke-virtual {p1, v1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    check-cast p1, Ljava/time/Instant;

    .line 37
    .line 38
    iget-object p1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 39
    .line 40
    invoke-virtual {v0, p3}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->extractUserGrantTimeStateUseSharedNames(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 41
    .line 42
    .line 43
    move-result-object p2

    .line 44
    const/4 v0, 0x0

    .line 45
    invoke-virtual {p1, p2, p3, v0}, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_39

    .line 46
    .line 47
    .line 48
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 49
    .line 50
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :catchall_39
    move-exception p1

    .line 59
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 66
    .line 67
    .line 68
    throw p1

    .line 69
    :cond_44
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 70
    .line 71
    invoke-virtual {p3}, Landroid/os/UserHandle;->getIdentifier()I

    .line 72
    .line 73
    .line 74
    move-result p2

    .line 75
    new-instance p3, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    const-string v0, "Package name "

    .line 78
    .line 79
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    const-string p1, " of user "

    .line 86
    .line 87
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    const-string p1, " not found."

    .line 94
    .line 95
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw p0
.end method

.method public final tryUpdateGrantTimeFromStagedDataLocked(Landroid/os/UserHandle;Ljava/lang/Integer;)Z
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 6
    .line 7
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    new-instance v3, Ljava/io/File;

    .line 11
    .line 12
    iget-object v4, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 15
    .line 16
    .line 17
    move-result v5

    .line 18
    invoke-static {v4, v5}, Lcom/android/server/healthconnect/utils/FilesUtil;->getDataSystemCeHCDirectoryForUser(Ljava/io/File;I)Ljava/io/File;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    const-string v5, "staged-health-permissions-first-grant-times.xml"

    .line 23
    .line 24
    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-static {v3}, Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;->parseGrantTime(Ljava/io/File;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    const/4 v4, 0x0

    .line 32
    if-nez v3, :cond_22

    .line 33
    .line 34
    goto :goto_4f

    .line 35
    :cond_22
    iget-object v5, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 36
    .line 37
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    invoke-static {v5, p1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageManagerAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {v1, v6}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    if-eqz v1, :cond_36

    .line 53
    .line 54
    goto :goto_38

    .line 55
    :cond_36
    new-array v1, v4, [Ljava/lang/String;

    .line 56
    .line 57
    :goto_38
    array-length v5, v1

    .line 58
    const/4 v6, 0x0

    .line 59
    move v7, v4

    .line 60
    :goto_3b
    if-ge v7, v5, :cond_4d

    .line 61
    .line 62
    aget-object v6, v1, v7

    .line 63
    .line 64
    iget-object v8, v3, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mPackagePermissions:Ljava/util/Map;

    .line 65
    .line 66
    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    check-cast v6, Ljava/time/Instant;

    .line 71
    .line 72
    if-eqz v6, :cond_4a

    .line 73
    .line 74
    goto :goto_4d

    .line 75
    :cond_4a
    add-int/lit8 v7, v7, 0x1

    .line 76
    .line 77
    goto :goto_3b

    .line 78
    :cond_4d
    :goto_4d
    if-nez v6, :cond_50

    .line 79
    .line 80
    :goto_4f
    return v4

    .line 81
    :cond_50
    iget-object v1, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 82
    .line 83
    check-cast v1, Landroid/util/ArrayMap;

    .line 84
    .line 85
    invoke-virtual {v1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Ljava/time/Instant;

    .line 90
    .line 91
    if-nez v1, :cond_61

    .line 92
    .line 93
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    goto :goto_65

    .line 98
    :cond_61
    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    :goto_65
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    .line 103
    .line 104
    .line 105
    move-result v5

    .line 106
    if-eqz v5, :cond_8b

    .line 107
    .line 108
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    check-cast v1, Ljava/time/Instant;

    .line 113
    .line 114
    invoke-virtual {v1, v6}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    if-eqz v1, :cond_8b

    .line 119
    .line 120
    new-instance p0, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    const-string p1, "Backup grant time is later than currently stored grant time, skip restoring grant time for uid "

    .line 123
    .line 124
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    const-string p1, "HealthFirstGrantTimeMan"

    .line 135
    .line 136
    invoke-static {p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    .line 138
    .line 139
    return v4

    .line 140
    :cond_8b
    iget-object v0, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 141
    .line 142
    check-cast v0, Landroid/util/ArrayMap;

    .line 143
    .line 144
    invoke-virtual {v0, p2, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    check-cast v0, Ljava/time/Instant;

    .line 149
    .line 150
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 151
    .line 152
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 153
    .line 154
    .line 155
    move-result p2

    .line 156
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageManagerAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    invoke-virtual {p0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    if-eqz p0, :cond_a6

    .line 165
    .line 166
    goto :goto_a8

    .line 167
    :cond_a6
    new-array p0, v4, [Ljava/lang/String;

    .line 168
    .line 169
    :goto_a8
    array-length p2, p0

    .line 170
    :goto_a9
    if-ge v4, p2, :cond_b5

    .line 171
    .line 172
    aget-object v0, p0, v4

    .line 173
    .line 174
    iget-object v1, v3, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mPackagePermissions:Ljava/util/Map;

    .line 175
    .line 176
    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    add-int/lit8 v4, v4, 0x1

    .line 180
    .line 181
    goto :goto_a9

    .line 182
    :cond_b5
    const/4 p0, 0x1

    .line 183
    invoke-virtual {v2, v3, p1, p0}, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V

    .line 184
    .line 185
    .line 186
    return p0
.end method

.method public final updateFirstGrantTimesFromPermissionState(ILandroid/os/UserHandle;[Ljava/lang/String;)V
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 6
    .line 7
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->initAndValidateUserStateIfNeedLocked(Landroid/os/UserHandle;)V

    .line 8
    .line 9
    .line 10
    iget-object v3, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 11
    .line 12
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 17
    .line 18
    .line 19
    :try_start_12
    iget-object v3, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 20
    .line 21
    iget-object v4, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 22
    .line 23
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    array-length v3, p3

    .line 27
    const/4 v5, 0x0

    .line 28
    move v6, v5

    .line 29
    :goto_1c
    const/4 v7, 0x1

    .line 30
    if-ge v6, v3, :cond_32

    .line 31
    .line 32
    aget-object v8, p3, v6

    .line 33
    .line 34
    invoke-static {v8, p2, v4}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoWithPermissionsAsUser(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 35
    .line 36
    .line 37
    move-result-object v8

    .line 38
    if-eqz v8, :cond_2f

    .line 39
    .line 40
    invoke-static {v4, v8}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->anyRequestedHealthPermissionGranted(Landroid/content/Context;Landroid/content/pm/PackageInfo;)Z

    .line 41
    .line 42
    .line 43
    move-result v8

    .line 44
    if-eqz v8, :cond_2f

    .line 45
    .line 46
    move v3, v7

    .line 47
    goto :goto_33

    .line 48
    :cond_2f
    add-int/lit8 v6, v6, 0x1

    .line 49
    .line 50
    goto :goto_1c

    .line 51
    :cond_32
    move v3, v5

    .line 52
    :goto_33
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->getGrantTimeReadLocked(Ljava/lang/Integer;)Ljava/util/Optional;

    .line 57
    .line 58
    .line 59
    move-result-object v4

    .line 60
    invoke-virtual {v4}, Ljava/util/Optional;->isPresent()Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    const/4 v6, 0x3

    .line 65
    if-eq v4, v3, :cond_94

    .line 66
    .line 67
    if-eqz v4, :cond_6e

    .line 68
    .line 69
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    iget-object v3, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 74
    .line 75
    check-cast v3, Landroid/util/ArrayMap;

    .line 76
    .line 77
    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    check-cast p1, Ljava/time/Instant;

    .line 82
    .line 83
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    if-ne p1, v6, :cond_59

    .line 88
    .line 89
    goto :goto_5a

    .line 90
    :cond_59
    move v7, v5

    .line 91
    :goto_5a
    if-nez v7, :cond_8a

    .line 92
    .line 93
    new-instance p1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda1;

    .line 94
    .line 95
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 96
    .line 97
    .line 98
    iput-object p0, p1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 99
    .line 100
    iput-object p3, p1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda1;->f$1:[Ljava/lang/String;

    .line 101
    .line 102
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 106
    .line 107
    .line 108
    goto :goto_8a

    .line 109
    :catchall_6c
    move-exception p1

    .line 110
    goto :goto_b8

    .line 111
    :cond_6e
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 112
    .line 113
    .line 114
    move-result-object p3

    .line 115
    invoke-virtual {p0, p2, p3}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->tryUpdateGrantTimeFromStagedDataLocked(Landroid/os/UserHandle;Ljava/lang/Integer;)Z

    .line 116
    .line 117
    .line 118
    move-result p3

    .line 119
    if-nez p3, :cond_8a

    .line 120
    .line 121
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 126
    .line 127
    .line 128
    move-result-object p3

    .line 129
    iget-object v0, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 130
    .line 131
    check-cast v0, Landroid/util/ArrayMap;

    .line 132
    .line 133
    invoke-virtual {v0, p1, p3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    check-cast p1, Ljava/time/Instant;

    .line 138
    .line 139
    :cond_8a
    :goto_8a
    invoke-virtual {v2, p2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->extractUserGrantTimeStateUseSharedNames(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    iget-object p3, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 144
    .line 145
    invoke-virtual {p3, p1, p2, v5}, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V

    .line 146
    .line 147
    .line 148
    goto :goto_ae

    .line 149
    :cond_94
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 150
    .line 151
    .line 152
    move-result p1

    .line 153
    if-ne p1, v6, :cond_9b

    .line 154
    .line 155
    move v5, v7

    .line 156
    :cond_9b
    if-nez v5, :cond_ae

    .line 157
    .line 158
    new-instance p1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;

    .line 159
    .line 160
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 161
    .line 162
    .line 163
    iput-object p0, p1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 164
    .line 165
    iput-object p3, p1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;->f$1:[Ljava/lang/String;

    .line 166
    .line 167
    iput-object p2, p1, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda2;->f$2:Landroid/os/UserHandle;

    .line 168
    .line 169
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V
    :try_end_ae
    .catchall {:try_start_12 .. :try_end_ae} :catchall_6c

    .line 173
    .line 174
    .line 175
    :cond_ae
    :goto_ae
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 176
    .line 177
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 178
    .line 179
    .line 180
    move-result-object p0

    .line 181
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 182
    .line 183
    .line 184
    return-void

    .line 185
    :goto_b8
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 186
    .line 187
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 188
    .line 189
    .line 190
    move-result-object p0

    .line 191
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 192
    .line 193
    .line 194
    throw p1
.end method

.method public final updateFirstGrantTimesFromPermissionState(Landroid/os/UserHandle;IZ)V
    .registers 11

    .line 195
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 196
    :cond_9
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    iget-object v1, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 197
    invoke-static {v1, p1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageManagerAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 198
    const-string v1, "HealthFirstGrantTimeMan"

    if-nez v0, :cond_2e

    .line 199
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "onPermissionsChanged: no known packages for UID: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 200
    :cond_2e
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_31
    if-ge v4, v2, :cond_6f

    aget-object v5, v0, v4

    .line 201
    iget-object v6, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    invoke-virtual {v6, v5, p1}, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->supportsPermissionUsageIntent(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v5

    if-eqz v5, :cond_6c

    if-eqz p3, :cond_43

    .line 202
    invoke-virtual {p0, p2, p1, v0}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->updateFirstGrantTimesFromPermissionState(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    return-void

    .line 203
    :cond_43
    :try_start_43
    iget-object p3, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    new-instance v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object p0, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    iput p2, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$1:I

    iput-object p1, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    iput-object v0, v2, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$$ExternalSyntheticLambda0;->f$3:[Ljava/lang/String;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {p3, v2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V
    :try_end_58
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_43 .. :try_end_58} :catch_59

    return-void

    :catch_59
    move-exception p0

    .line 204
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Can\'t queue internal task in #onPermissionsChanged for uid="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_6c
    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    .line 205
    :cond_6f
    aget-object p0, v0, v3

    return-void
.end method

.method public final updateGrantTimesWithStagedDataLocked(Landroid/os/UserHandle;)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 4
    .line 5
    check-cast v1, Landroid/util/ArrayMap;

    .line 6
    .line 7
    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    const/4 v2, 0x0

    .line 16
    move v3, v2

    .line 17
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    if-eqz v4, :cond_31

    .line 22
    .line 23
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    check-cast v4, Ljava/lang/Integer;

    .line 28
    .line 29
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 30
    .line 31
    .line 32
    move-result v5

    .line 33
    invoke-static {v5}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v5

    .line 37
    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    if-nez v5, :cond_2b

    .line 42
    .line 43
    goto :goto_10

    .line 44
    :cond_2b
    invoke-virtual {p0, p1, v4}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->tryUpdateGrantTimeFromStagedDataLocked(Landroid/os/UserHandle;Ljava/lang/Integer;)Z

    .line 45
    .line 46
    .line 47
    move-result v4

    .line 48
    or-int/2addr v3, v4

    .line 49
    goto :goto_10

    .line 50
    :cond_31
    if-eqz v3, :cond_3c

    .line 51
    .line 52
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 53
    .line 54
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->extractUserGrantTimeStateUseSharedNames(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-virtual {p0, v0, p1, v2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V

    .line 59
    .line 60
    .line 61
    :cond_3c
    return-void
.end method

.method public final validateAndCorrectRecordedStateForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Ljava/util/List;Landroid/os/UserHandle;)V
    .registers 14

    .line 1
    new-instance v0, Landroid/util/ArraySet;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Landroid/util/ArraySet;

    .line 7
    .line 8
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-static {p3}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    const/4 v2, 0x0

    .line 19
    move v3, v2

    .line 20
    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    const/4 v5, 0x1

    .line 25
    const-string v6, "HealthFirstGrantTimeMan"

    .line 26
    .line 27
    if-eqz v4, :cond_93

    .line 28
    .line 29
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    check-cast v4, Landroid/content/pm/PackageInfo;

    .line 34
    .line 35
    iget-object v7, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 36
    .line 37
    iget-object v8, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {v7, v8, p3}, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->supportsPermissionUsageIntent(Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 40
    .line 41
    .line 42
    move-result v7

    .line 43
    if-nez v7, :cond_2d

    .line 44
    .line 45
    goto :goto_13

    .line 46
    :cond_2d
    iget-object v7, v4, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    .line 47
    .line 48
    if-nez v7, :cond_63

    .line 49
    .line 50
    iget-object v7, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 51
    .line 52
    iget-object v8, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mPackagePermissions:Ljava/util/Map;

    .line 53
    .line 54
    invoke-interface {v8, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v8

    .line 58
    if-nez v8, :cond_5b

    .line 59
    .line 60
    new-instance v8, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v9, "No recorded grant time for package:"

    .line 63
    .line 64
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string v9, ". Assigning current time as the first grant time."

    .line 71
    .line 72
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v8

    .line 79
    invoke-static {v6, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 83
    .line 84
    .line 85
    move-result-object v6

    .line 86
    iget-object v8, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mPackagePermissions:Ljava/util/Map;

    .line 87
    .line 88
    invoke-interface {v8, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    goto :goto_5c

    .line 92
    :cond_5b
    move v5, v2

    .line 93
    :goto_5c
    or-int/2addr v3, v5

    .line 94
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 95
    .line 96
    invoke-virtual {v0, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    goto :goto_13

    .line 100
    :cond_63
    iget-object v8, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mSharedUserPermissions:Ljava/util/Map;

    .line 101
    .line 102
    invoke-interface {v8, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v8

    .line 106
    if-nez v8, :cond_8b

    .line 107
    .line 108
    new-instance v8, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    const-string v9, "No recorded grant time for shared user:"

    .line 111
    .line 112
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    const-string v9, ". Assigning current time as first grant time."

    .line 119
    .line 120
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v8

    .line 127
    invoke-static {v6, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    .line 129
    .line 130
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 131
    .line 132
    .line 133
    move-result-object v6

    .line 134
    iget-object v8, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mSharedUserPermissions:Ljava/util/Map;

    .line 135
    .line 136
    invoke-interface {v8, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    goto :goto_8c

    .line 140
    :cond_8b
    move v5, v2

    .line 141
    :goto_8c
    or-int/2addr v3, v5

    .line 142
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->sharedUserId:Ljava/lang/String;

    .line 143
    .line 144
    invoke-virtual {v1, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    goto :goto_13

    .line 148
    :cond_93
    new-instance p2, Landroid/util/ArraySet;

    .line 149
    .line 150
    iget-object v4, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mPackagePermissions:Ljava/util/Map;

    .line 151
    .line 152
    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    invoke-direct {p2, v4}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {p2, v0}, Landroid/util/ArraySet;->removeAll(Ljava/util/Collection;)Z

    .line 160
    .line 161
    .line 162
    invoke-virtual {p2}, Landroid/util/ArraySet;->isEmpty()Z

    .line 163
    .line 164
    .line 165
    move-result v0

    .line 166
    const-string v4, " have recorded  grant times, but not installed or hold health permissions anymore. Removing them from the grant time state."

    .line 167
    .line 168
    if-nez v0, :cond_c8

    .line 169
    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    .line 171
    .line 172
    const-string v7, "Packages "

    .line 173
    .line 174
    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v0

    .line 187
    invoke-static {v6, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    .line 189
    .line 190
    iget-object v0, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mPackagePermissions:Ljava/util/Map;

    .line 191
    .line 192
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    invoke-interface {v0, p2}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 197
    .line 198
    .line 199
    move p2, v5

    .line 200
    goto :goto_c9

    .line 201
    :cond_c8
    move p2, v2

    .line 202
    :goto_c9
    or-int/2addr p2, v3

    .line 203
    new-instance v0, Landroid/util/ArraySet;

    .line 204
    .line 205
    iget-object v3, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mSharedUserPermissions:Ljava/util/Map;

    .line 206
    .line 207
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 208
    .line 209
    .line 210
    move-result-object v3

    .line 211
    invoke-direct {v0, v3}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->removeAll(Ljava/util/Collection;)Z

    .line 215
    .line 216
    .line 217
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 218
    .line 219
    .line 220
    move-result v1

    .line 221
    if-nez v1, :cond_fc

    .line 222
    .line 223
    new-instance v1, Ljava/lang/StringBuilder;

    .line 224
    .line 225
    const-string v3, "Shared users "

    .line 226
    .line 227
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 231
    .line 232
    .line 233
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v1

    .line 240
    invoke-static {v6, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    .line 242
    .line 243
    iget-object v1, p1, Lcom/android/server/healthconnect/permission/UserGrantTimeState;->mSharedUserPermissions:Ljava/util/Map;

    .line 244
    .line 245
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    invoke-interface {v1, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 250
    .line 251
    .line 252
    goto :goto_fd

    .line 253
    :cond_fc
    move v5, v2

    .line 254
    :goto_fd
    or-int/2addr p2, v5

    .line 255
    if-eqz p2, :cond_108

    .line 256
    .line 257
    invoke-static {p3}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 261
    .line 262
    invoke-virtual {p0, p1, p3, v2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V

    .line 263
    .line 264
    .line 265
    :cond_108
    return-void
.end method
