.class public final Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

.field public mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

.field public mContext:Landroid/content/Context;


# direct methods
.method public static getPackageIdentifiers(Ljava/util/Map;Ljava/util/Map;)Landroid/util/Pair;
    .registers 11

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    check-cast p0, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    :cond_14
    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_97

    .line 26
    .line 27
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Ljava/util/Map$Entry;

    .line 32
    .line 33
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 38
    .line 39
    invoke-static {v3}, Lcom/android/server/appsearch/appsindexer/AppsUtil;->getCertificate(Landroid/content/pm/PackageInfo;)[B

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    if-nez v4, :cond_42

    .line 44
    .line 45
    new-instance v2, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    const-string v4, "Certificate not found for package: "

    .line 48
    .line 49
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 53
    .line 54
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    const-string v3, "AppSearchAppIndxrImpl"

    .line 62
    .line 63
    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .line 65
    .line 66
    goto :goto_14

    .line 67
    :cond_42
    new-instance v5, Landroid/app/appsearch/PackageIdentifier;

    .line 68
    .line 69
    iget-object v6, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 70
    .line 71
    invoke-direct {v5, v6, v4}, Landroid/app/appsearch/PackageIdentifier;-><init>(Ljava/lang/String;[B)V

    .line 72
    .line 73
    .line 74
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 78
    .line 79
    move-object v6, p1

    .line 80
    check-cast v6, Landroid/util/ArrayMap;

    .line 81
    .line 82
    invoke-virtual {v6, v4}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v4

    .line 86
    const/4 v7, 0x0

    .line 87
    const/4 v8, 0x1

    .line 88
    if-eqz v4, :cond_69

    .line 89
    .line 90
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 91
    .line 92
    invoke-virtual {v6, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    check-cast v3, Ljava/util/Map;

    .line 97
    .line 98
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    .line 99
    .line 100
    .line 101
    move-result v3

    .line 102
    if-eqz v3, :cond_69

    .line 103
    .line 104
    move v3, v8

    .line 105
    goto :goto_6a

    .line 106
    :cond_69
    move v3, v7

    .line 107
    :goto_6a
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    check-cast v4, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    .line 112
    .line 113
    iget-object v4, v4, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionServiceInfo:Landroid/content/pm/ResolveInfo;

    .line 114
    .line 115
    if-eqz v4, :cond_76

    .line 116
    .line 117
    move v4, v8

    .line 118
    goto :goto_77

    .line 119
    :cond_76
    move v4, v7

    .line 120
    :goto_77
    sget-boolean v6, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->isCached:Z

    .line 121
    .line 122
    if-nez v6, :cond_7e

    .line 123
    .line 124
    invoke-static {}, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->init()V

    .line 125
    .line 126
    .line 127
    :cond_7e
    sget-boolean v6, Lcom/android/server/appsearch/appfunctions/flags/FeatureFlagsImpl;->enableDynamicAppFunctions:Z

    .line 128
    .line 129
    if-eqz v6, :cond_8e

    .line 130
    .line 131
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v2

    .line 135
    check-cast v2, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    .line 136
    .line 137
    iget-object v2, v2, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionPropertyConfig:Landroid/content/pm/PackageManager$Property;

    .line 138
    .line 139
    if-eqz v2, :cond_8d

    .line 140
    .line 141
    move v7, v8

    .line 142
    :cond_8d
    or-int/2addr v4, v7

    .line 143
    :cond_8e
    if-eqz v4, :cond_14

    .line 144
    .line 145
    if-nez v3, :cond_14

    .line 146
    .line 147
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    goto/16 :goto_14

    .line 151
    .line 152
    :cond_97
    new-instance p0, Landroid/util/Pair;

    .line 153
    .line 154
    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 155
    .line 156
    .line 157
    return-object p0
.end method


# virtual methods
.method public final close()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public doUpdateIncrementalPut(Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;Z)V
    .registers 42
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/appsearch/exceptions/AppSearchException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 1
    const-string v4, ""

    const-string v5, " (Full)"

    const-string v6, "Apps Indexer Update [%d]: Cause - Incremental %s,\nAPPS\n\tAdded - [%s],\n\tUpdated - [%s],\n\tDeleted - [%s]\nFUNCTIONS\n\tAdded - [%s],\n\tUpdated - [%s],\n\tDeleted - [%s]"

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 5
    iget-object v0, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 6
    invoke-virtual {v0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->getAppsLastUpdatedTimeAndAppFunctionServiceEnabledFromAppSearch()Ljava/util/Map;

    move-result-object v0

    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long/2addr v11, v9

    iput-wide v11, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mAppSearchGetLatencyMillis:J

    .line 8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 9
    iget-object v11, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    .line 10
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const v12, 0x8000080

    .line 11
    invoke-virtual {v11, v12}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v12

    .line 12
    new-instance v13, Landroid/content/Intent;

    const-string v14, "android.intent.action.MAIN"

    const/4 v15, 0x0

    invoke-direct {v13, v14, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 13
    const-string v14, "android.intent.category.LAUNCHER"

    invoke-virtual {v13, v14}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 14
    invoke-virtual {v13, v15}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v14, 0x0

    .line 15
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 16
    invoke-virtual {v11, v13, v14}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v13

    .line 17
    new-instance v14, Landroid/util/ArrayMap;

    invoke-direct {v14}, Landroid/util/ArrayMap;-><init>()V

    move-object/from16 v17, v0

    move-object/from16 v18, v4

    const/4 v0, 0x0

    .line 18
    :goto_5e
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_7c

    .line 19
    invoke-interface {v13, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    move/from16 v19, v0

    .line 20
    iget-object v0, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 21
    invoke-virtual {v14, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v20

    if-nez v20, :cond_79

    .line 22
    invoke-virtual {v14, v0, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_79
    add-int/lit8 v0, v19, 0x1

    goto :goto_5e

    .line 23
    :cond_7c
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.app.appfunctions.AppFunctionService"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 24
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    const/4 v13, 0x0

    .line 25
    invoke-virtual {v11, v0, v13}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    move-object/from16 v19, v5

    const/4 v13, 0x0

    .line 26
    :goto_90
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v13, v5, :cond_aa

    .line 27
    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    move-object/from16 v20, v0

    .line 28
    iget-object v0, v5, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v0, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, v20

    goto :goto_90

    .line 29
    :cond_aa
    new-instance v5, Landroid/util/ArrayMap;

    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    const/4 v0, 0x0

    .line 30
    :goto_b0
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    move-wide/from16 v20, v9

    const-string v9, "android.app.appfunctions.v2"

    if-ge v0, v13, :cond_118

    .line 31
    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/PackageInfo;

    .line 32
    iget-object v13, v10, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 33
    invoke-virtual {v14, v13}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/content/pm/ResolveInfo;

    move/from16 v22, v0

    if-eqz v13, :cond_d0

    move-object v0, v13

    :goto_cd
    move-object/from16 v23, v12

    goto :goto_d2

    :cond_d0
    const/4 v0, 0x0

    goto :goto_cd

    .line 34
    :goto_d2
    iget-object v12, v10, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 35
    invoke-virtual {v4, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/ResolveInfo;

    move-object/from16 v24, v4

    if-eqz v12, :cond_e2

    move-object v4, v12

    move-object/from16 v25, v4

    goto :goto_e5

    :cond_e2
    move-object/from16 v25, v12

    const/4 v4, 0x0

    .line 36
    :goto_e5
    iget-object v12, v10, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 37
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->isAppLevelAppFunctionsEnabled()Z

    move-result v26

    if-eqz v26, :cond_f2

    .line 38
    invoke-static {v11, v9, v12}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->getProperty(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/PackageManager$Property;

    move-result-object v9

    goto :goto_f3

    :cond_f2
    const/4 v9, 0x0

    :goto_f3
    if-eqz v9, :cond_f7

    move-object v12, v9

    goto :goto_f8

    :cond_f7
    const/4 v12, 0x0

    :goto_f8
    if-nez v13, :cond_fe

    if-nez v25, :cond_fe

    if-eqz v9, :cond_10f

    .line 39
    :cond_fe
    new-instance v9, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    .line 40
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object v4, v9, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionServiceInfo:Landroid/content/pm/ResolveInfo;

    .line 42
    iput-object v0, v9, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mLaunchActivityResolveInfo:Landroid/content/pm/ResolveInfo;

    .line 43
    iput-object v12, v9, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionPropertyConfig:Landroid/content/pm/PackageManager$Property;

    .line 44
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 45
    invoke-virtual {v5, v10, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10f
    add-int/lit8 v0, v22, 0x1

    move-wide/from16 v9, v20

    move-object/from16 v12, v23

    move-object/from16 v4, v24

    goto :goto_b0

    .line 46
    :cond_118
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    sub-long v12, v12, v20

    iput-wide v12, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mPackageManagerLatencyMillis:J

    .line 47
    iget-wide v12, v2, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastAppUpdateTimestampMillis:J

    .line 48
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 49
    new-instance v10, Landroid/util/ArrayMap;

    invoke-direct {v10}, Landroid/util/ArrayMap;-><init>()V

    .line 50
    new-instance v14, Landroid/util/ArraySet;

    invoke-direct {v14}, Landroid/util/ArraySet;-><init>()V

    .line 51
    invoke-virtual {v5}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_139
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    move-object/from16 v21, v6

    const-string v6, "updatedTimestamp"

    move-wide/from16 v22, v7

    if-eqz v20, :cond_206

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 52
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v20

    const/16 v24, 0x1

    move-object/from16 v7, v20

    check-cast v7, Landroid/content/pm/PackageInfo;

    .line 53
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v25, v0

    move-object/from16 v0, v20

    check-cast v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    .line 54
    iget-object v0, v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionServiceInfo:Landroid/content/pm/ResolveInfo;

    move-object/from16 v20, v8

    .line 55
    iget-object v8, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move-wide/from16 v26, v12

    .line 56
    iget-wide v12, v7, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v8, v12, v26

    if-lez v8, :cond_171

    goto :goto_173

    :cond_171
    move-wide/from16 v12, v26

    .line 57
    :goto_173
    iget-object v8, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    move-wide/from16 v26, v12

    move-object/from16 v12, v17

    check-cast v12, Landroid/util/ArrayMap;

    invoke-virtual {v12, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;

    const-wide/16 v12, -0x1

    if-eqz v8, :cond_190

    .line 58
    invoke-virtual {v8, v6}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    move-result-wide v28

    .line 59
    const-string v6, "isAppFunctionServiceEnabled"

    invoke-virtual {v8, v6}, Landroid/app/appsearch/GenericDocument;->getPropertyBoolean(Ljava/lang/String;)Z

    move-result v6

    goto :goto_193

    :cond_190
    move-wide/from16 v28, v12

    const/4 v6, 0x0

    :goto_193
    cmp-long v8, v28, v12

    if-nez v8, :cond_1a7

    .line 60
    iget v0, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsAdded:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsAdded:I

    .line 61
    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    invoke-virtual {v10, v7, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1fc

    .line 62
    :cond_1a7
    iget-wide v12, v7, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v8, v12, v28

    if-eqz v8, :cond_1b1

    move/from16 v6, v24

    move v12, v6

    goto :goto_1dc

    :cond_1b1
    if-nez v0, :cond_1b6

    move/from16 v12, v24

    goto :goto_1dc

    .line 63
    :cond_1b6
    new-instance v8, Landroid/content/ComponentName;

    iget-object v12, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v13, v12, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v12, v12, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v8, v13, v12}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v11, v8}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v8

    if-nez v8, :cond_1d0

    .line 65
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    invoke-virtual {v0}, Landroid/content/pm/ServiceInfo;->isEnabled()Z

    move-result v0

    move/from16 v12, v24

    goto :goto_1d7

    :cond_1d0
    move/from16 v12, v24

    if-ne v8, v12, :cond_1d6

    move v0, v12

    goto :goto_1d7

    :cond_1d6
    const/4 v0, 0x0

    :goto_1d7
    if-eq v0, v6, :cond_1db

    move v6, v12

    goto :goto_1dc

    :cond_1db
    const/4 v6, 0x0

    :goto_1dc
    if-nez v6, :cond_1e7

    if-eqz p3, :cond_1e1

    goto :goto_1e7

    .line 66
    :cond_1e1
    iget v0, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsUnchanged:I

    add-int/2addr v0, v12

    iput v0, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsUnchanged:I

    goto :goto_1fc

    .line 67
    :cond_1e7
    :goto_1e7
    iget v0, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsUpdated:I

    add-int/2addr v0, v12

    iput v0, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsUpdated:I

    .line 68
    iget-object v0, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v14, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-virtual {v5, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    if-eqz v0, :cond_1fc

    .line 70
    invoke-virtual {v10, v7, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1fc
    :goto_1fc
    move-object/from16 v6, v21

    move-wide/from16 v7, v22

    move-object/from16 v0, v25

    move-wide/from16 v12, v26

    goto/16 :goto_139

    :cond_206
    move-wide/from16 v26, v12

    .line 71
    move-object/from16 v7, v17

    check-cast v7, Landroid/util/ArrayMap;

    invoke-virtual {v7}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_214
    :goto_214
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_22f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 72
    invoke-virtual {v4, v8}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_214

    .line 73
    iget v8, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsRemoved:I

    const/16 v24, 0x1

    add-int/lit8 v8, v8, 0x1

    iput v8, v3, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfAppsRemoved:I

    goto :goto_214

    .line 74
    :cond_22f
    iget-object v0, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 75
    check-cast v0, Lcom/android/server/appsearch/appsindexer/FrameworkAppsIndexerConfig;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    const-string v0, "max_allowed_app_function_schemas_per_package"

    const/16 v8, 0x14

    const-string v12, "appsearch"

    invoke-static {v12, v0, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 77
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    .line 78
    new-instance v13, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser;

    .line 79
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 80
    iput v0, v13, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser;->mMaxAllowedDocumentType:I

    .line 81
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 82
    invoke-virtual {v5}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_257
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    move-object/from16 v20, v6

    const-string v6, "\'"

    move-object/from16 v25, v7

    const-string v7, "\', asset file \'"

    if-eqz v0, :cond_319

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 83
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v28

    move-object/from16 v29, v0

    move-object/from16 v0, v28

    check-cast v0, Landroid/content/pm/PackageInfo;

    .line 84
    invoke-interface/range {v29 .. v29}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v28

    move-object/from16 v29, v4

    move-object/from16 v4, v28

    check-cast v4, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    .line 85
    iget-object v4, v4, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionServiceInfo:Landroid/content/pm/ResolveInfo;

    .line 86
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 87
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->isAppLevelAppFunctionsEnabled()Z

    move-result v28

    move-object/from16 v30, v15

    const-string v15, "android.app.appfunctions.schema"

    if-eqz v28, :cond_2a0

    .line 88
    invoke-static {v11, v15, v2}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->getProperty(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/PackageManager$Property;

    move-result-object v2

    if-eqz v2, :cond_2a0

    .line 89
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$Property;->isString()Z

    move-result v28

    if-eqz v28, :cond_2a0

    .line 90
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$Property;->getString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v28, v10

    goto :goto_2c3

    :cond_2a0
    if-nez v4, :cond_2a6

    move-object/from16 v28, v10

    :cond_2a4
    const/4 v2, 0x0

    goto :goto_2c3

    .line 91
    :cond_2a6
    new-instance v2, Landroid/content/ComponentName;

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    move-object/from16 v28, v10

    iget-object v10, v4, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v10, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    invoke-static {v11, v15, v2}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->getProperty(Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/content/ComponentName;)Landroid/content/pm/PackageManager$Property;

    move-result-object v2

    if-eqz v2, :cond_2a4

    .line 93
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$Property;->isString()Z

    move-result v4

    if-eqz v4, :cond_2a4

    .line 94
    invoke-virtual {v2}, Landroid/content/pm/PackageManager$Property;->getString()Ljava/lang/String;

    move-result-object v2

    .line 95
    :goto_2c3
    iget-object v4, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_306

    .line 96
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 98
    :try_start_2cf
    invoke-virtual {v11, v4}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    .line 99
    invoke-virtual {v10, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10

    .line 100
    invoke-virtual {v13, v4, v10, v0}, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser;->parseDocumentTypeAndCreateSchemas(Ljava/lang/String;Ljava/io/InputStream;Ljava/util/Set;)Ljava/util/Map;

    move-result-object v10

    .line 101
    invoke-static {v10, v4, v0}, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser;->getValidatedSchemas(Ljava/util/Map;Ljava/lang/String;Ljava/util/Set;)V
    :try_end_2e2
    .catch Ljava/lang/Exception; {:try_start_2cf .. :try_end_2e2} :catch_2e3

    goto :goto_302

    :catch_2e3
    move-exception v0

    .line 102
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v15, "Failed to parse XSD from package \'"

    invoke-direct {v10, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 103
    const-string v6, "AppSearchSchemaParser"

    invoke-static {v6, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    sget-object v10, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 105
    :goto_302
    invoke-virtual {v8, v4, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30b

    .line 106
    :cond_306
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-virtual {v8, v4, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_30b
    move-object/from16 v2, p1

    move-object/from16 v6, v20

    move-object/from16 v7, v25

    move-object/from16 v10, v28

    move-object/from16 v4, v29

    move-object/from16 v15, v30

    goto/16 :goto_257

    :cond_319
    move-object/from16 v29, v4

    move-object/from16 v28, v10

    move-object/from16 v30, v15

    .line 107
    iget-object v0, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mContext:Landroid/content/Context;

    .line 108
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 109
    new-instance v4, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;

    .line 110
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 111
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v0, v4, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->mIndexerPackageName:Ljava/lang/String;

    .line 112
    check-cast v2, Lcom/android/server/appsearch/appsindexer/FrameworkAppsIndexerConfig;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    const-string v0, "max_app_functions_per_package"

    const/16 v2, 0xfa

    invoke-static {v12, v0, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 114
    iput v0, v4, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->mMaxAppFunctions:I

    .line 115
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 116
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 117
    invoke-virtual/range {v28 .. v28}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_350
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_494

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 118
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/PackageInfo;

    .line 119
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    .line 120
    iget-object v0, v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionServiceInfo:Landroid/content/pm/ResolveInfo;

    .line 121
    iget-object v12, v12, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 122
    sget-object v13, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-interface {v8, v12, v13}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map;

    .line 123
    invoke-interface {v13}, Ljava/util/Map;->isEmpty()Z

    move-result v13

    .line 124
    new-instance v15, Landroid/util/ArrayMap;

    invoke-direct {v15}, Landroid/util/ArrayMap;-><init>()V

    if-nez v13, :cond_412

    .line 125
    invoke-virtual {v8, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map;

    if-eqz v0, :cond_3af

    move-object/from16 v17, v10

    .line 126
    new-instance v10, Landroid/content/ComponentName;

    iget-object v3, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    move-object/from16 v31, v8

    iget-object v8, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v10, v8, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    invoke-static {v11, v9, v10}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->getProperty(Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/content/ComponentName;)Landroid/content/pm/PackageManager$Property;

    move-result-object v3

    if-nez v3, :cond_39d

    goto :goto_3b3

    .line 128
    :cond_39d
    invoke-static {v12, v3, v11}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->createXmlParser(Ljava/lang/String;Landroid/content/pm/PackageManager$Property;Landroid/content/pm/PackageManager;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    if-eqz v3, :cond_3b3

    .line 129
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 130
    invoke-virtual {v4, v12, v0, v13, v3}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->parseIntoMapForGivenSchemas(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;

    move-result-object v0

    .line 131
    invoke-virtual {v15, v0}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    goto :goto_3b3

    :cond_3af
    move-object/from16 v31, v8

    move-object/from16 v17, v10

    .line 132
    :cond_3b3
    :goto_3b3
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->isAppLevelAppFunctionsEnabled()Z

    move-result v0

    if-eqz v0, :cond_489

    .line 133
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->isAppLevelAppFunctionsEnabled()Z

    move-result v0

    if-eqz v0, :cond_3c4

    .line 134
    invoke-static {v11, v9, v12}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->getProperty(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/PackageManager$Property;

    move-result-object v0

    goto :goto_3c5

    :cond_3c4
    const/4 v0, 0x0

    :goto_3c5
    if-nez v0, :cond_3c9

    goto/16 :goto_489

    .line 135
    :cond_3c9
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$Property;->isString()Z

    move-result v3

    const-string v8, "@null"

    if-eqz v3, :cond_403

    .line 136
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$Property;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 137
    array-length v3, v0

    const/4 v10, 0x0

    :goto_3e0
    if-ge v10, v3, :cond_489

    move-object/from16 v32, v0

    aget-object v0, v32, v10

    .line 138
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v33

    .line 139
    invoke-virtual/range {v33 .. v33}, Ljava/lang/String;->isEmpty()Z

    move-result v33

    if-eqz v33, :cond_3f1

    goto :goto_3fe

    .line 140
    :cond_3f1
    invoke-static {v11, v12, v0}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->createXmlParserFromAsset(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    if-eqz v0, :cond_3fe

    .line 141
    invoke-virtual {v4, v12, v8, v13, v0}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->parseIntoMapForGivenSchemas(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;

    move-result-object v0

    .line 142
    invoke-virtual {v15, v0}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    :cond_3fe
    :goto_3fe
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, v32

    goto :goto_3e0

    .line 143
    :cond_403
    invoke-static {v12, v0, v11}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->createXmlParser(Ljava/lang/String;Landroid/content/pm/PackageManager$Property;Landroid/content/pm/PackageManager;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    if-eqz v0, :cond_489

    .line 144
    invoke-virtual {v4, v12, v8, v13, v0}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->parseIntoMapForGivenSchemas(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;

    move-result-object v0

    .line 145
    invoke-virtual {v15, v0}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    goto/16 :goto_489

    :cond_412
    move-object/from16 v31, v8

    move-object/from16 v17, v10

    if-eqz v0, :cond_48c

    .line 146
    new-instance v3, Landroid/content/ComponentName;

    iget-object v8, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v10, v8, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v8, v8, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v3, v10, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v8, "android.app.appfunctions"

    invoke-static {v11, v8, v3}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->getProperty(Landroid/content/pm/PackageManager;Ljava/lang/String;Landroid/content/ComponentName;)Landroid/content/pm/PackageManager$Property;

    move-result-object v3

    if-eqz v3, :cond_489

    .line 148
    invoke-virtual {v3}, Landroid/content/pm/PackageManager$Property;->isString()Z

    move-result v8

    if-eqz v8, :cond_489

    .line 149
    invoke-virtual {v3}, Landroid/content/pm/PackageManager$Property;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 150
    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    :try_start_442
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v8

    const/4 v10, 0x1

    .line 153
    invoke-virtual {v8, v10}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    .line 154
    invoke-virtual {v8}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v8

    .line 155
    invoke-virtual {v11, v12}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v13

    .line 156
    new-instance v10, Ljava/io/InputStreamReader;

    invoke-virtual {v13, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v13

    invoke-direct {v10, v13}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-interface {v8, v10}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 157
    invoke-virtual {v4, v8, v12, v0}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->parseAppFunctionsIntoMap(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0
    :try_end_466
    .catch Ljava/lang/Exception; {:try_start_442 .. :try_end_466} :catch_467

    goto :goto_486

    :catch_467
    move-exception v0

    .line 158
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "Failed to parse XML from package \'"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 159
    const-string v8, "AppSearchMetadataParser"

    invoke-static {v8, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 160
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 161
    :goto_486
    invoke-virtual {v15, v0}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 162
    :cond_489
    :goto_489
    invoke-virtual {v2, v12, v15}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_48c
    move-object/from16 v3, p2

    move-object/from16 v10, v17

    move-object/from16 v8, v31

    goto/16 :goto_350

    :cond_494
    move-object/from16 v31, v8

    .line 163
    iget-object v0, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    iget-object v3, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 164
    invoke-virtual {v0, v14, v3}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->getAppFunctionDocumentsFromAppSearch(Ljava/util/Set;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;)Ljava/util/Map;

    move-result-object v0

    .line 165
    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 166
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 167
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 168
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 169
    new-instance v7, Landroid/util/ArraySet;

    invoke-direct {v7}, Landroid/util/ArraySet;-><init>()V

    .line 170
    invoke-virtual {v2}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4c7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_578

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 171
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 172
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map;

    .line 173
    invoke-virtual {v0, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    if-nez v10, :cond_4f4

    .line 174
    invoke-interface {v9}, Ljava/util/Map;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4f4

    .line 175
    invoke-virtual {v3, v9}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    :cond_4f0
    :goto_4f0
    move-object/from16 v16, v0

    goto/16 :goto_574

    :cond_4f4
    if-eqz v10, :cond_4f0

    .line 176
    invoke-interface {v9}, Ljava/util/Map;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_504

    .line 177
    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    goto :goto_4f0

    .line 178
    :cond_504
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_50c
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_54b

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    .line 179
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 180
    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;

    .line 181
    invoke-interface {v10, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;

    if-nez v15, :cond_532

    .line 182
    invoke-virtual {v3, v14, v13}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v16, v0

    goto :goto_548

    .line 183
    :cond_532
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    invoke-static {v15}, Lcom/android/server/appsearch/appsindexer/AppFunctionDiffCalculator;->clearTimestampsAndParentTypesInDocument(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument;

    move-result-object v15

    move-object/from16 v16, v0

    .line 185
    invoke-static {v13}, Lcom/android/server/appsearch/appsindexer/AppFunctionDiffCalculator;->clearTimestampsAndParentTypesInDocument(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument;

    move-result-object v0

    .line 186
    invoke-virtual {v15, v0}, Landroid/app/appsearch/GenericDocument;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_548

    .line 187
    invoke-virtual {v4, v14, v13}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_548
    :goto_548
    move-object/from16 v0, v16

    goto :goto_50c

    :cond_54b
    move-object/from16 v16, v0

    .line 188
    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_555
    :goto_555
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_574

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .line 189
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 190
    invoke-interface {v9, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_555

    .line 191
    invoke-virtual {v6, v10}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 192
    invoke-virtual {v7, v10}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_555

    :cond_574
    :goto_574
    move-object/from16 v0, v16

    goto/16 :goto_4c7

    .line 193
    :cond_578
    new-instance v0, Ljava/util/ArrayList;

    .line 194
    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 195
    invoke-virtual {v4}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 196
    :try_start_588
    invoke-static {v5, v2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->getPackageIdentifiers(Ljava/util/Map;Ljava/util/Map;)Landroid/util/Pair;

    move-result-object v2

    .line 197
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 198
    iget-object v5, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    iget-object v12, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    move-object/from16 v13, v31

    invoke-virtual {v5, v12, v2, v13}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->setSchemasForPackages(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)V

    .line 199
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12
    :try_end_5a3
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_588 .. :try_end_5a3} :catch_774
    .catchall {:try_start_588 .. :try_end_5a3} :catchall_5bb

    sub-long/2addr v12, v9

    move-object/from16 v2, p2

    :try_start_5a6
    iput-wide v12, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mAppSearchSetSchemaLatencyMillis:J

    .line 200
    invoke-virtual/range {v28 .. v28}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5dd

    .line 201
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5b5

    goto :goto_5dd

    :cond_5b5
    move-object/from16 v12, v28

    move-object/from16 v5, v30

    goto/16 :goto_64a

    :catchall_5bb
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v8, v20

    move-object/from16 v6, v21

    move-wide/from16 v9, v22

    move-object/from16 v13, v25

    move-object/from16 v12, v28

    :goto_5c8
    move-object/from16 v5, v29

    goto/16 :goto_7a3

    :catch_5cc
    move-exception v0

    move-object/from16 v1, p1

    :goto_5cf
    move-object/from16 v8, v20

    move-object/from16 v6, v21

    move-wide/from16 v9, v22

    move-object/from16 v13, v25

    move-object/from16 v12, v28

    :goto_5d9
    move-object/from16 v5, v29

    goto/16 :goto_77b

    .line 202
    :cond_5dd
    :goto_5dd
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 203
    iget-object v5, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mContext:Landroid/content/Context;
    :try_end_5e3
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5a6 .. :try_end_5e3} :catch_5cc
    .catchall {:try_start_5a6 .. :try_end_5e3} :catchall_5bb

    move-object/from16 v12, v28

    .line 204
    :try_start_5e5
    invoke-static {v5, v11, v12}, Lcom/android/server/appsearch/appsindexer/AppsUtil;->buildAppsFromPackageInfos(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;)Ljava/util/List;

    move-result-object v5

    .line 205
    iget-object v11, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 206
    invoke-virtual {v11, v5, v0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->indexApps(Ljava/util/List;Ljava/util/List;)Landroid/app/appsearch/AppSearchBatchResult;

    move-result-object v0

    .line 207
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult;->isSuccess()Z

    move-result v5

    if-eqz v5, :cond_619

    .line 208
    iget-object v0, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    check-cast v0, Landroid/util/ArraySet;

    move-object/from16 v5, v30

    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_643

    :goto_5ff
    move-object/from16 v1, p1

    :goto_601
    move-object/from16 v8, v20

    move-object/from16 v6, v21

    move-wide/from16 v9, v22

    :goto_607
    move-object/from16 v13, v25

    goto :goto_5c8

    :goto_60a
    move-object/from16 v1, p1

    :goto_60c
    move-object/from16 v8, v20

    move-object/from16 v6, v21

    move-wide/from16 v9, v22

    :goto_612
    move-object/from16 v13, v25

    goto :goto_5d9

    :catchall_615
    move-exception v0

    goto :goto_5ff

    :catch_617
    move-exception v0

    goto :goto_60a

    :cond_619
    move-object/from16 v5, v30

    .line 209
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 210
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_627
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_643

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/app/appsearch/AppSearchResult;

    .line 211
    iget-object v13, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    check-cast v13, Landroid/util/ArraySet;

    invoke-virtual {v13, v11}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_627

    .line 212
    :cond_643
    :goto_643
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    sub-long/2addr v13, v9

    iput-wide v13, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mAppSearchPutLatencyMillis:J

    .line 213
    :goto_64a
    invoke-virtual {v6}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_663

    .line 214
    iget-object v0, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 215
    invoke-virtual {v0, v6}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->removeAppFunctionsById(Ljava/util/Collection;)Landroid/app/appsearch/AppSearchBatchResult;

    move-result-object v0

    .line 216
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_663

    .line 217
    iget-object v0, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    check-cast v0, Landroid/util/ArraySet;

    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_663
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5e5 .. :try_end_663} :catch_617
    .catchall {:try_start_5e5 .. :try_end_663} :catchall_615

    :cond_663
    move-object/from16 v1, p1

    move-wide/from16 v5, v26

    .line 218
    :try_start_667
    iput-wide v5, v1, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastAppUpdateTimestampMillis:J
    :try_end_669
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_667 .. :try_end_669} :catch_771
    .catchall {:try_start_667 .. :try_end_669} :catchall_76e

    move-wide/from16 v9, v22

    .line 219
    :try_start_66b
    iput-wide v9, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 220
    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v0

    iput v0, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfFunctionsAdded:I

    .line 221
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v0

    iput v0, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mNumberOfFunctionsUpdated:I

    .line 222
    invoke-virtual {v7}, Landroid/util/ArraySet;->size()I

    move-result v0

    iput v0, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mApproximateNumberOfFunctionsRemoved:I

    .line 223
    iput-wide v5, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mLastAppUpdateTimestampMillis:J
    :try_end_681
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_66b .. :try_end_681} :catch_767
    .catchall {:try_start_66b .. :try_end_681} :catchall_760

    .line 224
    new-instance v0, Landroid/util/ArraySet;

    invoke-virtual/range {v25 .. v25}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    move-object/from16 v5, v29

    .line 225
    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->removeAll(Ljava/util/Collection;)Z

    .line 226
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 227
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 228
    invoke-virtual {v12}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6a1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6fb

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 229
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/PackageInfo;

    iget-object v12, v12, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    move-object/from16 v13, v25

    invoke-virtual {v13, v12}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6cb

    .line 230
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/PackageInfo;

    iget-object v11, v11, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v8, v20

    goto :goto_6f6

    .line 231
    :cond_6cb
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/PackageInfo;

    iget-wide v14, v12, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 232
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/PackageInfo;

    iget-object v12, v12, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v13, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;

    move-object/from16 v8, v20

    .line 233
    invoke-virtual {v12, v8}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    move-result-wide v22

    cmp-long v12, v14, v22

    if-eqz v12, :cond_6f6

    .line 234
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/PackageInfo;

    iget-object v11, v11, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6f6
    :goto_6f6
    move-object/from16 v20, v8

    move-object/from16 v25, v13

    goto :goto_6a1

    .line 235
    :cond_6fb
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v30

    if-eqz p3, :cond_704

    move-object/from16 v31, v19

    goto :goto_706

    :cond_704
    move-object/from16 v31, v18

    .line 236
    :goto_706
    new-instance v6, Ljava/util/ArrayList;

    .line 237
    invoke-virtual {v3}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 238
    invoke-virtual {v3}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 239
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const/16 v8, 0x32

    .line 240
    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v13, 0x0

    .line 241
    invoke-virtual {v6, v13, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v35

    new-instance v3, Ljava/util/ArrayList;

    .line 242
    invoke-virtual {v4}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 243
    invoke-virtual {v4}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v4

    .line 244
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    .line 245
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 246
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v36

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 247
    invoke-virtual {v7}, Landroid/util/ArraySet;->size()I

    move-result v4

    .line 248
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 249
    invoke-virtual {v3, v13, v4}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v37

    move-object/from16 v34, v0

    move-object/from16 v32, v2

    move-object/from16 v33, v5

    filled-new-array/range {v30 .. v37}, [Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v6, v21

    .line 250
    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 251
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->appendLog(Ljava/lang/String;)V

    return-void

    :catchall_760
    move-exception v0

    move-object/from16 v8, v20

    move-object/from16 v6, v21

    goto/16 :goto_607

    :catch_767
    move-exception v0

    move-object/from16 v8, v20

    move-object/from16 v6, v21

    goto/16 :goto_612

    :catchall_76e
    move-exception v0

    goto/16 :goto_601

    :catch_771
    move-exception v0

    goto/16 :goto_60c

    :catch_774
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    goto/16 :goto_5cf

    .line 252
    :goto_77b
    :try_start_77b
    invoke-virtual {v1}, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->reset()V

    .line 253
    iget-object v11, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    check-cast v11, Landroid/util/ArraySet;

    invoke-virtual {v11}, Landroid/util/ArraySet;->clear()V

    .line 254
    iget-object v2, v2, Lcom/android/server/appsearch/appsindexer/AppsUpdateStats;->mUpdateStatusCodes:Ljava/util/Set;

    invoke-virtual {v0}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    check-cast v2, Landroid/util/ArraySet;

    invoke-virtual {v2, v11}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 255
    const-string v2, "Error updating apps indexer: %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v2, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->appendLog(Ljava/lang/String;)V

    .line 256
    throw v0
    :try_end_7a2
    .catchall {:try_start_77b .. :try_end_7a2} :catchall_7a2

    :catchall_7a2
    move-exception v0

    .line 257
    :goto_7a3
    new-instance v2, Landroid/util/ArraySet;

    invoke-virtual {v13}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v11

    invoke-direct {v2, v11}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 258
    invoke-virtual {v2, v5}, Landroid/util/ArraySet;->removeAll(Ljava/util/Collection;)Z

    .line 259
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 260
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 261
    invoke-virtual {v12}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_7c1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_81d

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    .line 262
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/pm/PackageInfo;

    iget-object v15, v15, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v13, v15}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_7eb

    .line 263
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/pm/PackageInfo;

    iget-object v14, v14, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v24, v2

    move-object/from16 v17, v3

    goto :goto_818

    .line 264
    :cond_7eb
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/pm/PackageInfo;

    move-object/from16 v24, v2

    move-object/from16 v17, v3

    iget-wide v2, v15, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 265
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/content/pm/PackageInfo;

    iget-object v15, v15, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v13, v15}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;

    .line 266
    invoke-virtual {v15, v8}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    move-result-wide v20

    cmp-long v2, v2, v20

    if-eqz v2, :cond_818

    .line 267
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_818
    :goto_818
    move-object/from16 v3, v17

    move-object/from16 v2, v24

    goto :goto_7c1

    :cond_81d
    move-object/from16 v24, v2

    move-object/from16 v17, v3

    .line 268
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    if-eqz p3, :cond_82a

    move-object/from16 v21, v19

    goto :goto_82c

    :cond_82a
    move-object/from16 v21, v18

    .line 269
    :goto_82c
    new-instance v2, Ljava/util/ArrayList;

    .line 270
    invoke-virtual/range {v17 .. v17}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 271
    invoke-virtual/range {v17 .. v17}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 272
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const/16 v8, 0x32

    .line 273
    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v13, 0x0

    .line 274
    invoke-virtual {v2, v13, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v25

    new-instance v2, Ljava/util/ArrayList;

    .line 275
    invoke-virtual {v4}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 276
    invoke-virtual {v4}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 277
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 278
    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 279
    invoke-virtual {v2, v13, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v26

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 280
    invoke-virtual {v7}, Landroid/util/ArraySet;->size()I

    move-result v3

    .line 281
    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 282
    invoke-virtual {v2, v13, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v27

    move-object/from16 v22, v5

    move-object/from16 v23, v11

    filled-new-array/range {v20 .. v27}, [Ljava/lang/Object;

    move-result-object v2

    .line 283
    invoke-static {v6, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 284
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->appendLog(Ljava/lang/String;)V

    .line 285
    throw v0
.end method
