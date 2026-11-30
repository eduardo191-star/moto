.class public Lcom/android/server/perf/TnRamBoostManager;
.super Ljava/lang/Object;
.source "TnRamBoostManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;
    }
.end annotation


# static fields
.field private static final DEBUG:Z

.field private static final DEFAULT_MOTO_SWAP_SATE_UPDATE_THRESHOLD:J = 0x2ee0L

.field private static final FIELD_WB_DAILY:Ljava/lang/String; = "reclaimin_bytes_daily"

.field private static final FIELD_WB_STORED:Ljava/lang/String; = "stored_size"

.field private static final GET_MEMERY_PERIOD_MS:J = 0xea60L

.field private static final GET_THIRD_APP_PERIOD_MS:J = 0xea60L

.field private static final MOTO_SWAP_APP_PTAH:Ljava/lang/String; = "/dev/memcg/apps/"

.field private static final MOTO_SWAP_GLOBAL_SWAP_CTRL_PATH:Ljava/lang/String; = "/dev/memcg/memory.avail_buffers"

.field private static final MOTO_SWAP_MEMCG_SETUP_PATH:Ljava/lang/String; = "/dev/memcg/memory.swapd_mcgs_setup"

.field private static final MOTO_SWAP_PAUSE_SWAP_PATH:Ljava/lang/String; = "/sys/block/zram0/hybridswap_swapd_pause"

.field private static final MOTO_SWAP_QUOTA_PATH:Ljava/lang/String; = "/sys/block/zram0/hybridswap_quota_day"

.field private static final MOTO_SWAP_STAT_PATH:Ljava/lang/String; = "/sys/block/zram0/hybridswap_stat_snap"

.field private static final MOTO_SWAP_VERSION_PATH:Ljava/lang/String; = "/dev/memcg/memory.moto_swap_version"

.field private static final MSG_AI_CALCULATE:I = 0x4

.field private static final MSG_AI_ZRAM_REBOOT_AVAIL_MEMERY:I = 0x2

.field private static final MSG_AI_ZRAM_THIRD_APP_COUNT:I = 0x3

.field private static final MSG_RESET_TOUCH_STATE:I = 0x1

.field private static final PROP_DEFAULT_ZRAM_WB_SIZE:Ljava/lang/String; = "persist.sys.default_zram_wb_size"

.field private static final PROP_MOTO_SWAP_SUPPORT:Ljava/lang/String; = "ro.config.moto_swap_supported"

.field private static final PROP_REBOOT_AVAIL_RAM_SIZE:Ljava/lang/String; = "persist.sys.reboot_avail_ram_size"

.field private static final PROP_REBOOT_AVAIL_RAM_TEST_SIZE:Ljava/lang/String; = "persist.sys.reboot_avail_ram_size_test"

.field private static final PROP_THRID_APP_SIZE:Ljava/lang/String; = "persist.sys.third_app_size"

.field private static final PROP_THRID_APP_TEST_SIZE:Ljava/lang/String; = "persist.sys.third_app_size_test"

.field private static final PROP_ZRAM_WB_AI_ENABLED:Ljava/lang/String; = "persist.sys.zram_wb_ai_enabled"

.field private static final PROP_ZRAM_WB_AI_SIZE:Ljava/lang/String; = "persist.sys.zram_wb_size.ai"

.field private static final PROP_ZRAM_WB_ENABLED:Ljava/lang/String; = "persist.sys.zram_wb_enabled"

.field private static final PROP_ZRAM_WB_SIZE:Ljava/lang/String; = "persist.sys.zram_wb_size.user"

.field public static final TAG:Ljava/lang/String; = "TnRamBoostManager"


# instance fields
.field private mBgHandler:Landroid/os/Handler;

.field private final mCachedUids:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private final mDailyJobRunnable:Ljava/lang/Runnable;

.field private mEnabled:Z

.field private mFgHandler:Landroid/os/Handler;

.field private mIsScreenOff:Z

.field private mIsTouching:Z

.field private mLastTouchTime:J

.field private mMotoSwapSupported:Z

.field private mMotoSwapVersion:Ljava/lang/String;

.field private mRamSize:I

.field private mSwapPause:Z

.field private final mTopAppListener:Lcom/android/server/perf/monitor/TopAppListener;

.field private mTopAppObserver:Lcom/android/server/perf/monitor/TopAppMonitor;


