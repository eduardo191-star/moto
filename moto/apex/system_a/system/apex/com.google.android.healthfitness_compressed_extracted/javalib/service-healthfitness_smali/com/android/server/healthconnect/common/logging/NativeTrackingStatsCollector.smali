.class public final Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mContext:Landroid/content/Context;

.field public mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

.field public mNativeDataTypesActive:[I

.field public mNativeDataTypesDisabled:[I

.field public mNumberOfWrites:I

.field public mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

.field public mStepsReadersCount:I

.field public mStepsWritersCount:I

.field public mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

.field public mUser:Landroid/os/UserHandle;


# virtual methods
.method public final processStats()V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mUser:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mContext:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-static {v2, v1}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackagesHoldingHealthPermissions(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    const/4 v2, 0x1

    .line 23
    if-eqz v1, :cond_44

    .line 24
    .line 25
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 30
    .line 31
    iget-object v3, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 32
    .line 33
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 34
    .line 35
    iget-object v4, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mUser:Landroid/os/UserHandle;

    .line 36
    .line 37
    invoke-virtual {v3, v1, v4}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    const-string v3, "android.permission.health.READ_STEPS"

    .line 42
    .line 43
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    if-eqz v3, :cond_36

    .line 48
    .line 49
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsReadersCount:I

    .line 50
    .line 51
    add-int/2addr v1, v2

    .line 52
    iput v1, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsReadersCount:I

    .line 53
    .line 54
    goto :goto_11

    .line 55
    :cond_36
    const-string v3, "android.permission.health.WRITE_STEPS"

    .line 56
    .line 57
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-eqz v1, :cond_11

    .line 62
    .line 63
    iget v1, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsWritersCount:I

    .line 64
    .line 65
    add-int/2addr v1, v2

    .line 66
    iput v1, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mStepsWritersCount:I

    .line 67
    .line 68
    goto :goto_11

    .line 69
    :cond_44
    iget-object v0, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 70
    .line 71
    const-string v1, "android"

    .line 72
    .line 73
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 74
    .line 75
    .line 76
    move-result-wide v0

    .line 77
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 78
    .line 79
    const-string v4, "steps_record_table"

    .line 80
    .line 81
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    new-instance v5, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 85
    .line 86
    const-string v6, "application_info_table"

    .line 87
    .line 88
    const-string v7, "row_id"

    .line 89
    .line 90
    const-string v8, "app_info_id"

    .line 91
    .line 92
    invoke-direct {v5, v4, v6, v8, v7}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    const-string v4, "INNER"

    .line 96
    .line 97
    iput-object v4, v5, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 98
    .line 99
    iput-object v5, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 100
    .line 101
    new-instance v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 102
    .line 103
    sget-object v5, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 104
    .line 105
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 106
    .line 107
    .line 108
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-virtual {v4, v8, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 117
    .line 118
    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 120
    .line 121
    .line 122
    move-result-wide v0

    .line 123
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 124
    .line 125
    .line 126
    move-result-wide v5

    .line 127
    sub-long/2addr v0, v5

    .line 128
    const-string v5, "start_time"

    .line 129
    .line 130
    invoke-virtual {v4, v5, v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLaterThanTimeClause(Ljava/lang/String;J)V

    .line 131
    .line 132
    .line 133
    iput-object v4, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 134
    .line 135
    iget-object v0, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 136
    .line 137
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    invoke-static {v0, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    iput v0, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNumberOfWrites:I

    .line 146
    .line 147
    iget-object v0, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 148
    .line 149
    iget-boolean v1, v0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mSubscribed:Z

    .line 150
    .line 151
    if-eqz v1, :cond_9e

    .line 152
    .line 153
    filled-new-array {v2}, [I

    .line 154
    .line 155
    .line 156
    move-result-object v1

    .line 157
    iput-object v1, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNativeDataTypesActive:[I

    .line 158
    .line 159
    :cond_9e
    iget-object v0, v0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 160
    .line 161
    const-string v1, "TRACKING_PREF_1"

    .line 162
    .line 163
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    if-eqz v0, :cond_b4

    .line 168
    .line 169
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 170
    .line 171
    .line 172
    move-result v0

    .line 173
    if-nez v0, :cond_b4

    .line 174
    .line 175
    filled-new-array {v2}, [I

    .line 176
    .line 177
    .line 178
    move-result-object v0

    .line 179
    iput-object v0, p0, Lcom/android/server/healthconnect/common/logging/NativeTrackingStatsCollector;->mNativeDataTypesDisabled:[I

    .line 180
    .line 181
    :cond_b4
    return-void
.end method
