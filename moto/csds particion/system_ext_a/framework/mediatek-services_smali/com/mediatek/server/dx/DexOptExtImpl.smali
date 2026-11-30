.class public Lcom/mediatek/server/dx/DexOptExtImpl;
.super Lcom/mediatek/dx/DexOptExt;
.source "DexOptExtImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/dx/DexOptExtImpl$DexOptExtHandler;
    }
.end annotation


# static fields
.field private static final BLOCK_CHECK_POINT:Ljava/lang/String; = "performDexOpt"

.field private static final CMDLINE_OUT:[I

.field private static final COMPILERFILTER_SPEED_PROFILE:Ljava/lang/String; = "speed-profile"

.field private static final DEX2OAT_CPU_SET:Ljava/lang/String;

.field private static final DEX2OAT_THREADS:Ljava/lang/String;

.field private static final DEX_OPT_INTERVAL_MS:I = 0x32

.field private static final MAX_RETRIES:I = 0x5

.field private static final MAX_TRY_COUNTS:I = 0x4

.field private static final MSG_BASE:I = 0x2710

.field private static final MSG_DO_DEXOPT:I = 0x2712

.field private static final MSG_ON_PROCESS_START:I = 0x2711

.field private static final PIDS_OF_INTREST:[Ljava/lang/String;

.field private static final PROPERTY_AGGRESSIVE_DEX2OAT_CPU_SET:Ljava/lang/String;

.field private static final PROPERTY_AGGRESSIVE_DEX2OAT_THREADS:Ljava/lang/String;

.field private static final PROPERTY_FEATURE_ENABLE:Ljava/lang/String; = "pm.dexopt.aggressive_dex2oat.enable"

.field private static final PROPERTY_TRY_INTERVAL:Ljava/lang/String; = "pm.dexopt.aggressive_dex2oat.interval"

.field private static final REASON_AGRESSIVE:I = 0x3e8

.field private static final RETRY_DELAY_MS:J = 0x3e8L

.field private static final TAG:Ljava/lang/String; = "DexOptExtImpl"

.field private static final THREAD_NAME_SPEEDUP:Ljava/lang/String; = "DexoptExtSpeedup"

.field private static final TRY_DEX2OAT_INTERVAL_MS:I = 0x2bf20

.field private static lock:Ljava/lang/Object;

.field private static sInstance:Lcom/mediatek/server/dx/DexOptExtImpl;

.field private static sIsEnable:Z


# instance fields
.field private mCurDex2oatThread:Ljava/lang/Thread;

.field private mDexoptExtHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mLastDex2oatTime:J

.field private mLastKillDex2oatTime:J

.field private mMointorPkgs:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMointorPkgsLock:Ljava/lang/Object;

.field private mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

.field private mRcvNotifyThread:Ljava/lang/Thread;

.field private mTryDex2oatInterval:I


# direct methods
.method static bridge synthetic -$$Nest$mhandleDoDexopt(Lcom/mediatek/server/dx/DexOptExtImpl;Landroid/os/Message;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/server/dx/DexOptExtImpl;->handleDoDexopt(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleProcessStart(Lcom/mediatek/server/dx/DexOptExtImpl;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/server/dx/DexOptExtImpl;->handleProcessStart(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misBlockedInDexopt(Lcom/mediatek/server/dx/DexOptExtImpl;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->isBlockedInDexopt()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mkillIfIsDex2oat(Lcom/mediatek/server/dx/DexOptExtImpl;ILjava/lang/String;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/server/dx/DexOptExtImpl;->killIfIsDex2oat(ILjava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetPIDS_OF_INTREST()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PIDS_OF_INTREST:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smreadCmdlineFromProcfs(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->readCmdlineFromProcfs(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 49
    nop

    .line 50
    const-string v0, "ro.vendor.dex2oat-aggressive-cpu-set"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_CPU_SET:Ljava/lang/String;

    .line 51
    nop

    .line 52
    const-string v0, "ro.vendor.dex2oat-aggressive-threads"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_THREADS:Ljava/lang/String;

    .line 53
    const-string v0, "dalvik.vm.dex2oat-cpu-set"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->DEX2OAT_CPU_SET:Ljava/lang/String;

    .line 54
    const-string v0, "dalvik.vm.dex2oat-threads"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->DEX2OAT_THREADS:Ljava/lang/String;

    .line 59
    const-string v0, "pm.dexopt.aggressive_dex2oat.enable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_30

    sget-boolean v0, Landroid/os/Build;->IS_ENG:Z

    if-nez v0, :cond_30

    const/4 v1, 0x1

    :cond_30
    sput-boolean v1, Lcom/mediatek/server/dx/DexOptExtImpl;->sIsEnable:Z

    .line 61
    const/16 v0, 0x1000

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->CMDLINE_OUT:[I

    .line 62
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->sInstance:Lcom/mediatek/server/dx/DexOptExtImpl;

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->lock:Ljava/lang/Object;

    .line 74
    const-string v0, "/apex/com.android.art/bin/dex2oat32"

    const-string v1, "/apex/com.android.art/bin/dex2oat64"

    const-string v2, "/system/bin/installd"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PIDS_OF_INTREST:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    .line 81
    invoke-direct {p0}, Lcom/mediatek/dx/DexOptExt;-><init>()V

    .line 64
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mRcvNotifyThread:Ljava/lang/Thread;

    .line 65
    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mCurDex2oatThread:Ljava/lang/Thread;

    .line 68
    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    .line 69
    const v0, 0x2bf20

    iput v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mTryDex2oatInterval:I

    .line 70
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastDex2oatTime:J

    .line 71
    iput-wide v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastKillDex2oatTime:J

    .line 72
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgs:Ljava/util/HashSet;

    .line 73
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgsLock:Ljava/lang/Object;

    .line 82
    const-string v1, "pm.dexopt.aggressive_dex2oat.interval"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediatek/server/dx/DexOptExtImpl;->setTryDex2oatInterval(I)V

    .line 84
    invoke-virtual {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->isDexOptExtEnable()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 85
    invoke-direct {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->initHandlerAndStartHandlerThread()V

    .line 86
    :cond_35
    return-void
.end method

.method private addPkgToMonitor(Ljava/lang/String;)V
    .registers 4
    .param p1, "pkg"    # Ljava/lang/String;

    .line 318
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 319
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgs:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 320
    monitor-exit v0

    .line 321
    return-void

    .line 320
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method private checkAndWait()V
    .registers 11

    .line 176
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 177
    .local v0, "now":J
    const-wide/16 v2, 0x32

    .line 181
    .local v2, "duration":J
    iget-wide v4, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastKillDex2oatTime:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_47

    .line 184
    iget-wide v4, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastKillDex2oatTime:J

    sub-long v4, v0, v4

    const-wide/32 v8, 0x94ed0

    sub-long/2addr v8, v4

    .line 185
    .end local v2    # "duration":J
    .local v8, "duration":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "last killed at:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastKillDex2oatTime:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " now:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " duration:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DexOptExtImpl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iput-wide v6, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastKillDex2oatTime:J

    goto :goto_4e

    .line 189
    .end local v8    # "duration":J
    .restart local v2    # "duration":J
    :cond_47
    iget-wide v4, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastDex2oatTime:J

    sub-long v4, v0, v4

    const-wide/16 v8, 0x32

    sub-long/2addr v8, v4

    .line 191
    .end local v2    # "duration":J
    .restart local v8    # "duration":J
    :goto_4e
    cmp-long v2, v8, v6

    if-lez v2, :cond_55

    .line 192
    invoke-static {v8, v9}, Landroid/os/SystemClock;->sleep(J)V

    .line 193
    :cond_55
    return-void
.end method

.method private getFirstCodeIsa(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
    .registers 6
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;

    .line 306
    const/4 v0, 0x0

    .line 307
    .local v0, "isa":Ljava/lang/String;
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->primaryCpuAbi:Ljava/lang/String;

    iget-object v2, p1, Landroid/content/pm/ApplicationInfo;->secondaryCpuAbi:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/android/server/pm/InstructionSets;->getAppDexInstructionSets(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 309
    .local v1, "instructionSets":[Ljava/lang/String;
    invoke-static {v1}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSets([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 310
    .local v2, "dexCodeInstructionSets":[Ljava/lang/String;
    array-length v3, v2

    if-lez v3, :cond_13

    .line 311
    const/4 v3, 0x0

    aget-object v0, v2, v3

    .line 314
    :cond_13
    return-object v0
.end method

.method public static getInstance()Lcom/mediatek/server/dx/DexOptExtImpl;
    .registers 2

    .line 118
    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 119
    :try_start_3
    sget-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->sInstance:Lcom/mediatek/server/dx/DexOptExtImpl;

    if-nez v1, :cond_e

    .line 120
    new-instance v1, Lcom/mediatek/server/dx/DexOptExtImpl;

    invoke-direct {v1}, Lcom/mediatek/server/dx/DexOptExtImpl;-><init>()V

    sput-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->sInstance:Lcom/mediatek/server/dx/DexOptExtImpl;

    .line 121
    :cond_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_12

    .line 122
    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->sInstance:Lcom/mediatek/server/dx/DexOptExtImpl;

    return-object v0

    .line 121
    :catchall_12
    move-exception v1

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private getPackageManager()Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;
    .registers 2

    .line 168
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    if-eqz v0, :cond_7

    .line 169
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    return-object v0

    .line 171
    :cond_7
    const-string v0, "package"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    .line 172
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    return-object v0
.end method

.method private handleDoDexopt(Landroid/os/Message;)V
    .registers 16
    .param p1, "msg"    # Landroid/os/Message;

    .line 196
    const-string v6, "speed-profile"

    .line 197
    .local v6, "targetCompilerFilter":Ljava/lang/String;
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 198
    .local v7, "pkg":Ljava/lang/String;
    const/4 v8, -0x1

    .line 199
    .local v8, "result":I
    const/4 v9, 0x5

    .line 203
    .local v9, "flags":I
    invoke-direct {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->checkAndWait()V

    .line 204
    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_CPU_SET:Ljava/lang/String;

    const-string v10, "dalvik.vm.dex2oat-cpu-set"

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_CPU_SET:Ljava/lang/String;

    .line 205
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1f

    .line 206
    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_CPU_SET:Ljava/lang/String;

    invoke-static {v10, v0}, Lcom/mediatek/server/dx/DexOptExtImpl;->setSystemPropertyWithRetries(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    :cond_1f
    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_THREADS:Ljava/lang/String;

    const-string v11, "dalvik.vm.dex2oat-threads"

    if-eqz v0, :cond_32

    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_THREADS:Ljava/lang/String;

    .line 210
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_32

    .line 211
    sget-object v0, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_THREADS:Ljava/lang/String;

    invoke-static {v11, v0}, Lcom/mediatek/server/dx/DexOptExtImpl;->setSystemPropertyWithRetries(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    :cond_32
    iget-object v12, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    new-instance v13, Lcom/android/server/pm/dex/DexoptOptions;

    const/16 v2, 0xc

    const/4 v4, 0x0

    move-object v0, v13

    move-object v1, v7

    move-object v3, v6

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/dex/DexoptOptions;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v12, v13}, Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;->performDexOptWithStatusByOption(Lcom/android/server/pm/dex/DexoptOptions;)I

    move-result v0

    .line 216
    .end local v8    # "result":I
    .local v0, "result":I
    sget-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_CPU_SET:Ljava/lang/String;

    if-eqz v1, :cond_55

    sget-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_CPU_SET:Ljava/lang/String;

    .line 217
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_55

    .line 218
    sget-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->DEX2OAT_CPU_SET:Ljava/lang/String;

    invoke-static {v10, v1}, Lcom/mediatek/server/dx/DexOptExtImpl;->setSystemPropertyWithRetries(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    :cond_55
    sget-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_THREADS:Ljava/lang/String;

    if-eqz v1, :cond_66

    sget-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->PROPERTY_AGGRESSIVE_DEX2OAT_THREADS:Ljava/lang/String;

    .line 221
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_66

    .line 222
    sget-object v1, Lcom/mediatek/server/dx/DexOptExtImpl;->DEX2OAT_THREADS:Ljava/lang/String;

    invoke-static {v11, v1}, Lcom/mediatek/server/dx/DexOptExtImpl;->setSystemPropertyWithRetries(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    :cond_66
    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mCurDex2oatThread:Ljava/lang/Thread;

    iget-object v2, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mHandlerThread:Landroid/os/HandlerThread;

    if-ne v1, v2, :cond_6f

    .line 225
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mCurDex2oatThread:Ljava/lang/Thread;

    .line 227
    :cond_6f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastDex2oatTime:J

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "try dex2oat for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " result="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cnt = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DexOptExtImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    if-nez v0, :cond_bf

    iget v1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x4

    if-ge v1, v2, :cond_bf

    .line 231
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    .line 232
    .local v1, "againMsg":Landroid/os/Message;
    iget v2, v1, Landroid/os/Message;->arg1:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Landroid/os/Message;->arg1:I

    .line 234
    iget-object v2, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mDexoptExtHandler:Landroid/os/Handler;

    iget v3, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mTryDex2oatInterval:I

    div-int/lit8 v3, v3, 0x2

    int-to-long v3, v3

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 235
    .end local v1    # "againMsg":Landroid/os/Message;
    goto :goto_c2

    .line 237
    :cond_bf
    invoke-direct {p0, v7}, Lcom/mediatek/server/dx/DexOptExtImpl;->removeMonitorPkg(Ljava/lang/String;)V

    .line 239
    :goto_c2
    return-void
.end method

.method private handleProcessStart(Ljava/lang/String;)V
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;

    .line 270
    invoke-direct {p0, p1}, Lcom/mediatek/server/dx/DexOptExtImpl;->isDexoptReasonInstall(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 271
    return-void

    .line 273
    :cond_7
    invoke-direct {p0, p1}, Lcom/mediatek/server/dx/DexOptExtImpl;->addPkgToMonitor(Ljava/lang/String;)V

    .line 274
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 275
    .local v0, "msg":Landroid/os/Message;
    const/16 v1, 0x2712

    iput v1, v0, Landroid/os/Message;->what:I

    .line 276
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 277
    const/4 v1, 0x0

    iput v1, v0, Landroid/os/Message;->arg1:I

    .line 278
    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mDexoptExtHandler:Landroid/os/Handler;

    iget v2, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mTryDex2oatInterval:I

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 279
    return-void
.end method

.method private initHandlerAndStartHandlerThread()V
    .registers 4

    .line 89
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DexOptExt"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mHandlerThread:Landroid/os/HandlerThread;

    .line 90
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 91
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/mediatek/server/dx/DexOptExtImpl$DexOptExtHandler;

    invoke-direct {v2, p0}, Lcom/mediatek/server/dx/DexOptExtImpl$DexOptExtHandler;-><init>(Lcom/mediatek/server/dx/DexOptExtImpl;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mDexoptExtHandler:Landroid/os/Handler;

    .line 92
    return-void
.end method

.method private isBlockedInDexopt()Z
    .registers 3

    .line 343
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mCurDex2oatThread:Ljava/lang/Thread;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mCurDex2oatThread:Ljava/lang/Thread;

    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mHandlerThread:Landroid/os/HandlerThread;

    if-ne v0, v1, :cond_c

    .line 345
    const/4 v0, 0x1

    return v0

    .line 347
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private isDexoptReasonInstall(Ljava/lang/String;)Z
    .registers 9
    .param p1, "pkg"    # Ljava/lang/String;

    .line 282
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 283
    return v1

    .line 284
    :cond_6
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mPm:Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, p1, v2, v3, v1}, Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 285
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-nez v0, :cond_11

    .line 286
    return v1

    .line 287
    :cond_11
    iget-object v2, v0, Landroid/content/pm/ApplicationInfo;->primaryCpuAbi:Ljava/lang/String;

    .line 288
    .local v2, "abi":Ljava/lang/String;
    if-nez v2, :cond_19

    .line 289
    sget-object v3, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v2, v3, v1

    .line 291
    :cond_19
    const-class v3, Landroid/content/pm/dex/ArtManagerInternal;

    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/dex/ArtManagerInternal;

    .line 292
    .local v3, "artManager":Landroid/content/pm/dex/ArtManagerInternal;
    const-string v4, "fakeactivity"

    invoke-virtual {v3, v0, v2, v4}, Landroid/content/pm/dex/ArtManagerInternal;->getPackageOptimizationInfo(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/dex/PackageOptimizationInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/dex/PackageOptimizationInfo;->getCompilationReason()I

    move-result v4

    .line 293
    .local v4, "reason":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " reason is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " abi is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "DexOptExtImpl"

    invoke-static {v6, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    sparse-switch v4, :sswitch_data_58

    .line 302
    return v1

    .line 298
    :sswitch_55
    const/4 v1, 0x1

    return v1

    nop

    :sswitch_data_58
    .sparse-switch
        0x4 -> :sswitch_55
        0x9 -> :sswitch_55
    .end sparse-switch
.end method

.method private isInMonitorList(Ljava/lang/String;)Z
    .registers 5
    .param p1, "pkg"    # Ljava/lang/String;

    .line 324
    const/4 v0, 0x0

    .line 325
    .local v0, "result":Z
    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgsLock:Ljava/lang/Object;

    monitor-enter v1

    .line 326
    :try_start_4
    iget-object v2, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgs:Ljava/util/HashSet;

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    move v0, v2

    .line 327
    monitor-exit v1

    .line 328
    return v0

    .line 327
    :catchall_d
    move-exception v2

    monitor-exit v1
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_d

    throw v2
.end method

.method private killIfIsDex2oat(ILjava/lang/String;I)V
    .registers 7
    .param p1, "pid"    # I
    .param p2, "cmdline"    # Ljava/lang/String;
    .param p3, "installPid"    # I

    .line 361
    const/4 v0, -0x1

    .line 363
    .local v0, "ppid":I
    if-ne p1, p3, :cond_4

    .line 364
    return-void

    .line 366
    :cond_4
    invoke-static {p1}, Landroid/os/Process;->getParentPid(I)I

    move-result v0

    .line 368
    if-eq v0, p3, :cond_b

    .line 369
    return-void

    .line 371
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "kill dex2oat,pid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cmdline is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DexOptExtImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mLastKillDex2oatTime:J

    .line 373
    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    .line 374
    return-void
.end method

.method private static readCmdlineFromProcfs(I)Ljava/lang/String;
    .registers 5
    .param p0, "pid"    # I

    .line 351
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 353
    .local v0, "cmdline":[Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/cmdline"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/mediatek/server/dx/DexOptExtImpl;->CMDLINE_OUT:[I

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3, v3}, Landroid/os/Process;->readProcFile(Ljava/lang/String;[I[Ljava/lang/String;[J[F)Z

    move-result v1

    if-nez v1, :cond_28

    .line 355
    const-string v1, ""

    return-object v1

    .line 357
    :cond_28
    const/4 v1, 0x0

    aget-object v1, v0, v1

    return-object v1
.end method

.method private removeMonitorPkg(Ljava/lang/String;)V
    .registers 4
    .param p1, "pkg"    # Ljava/lang/String;

    .line 332
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 333
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mMointorPkgs:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 334
    monitor-exit v0

    .line 335
    return-void

    .line 334
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public static setSystemPropertyWithRetries(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .line 242
    const/4 v0, 0x0

    .line 243
    .local v0, "retries":I
    const/4 v1, 0x0

    .line 244
    .local v1, "isSetSuccessfully":Z
    :goto_2
    const/4 v2, 0x5

    if-ge v0, v2, :cond_4c

    if-nez v1, :cond_4c

    .line 246
    :try_start_7
    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_a} :catch_c

    .line 247
    const/4 v1, 0x1

    .line 264
    :goto_b
    goto :goto_2

    .line 248
    :catch_c
    move-exception v3

    .line 249
    .local v3, "e":Ljava/lang/RuntimeException;
    add-int/lit8 v0, v0, 0x1

    .line 250
    const-string v4, "DexOptExtImpl"

    if-ge v0, v2, :cond_46

    .line 252
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to set system property. Retrying... ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "]"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    const-wide/16 v5, 0x3e8

    :try_start_3b
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3e
    .catch Ljava/lang/InterruptedException; {:try_start_3b .. :try_end_3e} :catch_3f

    .line 258
    :goto_3e
    goto :goto_b

    .line 256
    :catch_3f
    move-exception v2

    .line 257
    .local v2, "ie":Ljava/lang/InterruptedException;
    const-string v5, "Retry delay interrupted"

    invoke-static {v4, v5, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v2    # "ie":Ljava/lang/InterruptedException;
    goto :goto_3e

    .line 261
    :cond_46
    const-string v2, "Failed to set system property after 5 attempts."

    invoke-static {v4, v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_b

    .line 266
    .end local v3    # "e":Ljava/lang/RuntimeException;
    :cond_4c
    return-void
.end method

.method private shouldSendProcessStartMessage(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1, "hostingType"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;

    .line 148
    invoke-virtual {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->isDexOptExtEnable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 149
    return v1

    .line 152
    :cond_8
    if-eqz p1, :cond_2b

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_2b

    .line 156
    :cond_13
    invoke-direct {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->getPackageManager()Lcom/android/server/pm/PackageManagerService$IPackageManagerImpl;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 157
    return v1

    .line 160
    :cond_1a
    const-string v0, "dev.bootcomplete"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 161
    .local v0, "bootcomplete":Ljava/lang/String;
    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    .line 162
    return v1

    .line 164
    :cond_29
    const/4 v1, 0x1

    return v1

    .line 153
    .end local v0    # "bootcomplete":Ljava/lang/String;
    :cond_2b
    :goto_2b
    return v1
.end method

.method private tryToStopDex2oat()V
    .registers 3

    .line 378
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mRcvNotifyThread:Ljava/lang/Thread;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mRcvNotifyThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-eq v0, v1, :cond_f

    .line 380
    return-void

    .line 382
    :cond_f
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mediatek/server/dx/DexOptExtImpl$1;

    invoke-direct {v1, p0}, Lcom/mediatek/server/dx/DexOptExtImpl$1;-><init>(Lcom/mediatek/server/dx/DexOptExtImpl;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mRcvNotifyThread:Ljava/lang/Thread;

    .line 413
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mRcvNotifyThread:Ljava/lang/Thread;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 414
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mRcvNotifyThread:Ljava/lang/Thread;

    const-string v1, "DexoptExtSpeedup"

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 415
    iget-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mRcvNotifyThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 416
    return-void
.end method


# virtual methods
.method public isDexOptExtEnable()Z
    .registers 2

    .line 338
    sget-boolean v0, Lcom/mediatek/server/dx/DexOptExtImpl;->sIsEnable:Z

    return v0
.end method

.method public notifyBeginDexopt(Ljava/lang/String;)V
    .registers 3
    .param p1, "pkg"    # Ljava/lang/String;

    .line 434
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mCurDex2oatThread:Ljava/lang/Thread;

    .line 436
    return-void
.end method

.method public notifySpeedUp()V
    .registers 3

    .line 423
    invoke-direct {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->isBlockedInDexopt()Z

    move-result v0

    const-string v1, "DexOptExtImpl"

    if-nez v0, :cond_e

    .line 424
    const-string v0, "receive speed up notify,do nothing!"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    return-void

    .line 427
    :cond_e
    const-string v0, "we are doing dex2oat, stop it now"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    invoke-direct {p0}, Lcom/mediatek/server/dx/DexOptExtImpl;->tryToStopDex2oat()V

    .line 429
    return-void
.end method

.method public onStartProcess(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "hostingType"    # Ljava/lang/String;
    .param p2, "pkg"    # Ljava/lang/String;

    .line 133
    invoke-direct {p0, p1, p2}, Lcom/mediatek/server/dx/DexOptExtImpl;->shouldSendProcessStartMessage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 134
    return-void

    .line 136
    :cond_7
    monitor-enter p0

    .line 137
    :try_start_8
    invoke-direct {p0, p2}, Lcom/mediatek/server/dx/DexOptExtImpl;->isInMonitorList(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 138
    monitor-exit p0

    return-void

    .line 139
    :cond_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_21

    .line 141
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 142
    .local v0, "msg":Landroid/os/Message;
    const/16 v1, 0x2711

    iput v1, v0, Landroid/os/Message;->what:I

    .line 143
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 144
    iget-object v1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mDexoptExtHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 145
    return-void

    .line 139
    .end local v0    # "msg":Landroid/os/Message;
    :catchall_21
    move-exception v0

    :try_start_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw v0
.end method

.method public setTryDex2oatInterval(I)V
    .registers 2
    .param p1, "durationMillionSeconds"    # I

    .line 112
    if-gez p1, :cond_3

    .line 113
    return-void

    .line 114
    :cond_3
    iput p1, p0, Lcom/mediatek/server/dx/DexOptExtImpl;->mTryDex2oatInterval:I

    .line 115
    return-void
.end method
