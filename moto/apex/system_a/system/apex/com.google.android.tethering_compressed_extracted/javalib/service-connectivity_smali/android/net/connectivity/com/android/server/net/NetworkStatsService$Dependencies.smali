.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;
.super Ljava/lang/Object;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public static synthetic $r8$lambda$ohnLx-yD7E2Io1koYPQ7amjXMpA(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Ljava/lang/String;I)V
    .registers 3

    .line 827
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->handleOnCollapsedRatTypeChanged()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 716
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compareStats(Landroid/net/NetworkStatsCollection;Landroid/net/NetworkStatsCollection;Z)Ljava/lang/String;
    .registers 4

    .line 776
    invoke-static {p1, p2, p3}, Landroid/net/NetworkStatsCollection;->compareStats(Landroid/net/NetworkStatsCollection;Landroid/net/NetworkStatsCollection;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public createPersistentCounter(Ljava/nio/file/Path;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/PersistentInt;
    .registers 3

    .line 786
    invoke-interface {p1, p2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object p0

    .line 787
    new-instance p1, Landroid/net/connectivity/com/android/server/net/PersistentInt;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Landroid/net/connectivity/com/android/server/net/PersistentInt;-><init>(Ljava/lang/String;Landroid/util/SystemConfigFileCommitEventLogger;)V

    return-object p1
.end method

.method public enabledBroadcastNetworkStatsUpdatedRateLimiting(Landroid/content/Context;)Z
    .registers 2

    .line 950
    const-string p0, "broadcast_network_stats_updated_rate_limit_enabled_flag"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getAppUidStatsMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 906
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_app_uid_stats_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 909
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot open app uid stats map: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "NetworkStats"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCookieTagMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 875
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_cookie_tag_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 878
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot open cookie tag map: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "NetworkStats"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getIfaceStatsMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 917
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_iface_stats_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 919
    const-string v0, "Failed to open interface stats map"

    invoke-static {v0, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getImportLegacyTargetAttempts()I
    .registers 3

    .line 755
    const-string p0, "netstats_import_legacy_target_attempts"

    const/4 v0, 0x1

    const-string v1, "tethering"

    invoke-static {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getLegacyStatsDir()Ljava/io/File;
    .registers 3

    .line 722
    new-instance p0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "system"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 723
    new-instance v0, Ljava/io/File;

    const-string v1, "netstats"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public getOrCreateStatsDir()Ljava/io/File;
    .registers 3

    .line 731
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getStoreFilesInApexData()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 735
    const-string p0, "com.android.tethering"

    .line 736
    invoke-static {p0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object p0

    .line 737
    invoke-virtual {p0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object p0

    .line 738
    new-instance v0, Ljava/io/File;

    const-string v1, "netstats"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1c

    .line 741
    :cond_18
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getLegacyStatsDir()Ljava/io/File;

    move-result-object v0

    .line 744
    :goto_1c
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_30

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_30

    .line 747
    :cond_29
    const-string p0, "Cannot write into stats data directory: "

    invoke-static {p0, v0}, Lcom/android/server/thread/ThreadPersistentSettings$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    :cond_30
    :goto_30
    return-object v0
.end method

.method public getStatsMapA()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 886
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_stats_map_A"

    const-class v1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;

    const-class v2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 888
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot open stats map A: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "NetworkStats"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getStatsMapB()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 896
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_stats_map_B"

    const-class v1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;

    const-class v2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 898
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot open stats map B: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "NetworkStats"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getStoreFilesInApexData()Z
    .registers 3

    .line 795
    const-string p0, "netstats_store_files_in_apexdata"

    const/4 v0, 0x1

    const-string v1, "tethering"

    invoke-static {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public getTrafficStatsRateLimitCacheClientSideConfig(Landroid/content/Context;)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;
    .registers 4

    .line 970
    new-instance p0, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;-><init>()V

    const-string v0, "trafficstats_client_rate_limit_cache_enabled_flag"

    .line 972
    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->setIsCacheEnabled(Z)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    move-result-object p0

    const-string p1, "trafficstats_cache_expiry_duration_ms"

    const/16 v0, 0x3e8

    .line 974
    const-string v1, "tethering"

    invoke-static {v1, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->setExpiryDurationMs(I)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    move-result-object p0

    const-string p1, "trafficstats_cache_max_entries"

    const/16 v0, 0x190

    .line 977
    invoke-static {v1, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->setMaxEntries(I)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    move-result-object p0

    .line 981
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->build()Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    move-result-object p0

    return-object p0
.end method

.method public getUidCounterSetMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;
    .registers 4

    .line 865
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-string v0, "/sys/fs/bpf/netd_shared/map_netd_uid_counterset_map"

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    invoke-direct {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p0

    :catch_c
    move-exception p0

    .line 867
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot open uid counter set map: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "NetworkStats"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getUseFastDataInputTargetAttempts()I
    .registers 3

    .line 765
    const-string p0, "netstats_fastdatainput_target_attempts"

    const/4 v0, 0x0

    const-string v1, "tethering"

    invoke-static {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public isChangeEnabled(JI)Z
    .registers 4

    .line 989
    invoke-static {p1, p2, p3}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result p0

    return p0
.end method

.method public isDebuggable()Z
    .registers 1

    .line 925
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result p0

    return p0
.end method

.method public isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 958
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public makeBpfInterfaceMapHelper()Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;
    .registers 1

    .line 859
    new-instance p0, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;-><init>()V

    return-object p0
.end method

.method public makeContentObserver(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;)Landroid/database/ContentObserver;
    .registers 5

    .line 837
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$1;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$1;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;)V

    return-object v0
.end method

.method public makeHandlerThread()Landroid/os/HandlerThread;
    .registers 2

    .line 814
    new-instance p0, Landroid/os/HandlerThread;

    const-string v0, "NetworkStats"

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public makeLocationPermissionChecker(Landroid/content/Context;)Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;
    .registers 2

    .line 853
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public makeSkDestroyListener(Ljava/util/function/Consumer;Landroid/os/Handler;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;
    .registers 5

    .line 931
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const/16 v0, 0x14

    const-string v1, "NetworkStats"

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(ILjava/lang/String;)V

    invoke-static {p1, p2, p0}, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;->makeSkDestroyListener(Ljava/util/function/Consumer;Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    move-result-object p0

    return-object p0
.end method

.method public makeSubscriptionsMonitor(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;
    .registers 5

    .line 826
    new-instance p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;-><init>(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;)V

    return-object p0
.end method

.method public nativeGetIfaceStat(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;
    .registers 2

    .line 1012
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$smnativeGetIfaceStat(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    return-object p0
.end method

.method public nativeGetTotalStat()Landroid/net/NetworkStats$Entry;
    .registers 1

    .line 1000
    invoke-static {}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$smnativeGetTotalStat()Landroid/net/NetworkStats$Entry;

    move-result-object p0

    return-object p0
.end method

.method public nativeGetUidStat(I)Landroid/net/NetworkStats$Entry;
    .registers 2

    .line 1024
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$smnativeGetUidStat(I)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    return-object p0
.end method

.method public readPlatformCollection(Ljava/lang/String;J)Landroid/net/NetworkStatsCollection;
    .registers 4

    .line 806
    invoke-static {p1, p2, p3}, Landroid/net/netstats/NetworkStatsDataMigrationUtils;->readPlatformCollection(Ljava/lang/String;J)Landroid/net/NetworkStatsCollection;

    move-result-object p0

    return-object p0
.end method

.method public supportEventLogger(Landroid/content/Context;)Z
    .registers 2

    .line 939
    const-string p0, "enable_network_stats_event_logger"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