# direct methods
.method public static synthetic $r8$lambda$C1vE2GOK5JaU7WRB2vDLMXHwAzk(Lcom/android/server/perf/TnRamBoostManager;Landroid/view/MotionEvent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/perf/TnRamBoostManager;->lambda$registerTouchListener$1(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WCGsJ--jy_AGimMlv_JU4wFIpxc(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->lambda$updateMotoSwapState$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$cZJ2Obe7fBR4cIBVWYyHkWM5aBM(Lcom/android/server/perf/TnRamBoostManager;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/perf/TnRamBoostManager;->lambda$new$0(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$exJ8WXMbcq58SLF5XjeFzhGge4A(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->lambda$scheduleDailyJob$2()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/server/perf/TnRamBoostManager;->mBgHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastTouchTime(Lcom/android/server/perf/TnRamBoostManager;)J
    .registers 3

    iget-wide v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mLastTouchTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fputmIsScreenOff(Lcom/android/server/perf/TnRamBoostManager;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsScreenOff:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsTouching(Lcom/android/server/perf/TnRamBoostManager;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsTouching:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mbootCompleted(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->bootCompleted()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcalculateAIValue(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->calculateAIValue()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetRebootAvailMem(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->getRebootAvailMem()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetThirdAppCount(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->getThirdAppCount()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetQuota(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->setQuota()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateMotoSwapState(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->updateMotoSwapState()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 59
    sget-boolean v0, Lcom/android/server/perf/TnPerformanceService;->DEBUG:Z

    sput-boolean v0, Lcom/android/server/perf/TnRamBoostManager;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mCachedUids:Ljava/util/HashMap;

    .line 103
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsTouching:Z

    .line 104
    iput-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsScreenOff:Z

    .line 232
    new-instance v1, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    iput-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mTopAppListener:Lcom/android/server/perf/monitor/TopAppListener;

    .line 347
    new-instance v1, Lcom/android/server/perf/TnRamBoostManager$4;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnRamBoostManager$4;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    iput-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mDailyJobRunnable:Ljava/lang/Runnable;

    .line 125
    iput-object p1, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    .line 126
    invoke-static {}, Lcom/android/server/FgThread;->getHandler()Landroid/os/Handler;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mFgHandler:Landroid/os/Handler;

    .line 127
    new-instance v1, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;

    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;-><init>(Lcom/android/server/perf/TnRamBoostManager;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mBgHandler:Landroid/os/Handler;

    .line 129
    invoke-static {}, Lcom/android/server/perf/monitor/TopAppMonitor;->getInstance()Lcom/android/server/perf/monitor/TopAppMonitor;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mTopAppObserver:Lcom/android/server/perf/monitor/TopAppMonitor;

    .line 130
    new-instance v1, Ljava/io/File;

    const-string v2, "/dev/memcg/memory.moto_swap_version"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 131
    const-string v1, "ro.config.moto_swap_supported"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_51

    const/4 v1, 0x1

    goto :goto_52

    :cond_51
    move v1, v0

    :goto_52
    iput-boolean v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mMotoSwapSupported:Z

    .line 132
    invoke-direct {p0, v2}, Lcom/android/server/perf/TnRamBoostManager;->readFileContents(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mMotoSwapVersion:Ljava/lang/String;

    .line 133
    const-string v1, "persist.sys.zram_wb_enabled"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mEnabled:Z

    .line 134
    return-void
.end method

.method private bootCompleted()V
    .registers 9

    .line 152
    const-string v0, "TnRamBoostManager"

    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->isZramWbEnabled()Z

    move-result v1

    if-eqz v1, :cond_e9

    .line 154
    const-string v1, "4GB"

    .line 156
    .local v1, "ramSize":Ljava/lang/String;
    :try_start_a
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 157
    .local v2, "meminfo":Landroid/app/ActivityManager$MemoryInfo;
    iget-object v3, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    const-class v4, Landroid/app/ActivityManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    .line 158
    .local v3, "am":Landroid/app/ActivityManager;
    invoke-virtual {v3, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 159
    iget-wide v4, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    long-to-double v4, v4

    const-wide/high16 v6, 0x4090000000000000L    # 1024.0

    div-double/2addr v4, v6

    div-double/2addr v4, v6

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    iput v4, p0, Lcom/android/server/perf/TnRamBoostManager;->mRamSize:I

    .line 160
    const-string v4, "%dGB"

    iget v5, p0, Lcom/android/server/perf/TnRamBoostManager;->mRamSize:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v1, v4

    .line 161
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Device ram size is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_52} :catch_54

    .line 164
    nop

    .end local v2    # "meminfo":Landroid/app/ActivityManager$MemoryInfo;
    .end local v3    # "am":Landroid/app/ActivityManager;
    goto :goto_5a

    .line 162
    :catch_54
    move-exception v2

    .line 163
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "Failed to get memory size!"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_5a
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->getZramWbSize()Ljava/lang/String;

    move-result-object v0

    const-string v2, "G"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit16 v0, v0, 0x400

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%dM"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 167
    .local v0, "wbSize":Ljava/lang/String;
    nop

    .line 168
    invoke-static {v1, v0}, Lcom/android/server/perf/ExtRamConfigs;->getMotoSwapMemcgConfigs(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 167
    const-string v3, "/dev/memcg/memory.swapd_mcgs_setup"

    invoke-direct {p0, v3, v2}, Lcom/android/server/perf/TnRamBoostManager;->writeSysFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    nop

    .line 170
    invoke-static {v1, v0}, Lcom/android/server/perf/ExtRamConfigs;->getMotoSwapWatermarks(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 169
    const-string v3, "/dev/memcg/memory.avail_buffers"

    invoke-direct {p0, v3, v2}, Lcom/android/server/perf/TnRamBoostManager;->writeSysFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    iget-object v2, p0, Lcom/android/server/perf/TnRamBoostManager;->mTopAppObserver:Lcom/android/server/perf/monitor/TopAppMonitor;

    iget-object v3, p0, Lcom/android/server/perf/TnRamBoostManager;->mTopAppListener:Lcom/android/server/perf/monitor/TopAppListener;

    invoke-virtual {v2, v3}, Lcom/android/server/perf/monitor/TopAppMonitor;->addListener(Ljava/lang/Object;)V

    .line 194
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 195
    .local v2, "interactiveIntent":Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 196
    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 197
    iget-object v3, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    new-instance v4, Lcom/android/server/perf/TnRamBoostManager$2;

    invoke-direct {v4, p0}, Lcom/android/server/perf/TnRamBoostManager$2;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 205
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->registerTouchListener()V

    .line 206
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->scheduleDailyJob()V

    .line 208
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->isZramWbAIEnabled()Z

    move-result v3

    if-eqz v3, :cond_e9

    .line 209
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 210
    .local v3, "filterPKG":Landroid/content/IntentFilter;
    const-string v4, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 211
    const-string v4, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 212
    const-string v4, "package"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 213
    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    new-instance v5, Lcom/android/server/perf/TnRamBoostManager$3;

    invoke-direct {v5, p0}, Lcom/android/server/perf/TnRamBoostManager$3;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 224
    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager;->mBgHandler:Landroid/os/Handler;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_e9

    .line 225
    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager;->mBgHandler:Landroid/os/Handler;

    const-wide/32 v6, 0xea60

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 230
    .end local v0    # "wbSize":Ljava/lang/String;
    .end local v1    # "ramSize":Ljava/lang/String;
    .end local v2    # "interactiveIntent":Landroid/content/IntentFilter;
    .end local v3    # "filterPKG":Landroid/content/IntentFilter;
    :cond_e9
    return-void
.end method

.method private calculateAIValue()V
    .registers 14

    .line 495
    const-string v0, "G"

    const-string v1, "TnRamBoostManager"

    const/4 v2, 0x0

    .line 496
    .local v2, "thirdAppSize":I
    const-wide/16 v3, 0x0

    .line 497
    .local v3, "availMem":D
    :try_start_7
    const-string v5, "persist.sys.third_app_size_test"

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 498
    .local v5, "thirdAppSizeForTest":Ljava/lang/String;
    const-string v7, "persist.sys.reboot_avail_ram_size_test"

    invoke-static {v7, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 499
    .local v7, "availMemForTest":Ljava/lang/String;
    invoke-direct {p0, v5}, Lcom/android/server/perf/TnRamBoostManager;->parseInt(Ljava/lang/String;)I

    move-result v8

    move v2, v8

    .line 500
    invoke-direct {p0, v7}, Lcom/android/server/perf/TnRamBoostManager;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    move-wide v3, v8

    .line 501
    const-wide/16 v8, 0x0

    if-gtz v2, :cond_43

    cmpl-double v10, v3, v8

    if-lez v10, :cond_27

    goto :goto_43

    .line 504
    :cond_27
    const-string v10, "use real value"

    invoke-static {v1, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    const-string v10, "persist.sys.third_app_size"

    invoke-static {v10, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 506
    .local v10, "appCount":Ljava/lang/String;
    const-string v11, "persist.sys.reboot_avail_ram_size"

    invoke-static {v11, v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 507
    .local v6, "memValue":Ljava/lang/String;
    invoke-direct {p0, v10}, Lcom/android/server/perf/TnRamBoostManager;->parseInt(Ljava/lang/String;)I

    move-result v11

    move v2, v11

    .line 508
    invoke-direct {p0, v6}, Lcom/android/server/perf/TnRamBoostManager;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11

    move-wide v3, v11

    goto :goto_48

    .line 502
    .end local v6    # "memValue":Ljava/lang/String;
    .end local v10    # "appCount":Ljava/lang/String;
    :cond_43
    :goto_43
    const-string v6, "use test value"

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    :goto_48
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "thirdAppSize:"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, "  availMem:"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    if-gez v2, :cond_6e

    cmpl-double v6, v3, v8

    if-lez v6, :cond_109

    .line 512
    :cond_6e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "mRamSize:"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v10, p0, Lcom/android/server/perf/TnRamBoostManager;->mRamSize:I

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    const/4 v6, 0x0

    .line 514
    .local v6, "aiValue":I
    iget v10, p0, Lcom/android/server/perf/TnRamBoostManager;->mRamSize:I

    const/4 v11, 0x2

    if-gt v10, v11, :cond_a8

    .line 515
    const/4 v6, 0x1

    .line 516
    const/16 v10, 0xa

    if-lt v2, v10, :cond_96

    .line 517
    const/4 v6, 0x2

    .line 520
    :cond_96
    if-nez v2, :cond_99

    .line 521
    const/4 v6, 0x2

    .line 524
    :cond_99
    cmpl-double v8, v3, v8

    if-lez v8, :cond_d7

    const-wide v8, 0x3fe8f5c28f5c28f6L    # 0.78

    cmpg-double v8, v3, v8

    if-gtz v8, :cond_d7

    .line 525
    const/4 v6, 0x2

    goto :goto_d7

    .line 527
    :cond_a8
    iget v10, p0, Lcom/android/server/perf/TnRamBoostManager;->mRamSize:I

    const/4 v11, 0x4

    const/16 v12, 0x14

    if-gt v10, v11, :cond_c5

    .line 528
    const/4 v6, 0x2

    .line 529
    if-le v2, v12, :cond_b3

    .line 530
    const/4 v6, 0x4

    .line 532
    :cond_b3
    if-nez v2, :cond_b6

    .line 533
    const/4 v6, 0x4

    .line 536
    :cond_b6
    cmpl-double v8, v3, v8

    if-lez v8, :cond_d7

    const-wide v8, 0x3ffccccccccccccdL    # 1.8

    cmpg-double v8, v3, v8

    if-gez v8, :cond_d7

    .line 537
    const/4 v6, 0x4

    goto :goto_d7

    .line 540
    :cond_c5
    const/4 v6, 0x2

    .line 541
    if-lt v2, v12, :cond_c9

    .line 542
    const/4 v6, 0x4

    .line 544
    :cond_c9
    if-nez v2, :cond_cc

    .line 545
    const/4 v6, 0x4

    .line 548
    :cond_cc
    cmpl-double v8, v3, v8

    if-lez v8, :cond_d7

    const-wide/high16 v8, 0x4014000000000000L    # 5.0

    cmpg-double v8, v3, v8

    if-gtz v8, :cond_d7

    .line 549
    const/4 v6, 0x4

    .line 552
    :cond_d7
    :goto_d7
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ai value:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    if-lez v6, :cond_109

    .line 554
    const-string v8, "persist.sys.zram_wb_size.ai"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_109
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_109} :catch_10a

    .line 559
    .end local v2    # "thirdAppSize":I
    .end local v3    # "availMem":D
    .end local v5    # "thirdAppSizeForTest":Ljava/lang/String;
    .end local v6    # "aiValue":I
    .end local v7    # "availMemForTest":Ljava/lang/String;
    :cond_109
    goto :goto_110

    .line 557
    :catch_10a
    move-exception v0

    .line 558
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "calculateAIValue Exception"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 560
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_110
    return-void
.end method

.method private checkStorageRequirement()V
    .registers 8

    .line 292
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->isZramWbEnabled()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 293
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    .line 294
    .local v0, "dataDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v1

    .line 295
    .local v1, "freeStorage":J
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->getZramWbSize()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/perf/TnRamBoostManager;->getStorageRequirement(Ljava/lang/String;)J

    move-result-wide v3

    .line 296
    .local v3, "requiredSize":J
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkStorageRequirement: free: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " required: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "TnRamBoostManager"

    invoke-static {v6, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    cmp-long v5, v1, v3

    if-gez v5, :cond_48

    .line 299
    const-string v5, "checkStorageRequirement: Disable Zram wb as free space is low"

    invoke-static {v6, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    const/4 v5, 0x0

    invoke-direct {p0, v5}, Lcom/android/server/perf/TnRamBoostManager;->setZramWbEnabled(Z)V

    .line 301
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->sendZramOffNotification()V

    .line 304
    .end local v0    # "dataDir":Ljava/io/File;
    .end local v1    # "freeStorage":J
    .end local v3    # "requiredSize":J
    :cond_48
    return-void
.end method

.method private getRebootAvailMem()V
    .registers 8

    .line 461
    const-string v0, "TnRamBoostManager"

    :try_start_2
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 462
    .local v1, "meminfo":Landroid/app/ActivityManager$MemoryInfo;
    iget-object v2, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    const-class v3, Landroid/app/ActivityManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    .line 463
    .local v2, "am":Landroid/app/ActivityManager;
    invoke-virtual {v2, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 464
    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    long-to-double v3, v3

    const-wide/high16 v5, 0x4090000000000000L    # 1024.0

    div-double/2addr v3, v5

    div-double/2addr v3, v5

    div-double/2addr v3, v5

    .line 465
    .local v3, "availMem":D
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "availGb:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    const-string v5, "persist.sys.reboot_avail_ram_size"

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3b} :catch_3c

    .line 469
    .end local v1    # "meminfo":Landroid/app/ActivityManager$MemoryInfo;
    .end local v2    # "am":Landroid/app/ActivityManager;
    .end local v3    # "availMem":D
    goto :goto_42

    .line 467
    :catch_3c
    move-exception v1

    .line 468
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "getRebootAvailMem Exception"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 470
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_42
    return-void
.end method

.method private getStorageRequirement(Ljava/lang/String;)J
    .registers 12
    .param p1, "zram_wb_size"    # Ljava/lang/String;

    .line 329
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    .line 330
    .local v0, "dataDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v1

    const-wide/16 v3, 0x14

    div-long/2addr v1, v3

    .line 332
    .local v1, "reserved":J
    if-eqz p1, :cond_54

    const-string v3, "G"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_54

    .line 333
    const-wide/16 v4, 0x0

    .line 335
    .local v4, "size":J
    :try_start_17
    const-string v6, ""

    invoke-virtual {p1, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_21} :catch_28

    const-wide/16 v8, 0x400

    mul-long/2addr v6, v8

    mul-long/2addr v6, v8

    mul-long v4, v6, v8

    goto :goto_29

    .line 336
    :catch_28
    move-exception v3

    :goto_29
    nop

    .line 337
    iget-boolean v3, p0, Lcom/android/server/perf/TnRamBoostManager;->mMotoSwapSupported:Z

    if-eqz v3, :cond_31

    .line 339
    const-wide/16 v6, 0x3

    div-long/2addr v4, v6

    .line 341
    :cond_31
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getStorageRequirement: reserved: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " wbsize: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "TnRamBoostManager"

    invoke-static {v6, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    add-long/2addr v1, v4

    .line 344
    .end local v4    # "size":J
    :cond_54
    return-wide v1
.end method

.method private getThirdAppCount()V
    .registers 7

    .line 475
    :try_start_0
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    .line 476
    .local v0, "installedApps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    const/4 v1, 0x0

    .line 477
    .local v1, "count":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 479
    .local v3, "app":Landroid/content/pm/ApplicationInfo;
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v5, 0x800000

    and-int/2addr v4, v5

    if-nez v4, :cond_24

    goto :goto_10

    .line 481
    :cond_24
    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v4, v4, 0x1

    if-nez v4, :cond_32

    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_32

    .line 484
    add-int/lit8 v1, v1, 0x1

    .line 486
    .end local v3    # "app":Landroid/content/pm/ApplicationInfo;
    :cond_32
    goto :goto_10

    .line 487
    :cond_33
    const-string v2, "persist.sys.third_app_size"

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3c} :catch_3d

    .line 490
    .end local v0    # "installedApps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    .end local v1    # "count":I
    goto :goto_45

    .line 488
    :catch_3d
    move-exception v0

    .line 489
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "TnRamBoostManager"

    const-string v2, "getThirdAppCount Exception"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 491
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_45
    return-void
.end method

.method private varargs getWriteBackStats([Ljava/lang/String;)[Ljava/lang/String;
    .registers 13
    .param p1, "fields"    # [Ljava/lang/String;

    .line 567
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    .line 569
    .local v0, "values":[Ljava/lang/String;
    const-string v1, "/sys/block/zram0/hybridswap_stat_snap"

    invoke-direct {p0, v1}, Lcom/android/server/perf/TnRamBoostManager;->readFileContents(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 570
    .local v1, "stats":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 571
    const-string v2, "TnRamBoostManager"

    const-string v3, "Failed to get writeback stats"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    return-object v0

    .line 575
    :cond_17
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 576
    .local v2, "statsMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 577
    .local v3, "splitStats":[Ljava/lang/String;
    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_25
    if-ge v6, v4, :cond_59

    aget-object v7, v3, v6

    .line 578
    .local v7, "info":Ljava/lang/String;
    const-string v8, ":\\s+"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 579
    .local v8, "line":[Ljava/lang/String;
    const/4 v9, 0x1

    aget-object v9, v8, v9

    .line 580
    .local v9, "data":Ljava/lang/String;
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_3b

    .line 581
    const-string v9, "0"

    goto :goto_51

    .line 583
    :cond_3b
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 584
    const-string v10, "KB"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_51

    .line 585
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, -0x3

    invoke-virtual {v9, v5, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 588
    :cond_51
    :goto_51
    aget-object v10, v8, v5

    invoke-interface {v2, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 577
    .end local v7    # "info":Ljava/lang/String;
    .end local v8    # "line":[Ljava/lang/String;
    .end local v9    # "data":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_25

    .line 591
    :cond_59
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_5a
    array-length v5, p1

    if-ge v4, v5, :cond_72

    .line 592
    aget-object v5, p1, v4

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 593
    .local v5, "data":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6d

    .line 594
    const-string v5, "0"

    .line 596
    :cond_6d
    aput-object v5, v0, v4

    .line 591
    .end local v5    # "data":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_5a

    .line 598
    .end local v4    # "i":I
    :cond_72
    return-object v0
.end method

.method private getZramWbSize()Ljava/lang/String;
    .registers 4

    .line 395
    const-string v0, "persist.sys.zram_wb_size.user"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 396
    .local v0, "size":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, "persist.sys.default_zram_wb_size"

    const-string v2, "4G"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_18

    :cond_17
    move-object v1, v0

    :goto_18
    return-object v1
.end method

.method private isZramWbAIEnabled()Z
    .registers 3

    .line 284
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->isZramWbEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 285
    const-string v0, "persist.sys.zram_wb_ai_enabled"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    .line 287
    :cond_e
    return v1
.end method

.method private isZramWbEnabled()Z
    .registers 2

    .line 280
    iget-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mMotoSwapSupported:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mEnabled:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private synthetic lambda$new$0(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 8
    .param p1, "appState"    # Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->userId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 234
    .local v0, "key":Ljava/lang/String;
    const/4 v1, 0x0

    .line 235
    .local v1, "uid":I
    iget-object v2, p0, Lcom/android/server/perf/TnRamBoostManager;->mCachedUids:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "TnRamBoostManager"

    if-nez v2, :cond_50

    .line 237
    :try_start_26
    iget-object v2, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 238
    .local v2, "pm":Landroid/content/pm/PackageManager;
    iget-object v4, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    iget v5, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->userId:I

    invoke-virtual {v2, v4, v5}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;I)I

    move-result v4
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_34} :catch_36

    move v1, v4

    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    goto :goto_4f

    .line 239
    :catch_36
    move-exception v2

    .line 240
    .local v2, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "uid not found for:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_4f
    goto :goto_5c

    .line 243
    :cond_50
    iget-object v2, p0, Lcom/android/server/perf/TnRamBoostManager;->mCachedUids:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 245
    :goto_5c
    if-nez v1, :cond_5f

    return-void

    .line 247
    :cond_5f
    sget-boolean v2, Lcom/android/server/perf/TnRamBoostManager;->DEBUG:Z

    if-eqz v2, :cond_91

    .line 248
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateAppMemScore: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " uid:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " isTop:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v4, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->isTop:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    :cond_91
    iget-boolean v2, p1, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;->isTop:Z

    invoke-direct {p0, v2, v1}, Lcom/android/server/perf/TnRamBoostManager;->updateAppMemScore(ZI)V

    .line 251
    return-void
.end method

.method private synthetic lambda$registerTouchListener$1(Landroid/view/MotionEvent;)V
    .registers 6
    .param p1, "motionEvent"    # Landroid/view/MotionEvent;

    .line 256
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_7

    .line 257
    return-void

    .line 260
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mLastTouchTime:J

    .line 261
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsTouching:Z

    .line 263
    iget-boolean v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mSwapPause:Z

    if-nez v1, :cond_17

    .line 264
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->updateMotoSwapState()V

    .line 267
    :cond_17
    iget-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mBgHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-nez v1, :cond_26

    .line 268
    iget-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mBgHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x2ee0

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 271
    :cond_26
    return-void
.end method

.method private synthetic lambda$scheduleDailyJob$2()V
    .registers 1

    .line 374
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->setQuota()V

    .line 375
    return-void
.end method

.method private synthetic lambda$updateMotoSwapState$3()V
    .registers 3

    .line 401
    sget-boolean v0, Lcom/android/server/perf/TnRamBoostManager;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateMotoSwapState: isTouching:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsTouching:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " isScreenOff:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsScreenOff:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnRamBoostManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :cond_2a
    iget-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsTouching:Z

    if-nez v0, :cond_35

    iget-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mIsScreenOff:Z

    if-eqz v0, :cond_33

    goto :goto_35

    :cond_33
    const/4 v0, 0x0

    goto :goto_36

    :cond_35
    :goto_35
    const/4 v0, 0x1

    :goto_36
    iput-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mSwapPause:Z

    .line 409
    iget-boolean v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mSwapPause:Z

    if-eqz v0, :cond_3f

    const-string v0, "1"

    goto :goto_41

    :cond_3f
    const-string v0, "0"

    :goto_41
    const-string v1, "/sys/block/zram0/hybridswap_swapd_pause"

    invoke-direct {p0, v1, v0}, Lcom/android/server/perf/TnRamBoostManager;->writeSysFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    return-void
.end method

.method private parseDouble(Ljava/lang/String;)D
    .registers 7
    .param p1, "str"    # Ljava/lang/String;

    .line 644
    const-wide/16 v0, 0x0

    .line 645
    .local v0, "d":D
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 646
    return-wide v0

    .line 649
    :cond_9
    :try_start_9
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2
    :try_end_d
    .catch Ljava/lang/NumberFormatException; {:try_start_9 .. :try_end_d} :catch_f

    move-wide v0, v2

    .line 652
    goto :goto_28

    .line 650
    :catch_f
    move-exception v2

    .line 651
    .local v2, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "parseDouble:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TnRamBoostManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :goto_28
    return-wide v0
.end method

.method private parseInt(Ljava/lang/String;)I
    .registers 6
    .param p1, "str"    # Ljava/lang/String;

    .line 657
    const/4 v0, 0x0

    .line 658
    .local v0, "d":I
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 659
    return v0

    .line 663
    :cond_8
    :try_start_8
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_10
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_10} :catch_12

    move v0, v1

    .line 666
    goto :goto_2b

    .line 664
    :catch_12
    move-exception v1

    .line 665
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "parseDouble:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TnRamBoostManager"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :goto_2b
    return v0
.end method

.method private readFileContents(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "path"    # Ljava/lang/String;

    .line 629
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 630
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "TnRamBoostManager"

    const/4 v3, 0x0

    if-nez v1, :cond_25

    .line 631
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " not found"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 632
    return-object v3

    .line 636
    :cond_25
    const/4 v1, 0x0

    :try_start_26
    invoke-static {v0, v1, v3}, Landroid/os/FileUtils;->readTextFile(Ljava/io/File;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_2a} :catch_2b

    return-object v1

    .line 637
    :catch_2b
    move-exception v1

    .line 638
    .local v1, "e":Ljava/io/IOException;
    const-string v4, "Failed to read file:"

    invoke-static {v2, v4, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 639
    return-object v3
.end method

.method private registerTouchListener()V
    .registers 4

    .line 254
    invoke-static {}, Lcom/android/server/perf/monitor/InteractionMonitor;->getInstance()Lcom/android/server/perf/monitor/InteractionMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/perf/monitor/InteractionMonitor;->getWindowService()Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    move-result-object v0

    .line 255
    .local v0, "wm":Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;
    new-instance v1, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;->registerPointerEventListener(Landroid/view/WindowManagerPolicyConstants$PointerEventListener;I)V

    .line 272
    return-void
.end method

.method private reportWriteBackStats()V
    .registers 9

    .line 602
    const-string v0, "reclaimin_bytes_daily"

    const-string v1, "stored_size"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/perf/TnRamBoostManager;->getWriteBackStats([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 603
    .local v0, "wbStats":[Ljava/lang/String;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 604
    .local v1, "dailyWb":J
    const/4 v3, 0x1

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 605
    .local v3, "storedSize":J
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->getZramWbSize()Ljava/lang/String;

    move-result-object v5

    .line 607
    .local v5, "zramwbSize":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ZramWb Daily Stats:\ndaily_wb:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " KB\nstored_size:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " KB"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "TnRamBoostManager"

    invoke-static {v7, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    invoke-static {}, Lcom/ape/smartlab/tracker/SmartLabEvent;->isSupport()Z

    move-result v6

    if-eqz v6, :cond_6c

    .line 612
    new-instance v6, Lcom/ape/smartlab/tracker/SmartLabEvent;

    const v7, 0x2fcd8c8e

    invoke-direct {v6, v7}, Lcom/ape/smartlab/tracker/SmartLabEvent;-><init>(I)V

    .line 613
    .local v6, "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    const-string v7, "dailywb"

    invoke-virtual {v6, v7, v1, v2}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 614
    const-string v7, "storedsize"

    invoke-virtual {v6, v7, v3, v4}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;J)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 615
    const-string v7, "zramwbsize"

    invoke-virtual {v6, v7, v5}, Lcom/ape/smartlab/tracker/SmartLabEvent;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/ape/smartlab/tracker/SmartLabEvent;

    .line 616
    iget-object v7, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/ape/smartlab/tracker/SmartLabEvent;->apply(Landroid/content/Context;)Z

    .line 618
    .end local v6    # "event":Lcom/ape/smartlab/tracker/SmartLabEvent;
    :cond_6c
    return-void
.end method

.method private scheduleDailyJob()V
    .registers 16

    .line 373
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 377
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 380
    .local v0, "now":J
    const/16 v2, 0x5a0

    .line 382
    .local v2, "period":I
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    .line 383
    .local v3, "cal":Ljava/util/Calendar;
    invoke-virtual {v3, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 384
    const/16 v4, 0xb

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/util/Calendar;->set(II)V

    .line 385
    const/16 v4, 0x1e

    const/16 v5, 0xc

    invoke-virtual {v3, v5, v4}, Ljava/util/Calendar;->set(II)V

    .line 386
    const/16 v4, 0x5a0

    invoke-virtual {v3, v5, v4}, Ljava/util/Calendar;->add(II)V

    .line 387
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    const-wide/32 v6, 0xea60

    div-long/2addr v4, v6

    .line 389
    .local v4, "delay":J
    const/4 v6, 0x1

    invoke-static {v6}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v6

    .line 390
    .local v6, "scheduler":Ljava/util/concurrent/ScheduledExecutorService;
    iget-object v9, p0, Lcom/android/server/perf/TnRamBoostManager;->mDailyJobRunnable:Ljava/lang/Runnable;

    const-wide/16 v12, 0x5a0

    sget-object v14, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    move-object v8, v6

    move-wide v10, v4

    invoke-interface/range {v8 .. v14}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 391
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Next daily job scheduled in "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " minutes"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "TnRamBoostManager"

    invoke-static {v8, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    return-void
.end method

.method private sendZramOffNotification()V
    .registers 7

    .line 307
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 308
    .local v0, "notificationManager":Landroid/app/NotificationManager;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 309
    .local v1, "extras":Landroid/os/Bundle;
    iget-object v2, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    .line 310
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x1040456

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 309
    const-string v3, "android.substName"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    new-instance v2, Landroid/app/Notification$Builder;

    iget-object v3, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/android/internal/notification/SystemNotificationChannels;->ALERTS:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 314
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 315
    const v4, 0x1080590

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    .line 317
    const v5, 0x1040a9b

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    .line 318
    const v5, 0x1040a9a

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 320
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 321
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 322
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 323
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 324
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    .line 325
    .local v2, "notification":Landroid/app/Notification;
    const-string v3, "TnRamBoostManager"

    const/16 v4, 0x17

    invoke-virtual {v0, v3, v4, v2}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    .line 326
    return-void
.end method

.method private setQuota()V
    .registers 5

    .line 355
    const-string v0, "Execute daily job"

    const-string v1, "TnRamBoostManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    const-string v0, "persist.sys.zram_wb_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 360
    .local v0, "enabled":Z
    :try_start_e
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->reportWriteBackStats()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_12

    .line 363
    goto :goto_18

    .line 361
    :catch_12
    move-exception v2

    .line 362
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "Exception during mDailyJobRunnable"

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 366
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_18
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->isZramWbEnabled()Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 367
    const-string v2, "Reset quota"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    const-wide/32 v1, 0x40000000

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "/sys/block/zram0/hybridswap_quota_day"

    invoke-direct {p0, v2, v1}, Lcom/android/server/perf/TnRamBoostManager;->writeSysFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    :cond_2f
    return-void
.end method

.method private setZramWbEnabled(Z)V
    .registers 4
    .param p1, "enable"    # Z

    .line 275
    const-string v0, "persist.sys.zram_wb_enabled"

    invoke-static {p1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    iput-boolean p1, p0, Lcom/android/server/perf/TnRamBoostManager;->mEnabled:Z

    .line 277
    return-void
.end method

.method private updateAppMemScore(ZI)V
    .registers 5
    .param p1, "isTop"    # Z
    .param p2, "uid"    # I

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/dev/memcg/apps/uid_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/memory.app_score"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_1e

    const-string v1, "100"

    goto :goto_20

    :cond_1e
    const-string v1, "600"

    :goto_20
    invoke-direct {p0, v0, v1}, Lcom/android/server/perf/TnRamBoostManager;->writeSysFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    return-void
.end method

.method private updateMotoSwapState()V
    .registers 3

    .line 400
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mFgHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 411
    return-void
.end method

.method private writeSysFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 622
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p2}, Landroid/os/FileUtils;->stringToFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    .line 625
    goto :goto_22

    .line 623
    :catch_9
    move-exception v0

    .line 624
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to write to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnRamBoostManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    .end local v0    # "e":Ljava/io/IOException;
    :goto_22
    return-void
.end method


# virtual methods
.method public getRamBoostInfo()Ljava/lang/String;
    .registers 2

    .line 563
    const-string v0, "/sys/block/zram0/hybridswap_stat_snap"

    invoke-direct {p0, v0}, Lcom/android/server/perf/TnRamBoostManager;->readFileContents(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onSystemReady()V
    .registers 5

    .line 137
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->checkStorageRequirement()V

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RAMBoost supported:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mMotoSwapSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " version:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mMotoSwapVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " wbEnable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/server/perf/TnRamBoostManager;->mEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 141
    invoke-direct {p0}, Lcom/android/server/perf/TnRamBoostManager;->getZramWbSize()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    const-string v1, "TnRamBoostManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/perf/TnRamBoostManager$1;

    invoke-direct {v1, p0}, Lcom/android/server/perf/TnRamBoostManager$1;-><init>(Lcom/android/server/perf/TnRamBoostManager;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BOOT_COMPLETED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 149
    return-void
.end method
