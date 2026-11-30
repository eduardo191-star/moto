.class public Lcom/android/server/perf/TnPerformanceService;
.super Landroid/os/Binder;
.source "TnPerformanceService.java"

# interfaces
.implements Lcom/android/server/perf/ITnPerformanceService;


# static fields
.field private static final CARRIER:Ljava/lang/String;

.field public static final DEBUG:Z

.field private static final DEFAULT_NOKILL_CACHAE_UNTIL_BOOT_COMPLETED:Z = true

.field private static final DEFAULT_NOKILL_CACHE_POST_BOOT_COMPLETED_DURATION:J = 0xea60L

.field private static final KEEP_ALIVE_APP_LIST:[Ljava/lang/String;

.field private static final PERFORMANCE_CONFIG_COMMON:Ljava/io/File;

.field private static final PERFORMANCE_CONFIG_FOR_CARRIER:Ljava/io/File;

.field private static final PERFORMANCE_CONFIG_FOR_SKU:Ljava/io/File;

.field public static final PERFORMANCE_SERVICE:Ljava/lang/String; = "tps"

.field private static final PROP_CACHED_PROCESSES:Ljava/lang/String; = "sys.ontim.cached_processes"

.field private static final PROP_DEFAULT_ZRAM_WB_SIZE:Ljava/lang/String; = "persist.sys.default_zram_wb_size"

.field private static final PROP_ZRAM_WB_ENABLED:Ljava/lang/String; = "persist.sys.zram_wb_enabled"

.field private static final PROP_ZRAM_WB_SIZE:Ljava/lang/String; = "persist.sys.zram_wb_size.user"

.field private static final SKU:Ljava/lang/String;

.field public static final TAG:Ljava/lang/String; = "TnPerfService"

.field public static final TAG_WITH_CLASS_NAME:Z = false


# instance fields
.field private final MEM_4G:J

.field private final MEM_8G:J

.field private final mBgHandler:Landroid/os/Handler;

.field private mCameraStateMonitor:Lcom/android/server/perf/monitor/CameraStateMonitor;

.field private mContext:Landroid/content/Context;

.field private final mInitializeRunnable:Ljava/lang/Runnable;

.field private mInteractionMonitor:Lcom/android/server/perf/monitor/InteractionMonitor;

.field private mPerfConfig:Lcom/android/server/perf/config/PerfConfig;

.field private mRamBoost:Lcom/android/server/perf/TnRamBoostManager;

.field private mThermal:Lcom/android/server/perf/TnThermalPolicyManager;

.field private mTopAppMonitor:Lcom/android/server/perf/monitor/TopAppMonitor;


# direct methods
.method public static synthetic $r8$lambda$SjwquM6HMfv6qSFPUzULCeKdgS0(Lcom/android/server/perf/TnPerformanceService;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnPerformanceService;->lambda$new$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 7

    .line 42
    sget-object v0, Landroid/os/Build;->SKU:Ljava/lang/String;

    sput-object v0, Lcom/android/server/perf/TnPerformanceService;->SKU:Ljava/lang/String;

    .line 44
    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/perf/TnPerformanceService;->CARRIER:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "perf_config_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/android/server/perf/TnPerformanceService;->SKU:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".xml"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "/product/etc"

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_FOR_SKU:Ljava/io/File;

    .line 47
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/android/server/perf/TnPerformanceService;->CARRIER:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_FOR_CARRIER:Ljava/io/File;

    .line 48
    new-instance v0, Ljava/io/File;

    const-string v1, "perf_config_common.xml"

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_COMMON:Ljava/io/File;

    .line 54
    const-string v0, "TnPerfService"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    .line 86
    const-string v5, "com.motorola.ccc.devicemanagement"

    const-string v6, "com.motorola.timeweatherwidget"

    const-string v1, "co.sitic.pp"

    const-string v2, "com.motorola.ccc.mainplm"

    const-string v3, "com.payjoy.access"

    const-string v4, "com.payjoy.status"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/perf/TnPerformanceService;->KEEP_ALIVE_APP_LIST:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 95
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 70
    const-wide/32 v0, 0x400000

    iput-wide v0, p0, Lcom/android/server/perf/TnPerformanceService;->MEM_4G:J

    .line 72
    const-wide/32 v0, 0x800000

    iput-wide v0, p0, Lcom/android/server/perf/TnPerformanceService;->MEM_8G:J

    .line 170
    new-instance v0, Lcom/android/server/perf/TnPerformanceService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/perf/TnPerformanceService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/perf/TnPerformanceService;)V

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mInitializeRunnable:Ljava/lang/Runnable;

    .line 96
    const-string v0, "TnPerfService"

    const-string v1, "Start performance service"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iput-object p1, p0, Lcom/android/server/perf/TnPerformanceService;->mContext:Landroid/content/Context;

    .line 99
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mBgHandler:Landroid/os/Handler;

    .line 100
    invoke-direct {p0}, Lcom/android/server/perf/TnPerformanceService;->loadConfig()V

    .line 101
    invoke-static {}, Lcom/android/server/perf/monitor/TopAppMonitor;->getInstance()Lcom/android/server/perf/monitor/TopAppMonitor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mTopAppMonitor:Lcom/android/server/perf/monitor/TopAppMonitor;

    .line 102
    invoke-static {}, Lcom/android/server/perf/monitor/CameraStateMonitor;->getInstance()Lcom/android/server/perf/monitor/CameraStateMonitor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mCameraStateMonitor:Lcom/android/server/perf/monitor/CameraStateMonitor;

    .line 103
    invoke-static {}, Lcom/android/server/perf/monitor/InteractionMonitor;->getInstance()Lcom/android/server/perf/monitor/InteractionMonitor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mInteractionMonitor:Lcom/android/server/perf/monitor/InteractionMonitor;

    .line 105
    new-instance v0, Lcom/android/server/perf/TnThermalPolicyManager;

    iget-object v1, p0, Lcom/android/server/perf/TnPerformanceService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/perf/TnPerformanceService;->mPerfConfig:Lcom/android/server/perf/config/PerfConfig;

    invoke-direct {v0, v1, p0, v2}, Lcom/android/server/perf/TnThermalPolicyManager;-><init>(Landroid/content/Context;Lcom/android/server/perf/TnPerformanceService;Lcom/android/server/perf/config/PerfConfig;)V

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mThermal:Lcom/android/server/perf/TnThermalPolicyManager;

    .line 106
    new-instance v0, Lcom/android/server/perf/TnRamBoostManager;

    iget-object v1, p0, Lcom/android/server/perf/TnPerformanceService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/perf/TnRamBoostManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mRamBoost:Lcom/android/server/perf/TnRamBoostManager;

    .line 107
    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 8

    .line 171
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 172
    .local v0, "am":Landroid/app/ActivityManager;
    if-nez v0, :cond_d

    .line 173
    return-void

    .line 176
    :cond_d
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 177
    .local v1, "meminfo":Landroid/app/ActivityManager$MemoryInfo;
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 178
    iget-wide v2, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v4, 0x400

    div-long/2addr v2, v4

    .line 179
    .local v2, "memSize":J
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Total mem "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "TnPerfService"

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    const/4 v4, 0x4

    .line 181
    .local v4, "memType":I
    const-wide/32 v5, 0x400000

    cmp-long v5, v2, v5

    if-gez v5, :cond_3c

    .line 182
    const/4 v4, 0x4

    goto :goto_45

    .line 183
    :cond_3c
    const-wide/32 v5, 0x800000

    cmp-long v5, v2, v5

    if-gez v5, :cond_45

    .line 184
    const/16 v4, 0x8

    .line 187
    :cond_45
    :goto_45
    invoke-direct {p0}, Lcom/android/server/perf/TnPerformanceService;->updateMaxCachedProcess()V

    .line 188
    return-void
.end method

.method private loadConfig()V
    .registers 3

    .line 157
    sget-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_FOR_SKU:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 158
    sget-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_FOR_SKU:Ljava/io/File;

    invoke-static {v0}, Lcom/android/server/perf/config/PerfConfig;->parse(Ljava/io/File;)Lcom/android/server/perf/config/PerfConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mPerfConfig:Lcom/android/server/perf/config/PerfConfig;

    goto :goto_32

    .line 159
    :cond_11
    sget-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_FOR_CARRIER:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 160
    sget-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_FOR_CARRIER:Ljava/io/File;

    invoke-static {v0}, Lcom/android/server/perf/config/PerfConfig;->parse(Ljava/io/File;)Lcom/android/server/perf/config/PerfConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mPerfConfig:Lcom/android/server/perf/config/PerfConfig;

    goto :goto_32

    .line 161
    :cond_22
    sget-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_COMMON:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 162
    sget-object v0, Lcom/android/server/perf/TnPerformanceService;->PERFORMANCE_CONFIG_COMMON:Ljava/io/File;

    invoke-static {v0}, Lcom/android/server/perf/config/PerfConfig;->parse(Ljava/io/File;)Lcom/android/server/perf/config/PerfConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mPerfConfig:Lcom/android/server/perf/config/PerfConfig;

    .line 165
    :cond_32
    :goto_32
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mPerfConfig:Lcom/android/server/perf/config/PerfConfig;

    if-nez v0, :cond_3d

    .line 166
    const-string v0, "TnPerfService"

    const-string v1, "Can\'t find performance configuration!!!"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :cond_3d
    return-void
.end method

.method private updateMaxCachedProcess()V
    .registers 14

    .line 191
    const-string v0, "persist.sys.zram_wb_enabled"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 192
    .local v0, "zramEnabled":Z
    const-string v2, "sys.ontim.cached_processes"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 193
    .local v2, "cacheProcProp":Ljava/lang/String;
    const-string v3, "persist.sys.zram_wb_size.user"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 194
    .local v3, "zramWbSize":Ljava/lang/String;
    const-string v4, "persist.sys.default_zram_wb_size"

    const-string v5, "0G"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 196
    .local v4, "defZramWbSize":Ljava/lang/String;
    if-nez v0, :cond_21

    .line 197
    const-string v3, "0G"

    goto :goto_28

    .line 198
    :cond_21
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 199
    move-object v3, v4

    .line 202
    :cond_28
    :goto_28
    sget-boolean v5, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    const-string v6, "TnPerfService"

    if-eqz v5, :cond_4e

    .line 203
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Cached process property: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " zmWb: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :cond_4e
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_aa

    .line 207
    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    :goto_5b
    if-ge v1, v7, :cond_aa

    aget-object v8, v5, v1

    .line 208
    .local v8, "config":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_66

    .line 209
    goto :goto_a7

    .line 212
    :cond_66
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 213
    invoke-virtual {v8, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_71

    .line 214
    goto :goto_a7

    .line 217
    :cond_71
    const-string v9, "\\|"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 218
    .local v9, "cacheCfg":[Ljava/lang/String;
    array-length v10, v9

    const/4 v11, 0x2

    if-eq v10, v11, :cond_7c

    .line 219
    goto :goto_a7

    .line 222
    :cond_7c
    const/4 v10, 0x1

    aget-object v10, v9, v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 224
    .local v10, "cacheNum":I
    :try_start_83
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v11

    invoke-interface {v11, v10}, Landroid/app/IActivityManager;->setProcessLimit(I)V

    .line 225
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Set cached process limit "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a0
    .catch Landroid/os/RemoteException; {:try_start_83 .. :try_end_a0} :catch_a1

    .line 228
    goto :goto_a7

    .line 226
    :catch_a1
    move-exception v11

    .line 227
    .local v11, "e":Landroid/os/RemoteException;
    const-string v12, "Failed to set cached process."

    invoke-static {v6, v12}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .end local v8    # "config":Ljava/lang/String;
    .end local v9    # "cacheCfg":[Ljava/lang/String;
    .end local v10    # "cacheNum":I
    .end local v11    # "e":Landroid/os/RemoteException;
    :goto_a7
    add-int/lit8 v1, v1, 0x1

    goto :goto_5b

    .line 231
    :cond_aa
    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hybridswap_stat_snap   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/perf/TnPerformanceService;->mRamBoost:Lcom/android/server/perf/TnRamBoostManager;

    invoke-virtual {v1}, Lcom/android/server/perf/TnRamBoostManager;->getRamBoostInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 241
    return-void
.end method

.method public dumpRamboostInfo(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 235
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/perf/TnPerformanceService;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 236
    return-void
.end method

.method public getKeepAliveApps()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 121
    sget-object v0, Lcom/android/server/perf/TnPerformanceService;->KEEP_ALIVE_APP_LIST:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/List;->of([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getNoKillCachePostBootDuration()J
    .registers 3

    .line 153
    const-wide/32 v0, 0xea60

    return-wide v0
.end method

.method public getNoKillCacheUntilBootCompleted()Z
    .registers 2

    .line 148
    const/4 v0, 0x1

    return v0
.end method

.method public onCameraStateChanged(Ljava/lang/String;I)V
    .registers 5
    .param p1, "clientName"    # Ljava/lang/String;
    .param p2, "state"    # I

    .line 134
    sget-boolean v0, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCameraStateChanged:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " state:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 136
    invoke-static {p2}, Lcom/android/server/perf/monitor/CameraStateMonitor;->cameraStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 135
    const-string v1, "TnPerfService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    :cond_2a
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mCameraStateMonitor:Lcom/android/server/perf/monitor/CameraStateMonitor;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/perf/monitor/CameraStateMonitor;->updateCameraState(Ljava/lang/String;I)V

    .line 139
    return-void
.end method

.method public onSystemReady()V
    .registers 5

    .line 111
    const-string v0, "TnPerfService"

    const-string v1, "onSystemReady"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mBgHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/perf/TnPerformanceService;->mInitializeRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 115
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mThermal:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-virtual {v0}, Lcom/android/server/perf/TnThermalPolicyManager;->onSystemReady()V

    .line 116
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mRamBoost:Lcom/android/server/perf/TnRamBoostManager;

    invoke-virtual {v0}, Lcom/android/server/perf/TnRamBoostManager;->onSystemReady()V

    .line 117
    return-void
.end method

.method public onTopActivityChanged(Lcom/android/server/wm/ActivityRecord;ZLjava/lang/String;I)V
    .registers 7
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "isTop"    # Z
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 126
    sget-boolean v0, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    if-eqz v0, :cond_30

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " isTop:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " userId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPerfService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    :cond_30
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mTopAppMonitor:Lcom/android/server/perf/monitor/TopAppMonitor;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/perf/monitor/TopAppMonitor;->updateTopApp(Lcom/android/server/wm/ActivityRecord;ZLjava/lang/String;I)V

    .line 130
    return-void
.end method

.method public setWindowManager(Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;)V
    .registers 3
    .param p1, "funs"    # Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    .line 143
    iget-object v0, p0, Lcom/android/server/perf/TnPerformanceService;->mInteractionMonitor:Lcom/android/server/perf/monitor/InteractionMonitor;

    invoke-virtual {v0, p1}, Lcom/android/server/perf/monitor/InteractionMonitor;->setWindowService(Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;)V

    .line 144
    return-void
.end method
