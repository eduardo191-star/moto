.class public final Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final EXPORT_PERIOD_PREFERENCE_KEY:Ljava/lang/String; = "export_period_key"

.field static final USER_MOST_RECENT_ACCESS_LOG_TIME:Ljava/lang/String; = "USER_MOST_RECENT_ACCESS_LOG_TIME"


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mHcContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

.field public mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

.field public mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

.field public mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;


# virtual methods
.method public final getGrantedPhrAppsCount()J
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->getPackagesHoldingHealthPermissions()Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {}, Landroid/health/connect/HealthPermissions;->getAllMedicalPermissions()Ljava/util/Set;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    new-instance v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector$$ExternalSyntheticLambda0;

    .line 18
    .line 19
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object v0, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector$$ExternalSyntheticLambda0;->f$0:Ljava/util/Set;

    .line 23
    .line 24
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 25
    .line 26
    .line 27
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    new-instance v0, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector$$ExternalSyntheticLambda1;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-interface {p0}, Ljava/util/stream/Stream;->count()J

    .line 41
    .line 42
    .line 43
    move-result-wide v0

    .line 44
    return-wide v0
.end method

.method public final getPackagesHoldingHealthPermissions()Ljava/util/Map;
    .registers 6

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mHcContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    invoke-static {p0, v2}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackagesHoldingHealthPermissions(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    :cond_18
    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_34

    .line 30
    .line 31
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    check-cast v2, Landroid/content/pm/PackageInfo;

    .line 36
    .line 37
    invoke-static {p0, v2}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getGrantedHealthPermissions(Landroid/content/Context;Landroid/content/pm/PackageInfo;)Ljava/util/List;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    if-nez v4, :cond_18

    .line 46
    .line 47
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 48
    .line 49
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    goto :goto_18

    .line 53
    :cond_34
    return-object v0
.end method
