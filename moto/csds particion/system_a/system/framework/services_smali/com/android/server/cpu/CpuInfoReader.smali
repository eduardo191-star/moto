.class public final Lcom/android/server/cpu/CpuInfoReader;
.super Ljava/lang/Object;
.source "CpuInfoReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;,
        Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;,
        Lcom/android/server/cpu/CpuInfoReader$CpuInfo;,
        Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;,
        Lcom/android/server/cpu/CpuInfoReader$CpusetCategory;
    }
.end annotation


# static fields
.field private static final AFFECTED_CPUS_FILE:Ljava/lang/String; = "affected_cpus"

.field private static final CPUFREQ_DIR_PATH:Ljava/lang/String; = "/sys/devices/system/cpu/cpufreq"

.field private static final CPUSET_BACKGROUND_DIR:Ljava/lang/String; = "background"

.field private static final CPUSET_DIR_PATH:Ljava/lang/String; = "/dev/cpuset"

.field private static final CPUSET_TOP_APP_DIR:Ljava/lang/String; = "top-app"

.field private static final CPUS_FILE:Ljava/lang/String; = "cpus"

.field private static final CUR_SCALING_FREQ_FILE:Ljava/lang/String; = "scaling_cur_freq"

.field static final FLAG_CPUSET_CATEGORY_BACKGROUND:I = 0x2

.field static final FLAG_CPUSET_CATEGORY_TOP_APP:I = 0x1

.field private static final MAX_SCALING_FREQ_FILE:Ljava/lang/String; = "scaling_max_freq"

.field private static final MILLIS_PER_CLOCK_TICK:J

.field private static final MIN_READ_INTERVAL_MILLISECONDS:J = 0x1f4L

.field private static final POLICY_DIR_PREFIX:Ljava/lang/String; = "policy"

.field private static final PROC_STAT_FILE_PATH:Ljava/lang/String; = "/proc/stat"

.field private static final PROC_STAT_PATTERN:Ljava/util/regex/Pattern;

.field private static final RELATED_CPUS_FILE:Ljava/lang/String; = "related_cpus"

.field private static final TIME_IN_STATE_FILE:Ljava/lang/String; = "stats/time_in_state"

.field private static final TIME_IN_STATE_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private mCpuFreqDir:Ljava/io/File;

.field private final mCpuFreqPolicyDirsById:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private final mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

.field private final mCpusetDir:Ljava/io/File;

.field private mCumulativeCpuUsageStats:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;",
            ">;"
        }
    .end annotation
.end field

.field private mHasTimeInStateFile:Z

.field private mIsEnabled:Z

.field private mLastReadCpuInfos:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuInfoReader$CpuInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mLastReadUptimeMillis:J

.field private final mMinReadIntervalMillis:J

.field private mProcStatFile:Ljava/io/File;

.field private final mStaticPolicyInfoById:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mTimeInStateByPolicyId:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/util/LongSparseLongArray;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$jQBUynzxWR2ZUcdjqmjLMG5hjjk(Ljava/io/File;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/cpu/CpuInfoReader;->lambda$init$0(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$roIUmCaCkWNgL7Rd3oIho7Rd6uk(Ljava/io/File;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/cpu/CpuInfoReader;->lambda$setCpuFreqDir$1(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smtoCpusetCategoriesStr(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/cpu/CpuInfoReader;->toCpusetCategoriesStr(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 63
    nop

    .line 64
    const-string v0, "cpu(?<core>[0-9]+)\\s(?<userClockTicks>[0-9]+)\\s(?<niceClockTicks>[0-9]+)\\s(?<sysClockTicks>[0-9]+)\\s(?<idleClockTicks>[0-9]+)\\s(?<iowaitClockTicks>[0-9]+)\\s(?<irqClockTicks>[0-9]+)\\s(?<softirqClockTicks>[0-9]+)\\s(?<stealClockTicks>[0-9]+)\\s(?<guestClockTicks>[0-9]+)\\s(?<guestNiceClockTicks>[0-9]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/cpu/CpuInfoReader;->PROC_STAT_PATTERN:Ljava/util/regex/Pattern;

    .line 70
    nop

    .line 71
    const-string v0, "(?<freqKHz>[0-9]+)\\s(?<time>[0-9]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/cpu/CpuInfoReader;->TIME_IN_STATE_PATTERN:Ljava/util/regex/Pattern;

    .line 72
    sget v0, Landroid/system/OsConstants;->_SC_CLK_TCK:I

    invoke-static {v0}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v2, v0

    sput-wide v2, Lcom/android/server/cpu/CpuInfoReader;->MILLIS_PER_CLOCK_TICK:J

    return-void
.end method

.method public constructor <init>()V
    .registers 7

    .line 99
    new-instance v1, Ljava/io/File;

    const-string v0, "/dev/cpuset"

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v0, "/sys/devices/system/cpu/cpufreq"

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    const-string v0, "/proc/stat"

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-wide/16 v4, 0x1f4

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/server/cpu/CpuInfoReader;-><init>(Ljava/io/File;Ljava/io/File;Ljava/io/File;J)V

    .line 101
    return-void
.end method

.method constructor <init>(Ljava/io/File;Ljava/io/File;Ljava/io/File;J)V
    .registers 7
    .param p1, "cpusetDir"    # Ljava/io/File;
    .param p2, "cpuFreqDir"    # Ljava/io/File;
    .param p3, "procStatFile"    # Ljava/io/File;
    .param p4, "minReadIntervalMillis"    # J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    .line 86
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    .line 87
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    .line 88
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mTimeInStateByPolicyId:Landroid/util/SparseArray;

    .line 92
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCumulativeCpuUsageStats:Landroid/util/SparseArray;

    .line 105
    iput-object p1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetDir:Ljava/io/File;

    .line 106
    iput-object p2, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqDir:Ljava/io/File;

    .line 107
    iput-object p3, p0, Lcom/android/server/cpu/CpuInfoReader;->mProcStatFile:Ljava/io/File;

    .line 108
    iput-wide p4, p0, Lcom/android/server/cpu/CpuInfoReader;->mMinReadIntervalMillis:J

    .line 109
    return-void
.end method

.method private static calculateAvgCpuFreq(Landroid/util/LongSparseLongArray;)J
    .registers 10
    .param p0, "timeInState"    # Landroid/util/LongSparseLongArray;

    .line 561
    const-wide/16 v0, 0x0

    .line 562
    .local v0, "totalTimeInState":D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3
    invoke-virtual {p0}, Landroid/util/LongSparseLongArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_12

    .line 563
    invoke-virtual {p0, v2}, Landroid/util/LongSparseLongArray;->valueAt(I)J

    move-result-wide v3

    long-to-double v3, v3

    add-double/2addr v0, v3

    .line 562
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_12
    nop

    .line 565
    .end local v2    # "i":I
    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-nez v2, :cond_1c

    .line 566
    const-wide/16 v2, 0x0

    return-wide v2

    .line 568
    :cond_1c
    const-wide/16 v2, 0x0

    .line 569
    .local v2, "avgFreqKHz":D
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1f
    invoke-virtual {p0}, Landroid/util/LongSparseLongArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_34

    .line 570
    invoke-virtual {p0, v4}, Landroid/util/LongSparseLongArray;->keyAt(I)J

    move-result-wide v5

    invoke-virtual {p0, v4}, Landroid/util/LongSparseLongArray;->valueAt(I)J

    move-result-wide v7

    mul-long/2addr v5, v7

    long-to-double v5, v5

    div-double/2addr v5, v0

    add-double/2addr v2, v5

    .line 569
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_34
    nop

    .line 572
    .end local v4    # "i":I
    double-to-long v4, v2

    return-wide v4
.end method

.method private static calculateDeltaTimeInState(Landroid/util/LongSparseLongArray;Landroid/util/LongSparseLongArray;)Landroid/util/LongSparseLongArray;
    .registers 13
    .param p0, "prevTimeInState"    # Landroid/util/LongSparseLongArray;
    .param p1, "latestTimeInState"    # Landroid/util/LongSparseLongArray;

    .line 548
    invoke-virtual {p1}, Landroid/util/LongSparseLongArray;->size()I

    move-result v0

    .line 549
    .local v0, "numTimeInStateEntries":I
    new-instance v1, Landroid/util/LongSparseLongArray;

    invoke-direct {v1, v0}, Landroid/util/LongSparseLongArray;-><init>(I)V

    .line 550
    .local v1, "deltaTimeInState":Landroid/util/LongSparseLongArray;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_26

    .line 551
    invoke-virtual {p1, v2}, Landroid/util/LongSparseLongArray;->keyAt(I)J

    move-result-wide v3

    .line 552
    .local v3, "freq":J
    invoke-virtual {p1, v2}, Landroid/util/LongSparseLongArray;->valueAt(I)J

    move-result-wide v5

    .line 553
    .local v5, "durationMillis":J
    invoke-virtual {p0, v3, v4}, Landroid/util/LongSparseLongArray;->get(J)J

    move-result-wide v7

    .line 554
    .local v7, "prevDurationMillis":J
    cmp-long v9, v5, v7

    if-lez v9, :cond_1f

    .line 555
    sub-long v9, v5, v7

    goto :goto_20

    :cond_1f
    move-wide v9, v5

    .line 554
    :goto_20
    invoke-virtual {v1, v3, v4, v9, v10}, Landroid/util/LongSparseLongArray;->put(JJ)V

    .line 550
    .end local v3    # "freq":J
    .end local v5    # "durationMillis":J
    .end local v7    # "prevDurationMillis":J
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_26
    nop

    .line 557
    .end local v2    # "i":I
    return-object v1
.end method

.method private static clockTickStrToMillis(Ljava/lang/String;)J
    .registers 5
    .param p0, "jiffyStr"    # Ljava/lang/String;

    .line 677
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    sget-wide v2, Lcom/android/server/cpu/CpuInfoReader;->MILLIS_PER_CLOCK_TICK:J

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method private static synthetic lambda$init$0(Ljava/io/File;)Z
    .registers 3
    .param p0, "file"    # Ljava/io/File;

    .line 120
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "policy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return v0
.end method

.method private static synthetic lambda$setCpuFreqDir$1(Ljava/io/File;)Z
    .registers 3
    .param p0, "file"    # Ljava/io/File;

    .line 332
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "policy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return v0
.end method

.method private populateCpuFreqPolicyDirsById([Ljava/io/File;)V
    .registers 8
    .param p1, "policyDirs"    # [Ljava/io/File;

    .line 370
    iget-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 371
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    array-length v1, p1

    if-ge v0, v1, :cond_3c

    .line 372
    aget-object v1, p1, v0

    .line 373
    .local v1, "policyDir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "policy"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 374
    .local v2, "policyIdStr":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 375
    goto :goto_39

    .line 377
    :cond_21
    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 378
    sget-boolean v3, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v3, :cond_39

    .line 379
    sget-object v3, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v4, "Cached policy directory %s for policy id %s"

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 371
    .end local v1    # "policyDir":Ljava/io/File;
    .end local v2    # "policyIdStr":Ljava/lang/String;
    :cond_39
    :goto_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_3c
    nop

    .line 382
    .end local v0    # "i":I
    return-void
.end method

.method private readAvgTimeInStateCpuFrequency(ILjava/io/File;)J
    .registers 9
    .param p1, "policyId"    # I
    .param p2, "policyDir"    # Ljava/io/File;

    .line 479
    invoke-direct {p0, p2}, Lcom/android/server/cpu/CpuInfoReader;->readTimeInState(Ljava/io/File;)Landroid/util/LongSparseLongArray;

    move-result-object v0

    .line 480
    .local v0, "latestTimeInState":Landroid/util/LongSparseLongArray;
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/util/LongSparseLongArray;->size()I

    move-result v1

    if-nez v1, :cond_d

    :cond_c
    goto :goto_55

    .line 483
    :cond_d
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mTimeInStateByPolicyId:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/LongSparseLongArray;

    .line 484
    .local v1, "prevTimeInState":Landroid/util/LongSparseLongArray;
    if-nez v1, :cond_34

    .line 485
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mTimeInStateByPolicyId:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 486
    sget-boolean v2, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v2, :cond_2f

    .line 487
    sget-object v2, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Added aggregated time in state info for policy id %d"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 489
    :cond_2f
    invoke-static {v0}, Lcom/android/server/cpu/CpuInfoReader;->calculateAvgCpuFreq(Landroid/util/LongSparseLongArray;)J

    move-result-wide v2

    return-wide v2

    .line 491
    :cond_34
    invoke-static {v1, v0}, Lcom/android/server/cpu/CpuInfoReader;->calculateDeltaTimeInState(Landroid/util/LongSparseLongArray;Landroid/util/LongSparseLongArray;)Landroid/util/LongSparseLongArray;

    move-result-object v2

    .line 493
    .local v2, "deltaTimeInState":Landroid/util/LongSparseLongArray;
    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mTimeInStateByPolicyId:Landroid/util/SparseArray;

    invoke-virtual {v3, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 494
    sget-boolean v3, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v3, :cond_50

    .line 495
    sget-object v3, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "Added latest delta time in state info for policy id %d"

    invoke-static {v3, v5, v4}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 497
    :cond_50
    invoke-static {v2}, Lcom/android/server/cpu/CpuInfoReader;->calculateAvgCpuFreq(Landroid/util/LongSparseLongArray;)J

    move-result-wide v3

    return-wide v3

    .line 481
    .end local v1    # "prevTimeInState":Landroid/util/LongSparseLongArray;
    .end local v2    # "deltaTimeInState":Landroid/util/LongSparseLongArray;
    :goto_55
    const-wide/16 v1, 0x0

    return-wide v1
.end method

.method private static readCpuCores(Ljava/io/File;)Landroid/util/IntArray;
    .registers 14
    .param p0, "file"    # Ljava/io/File;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 587
    const-string v0, ","

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_19

    .line 588
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 589
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 588
    const-string v3, "Failed to read CPU cores as the file \'%s\' doesn\'t exist"

    invoke-static {v0, v3, v1}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 590
    return-object v2

    .line 593
    :cond_19
    :try_start_19
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;)Ljava/util/List;

    move-result-object v1

    .line 594
    .local v1, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v3, Landroid/util/IntArray;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/util/IntArray;-><init>(I)V

    .line 595
    .local v3, "cpuCores":Landroid/util/IntArray;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_28
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_a0

    .line 596
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 597
    .local v6, "line":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3f

    .line 598
    goto :goto_9d

    .line 600
    :cond_3f
    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4e

    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    goto :goto_54

    .line 624
    .end local v1    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "cpuCores":Landroid/util/IntArray;
    .end local v5    # "i":I
    .end local v6    # "line":Ljava/lang/String;
    :catch_4a
    move-exception v0

    goto :goto_a2

    .line 621
    :catch_4c
    move-exception v0

    goto :goto_b3

    .line 601
    .restart local v1    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v3    # "cpuCores":Landroid/util/IntArray;
    .restart local v5    # "i":I
    .restart local v6    # "line":Ljava/lang/String;
    :cond_4e
    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    :goto_54
    nop

    .line 602
    .local v7, "pairs":[Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_56
    array-length v9, v7

    if-ge v8, v9, :cond_9d

    .line 603
    aget-object v9, v7, v8

    const-string v10, "-"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 604
    .local v9, "minMaxPairs":[Ljava/lang/String;
    array-length v10, v9

    const/4 v11, 0x2

    const/4 v12, 0x1

    if-lt v10, v11, :cond_80

    .line 605
    aget-object v10, v9, v4

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    .line 606
    .local v10, "min":I
    aget-object v11, v9, v12

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 607
    .local v11, "max":I
    if-le v10, v11, :cond_75

    .line 608
    goto :goto_9a

    .line 610
    :cond_75
    move v12, v10

    .local v12, "id":I
    :goto_76
    if-gt v12, v11, :cond_7e

    .line 611
    invoke-virtual {v3, v12}, Landroid/util/IntArray;->add(I)V

    .line 610
    add-int/lit8 v12, v12, 0x1

    goto :goto_76

    :cond_7e
    nop

    .line 613
    .end local v10    # "min":I
    .end local v11    # "max":I
    .end local v12    # "id":I
    goto :goto_9a

    :cond_80
    array-length v10, v9

    if-ne v10, v12, :cond_8d

    .line 614
    aget-object v10, v9, v4

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v3, v10}, Landroid/util/IntArray;->add(I)V

    goto :goto_9a

    .line 616
    :cond_8d
    sget-object v10, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v11, "Invalid CPU core range format %s"

    aget-object v12, v7, v8

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v10, v11, v12}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_9a
    .catch Ljava/lang/NumberFormatException; {:try_start_19 .. :try_end_9a} :catch_4c
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_9a} :catch_4a

    .line 602
    .end local v9    # "minMaxPairs":[Ljava/lang/String;
    :goto_9a
    add-int/lit8 v8, v8, 0x1

    goto :goto_56

    .line 595
    .end local v6    # "line":Ljava/lang/String;
    .end local v7    # "pairs":[Ljava/lang/String;
    .end local v8    # "j":I
    :cond_9d
    :goto_9d
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    :cond_a0
    nop

    .line 620
    .end local v5    # "i":I
    return-object v3

    .line 624
    .end local v1    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "cpuCores":Landroid/util/IntArray;
    :goto_a2
    nop

    .line 625
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Failed to read CPU cores from %s"

    invoke-static {v1, v0, v4, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c4

    .line 621
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_b3
    nop

    .line 622
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 623
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 622
    const-string v4, "Failed to read CPU cores from %s due to incorrect file format"

    invoke-static {v1, v0, v4, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 626
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    nop

    .line 627
    :goto_c4
    return-object v2
.end method

.method private static readCpuFreqKHz(Ljava/io/File;)J
    .registers 7
    .param p0, "file"    # Ljava/io/File;

    .line 530
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_18

    .line 531
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "CPU frequency file %s doesn\'t exist"

    invoke-static {v0, v4, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 532
    return-wide v1

    .line 535
    :cond_18
    :try_start_18
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;)Ljava/util/List;

    move-result-object v0

    .line 536
    .local v0, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3d

    .line 537
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_35} :catch_3b

    .line 538
    .local v3, "frequency":J
    cmp-long v5, v3, v1

    if-lez v5, :cond_3a

    move-wide v1, v3

    :cond_3a
    return-wide v1

    .line 540
    .end local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "frequency":J
    :catch_3b
    move-exception v0

    goto :goto_3f

    .line 536
    .restart local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3d
    nop

    .line 542
    .end local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_4f

    .line 540
    :goto_3f
    nop

    .line 541
    .local v0, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "Failed to read integer content from file: %s"

    invoke-static {v3, v0, v5, v4}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 543
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_4f
    return-wide v1
.end method

.method private readCpusetCategories()V
    .registers 12

    .line 385
    iget-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetDir:Ljava/io/File;

    new-instance v1, Lcom/android/server/cpu/CpuInfoReader$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/android/server/cpu/CpuInfoReader$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    .line 386
    .local v0, "cpusetDirs":[Ljava/io/File;
    if-nez v0, :cond_1f

    .line 387
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Missing cpuset directories at %s"

    invoke-static {v1, v3, v2}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 388
    return-void

    .line 390
    :cond_1f
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_20
    array-length v2, v0

    if-ge v1, v2, :cond_b4

    .line 391
    aget-object v2, v0, v1

    .line 393
    .local v2, "dir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_b6

    :cond_30
    goto :goto_46

    :sswitch_31
    const-string/jumbo v4, "top-app"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    const/4 v3, 0x0

    goto :goto_47

    :sswitch_3c
    const-string v4, "background"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    const/4 v3, 0x1

    goto :goto_47

    :goto_46
    const/4 v3, -0x1

    :goto_47
    packed-switch v3, :pswitch_data_c0

    .line 403
    goto :goto_b0

    .line 398
    :pswitch_4b
    const/4 v3, 0x2

    .line 399
    .local v3, "cpusetCategory":I
    goto :goto_4f

    .line 395
    .end local v3    # "cpusetCategory":I
    :pswitch_4d
    const/4 v3, 0x1

    .line 396
    .restart local v3    # "cpusetCategory":I
    nop

    .line 405
    :goto_4f
    new-instance v4, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const-string v6, "cpus"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    .local v4, "cpuCoresFile":Ljava/io/File;
    invoke-static {v4}, Lcom/android/server/cpu/CpuInfoReader;->readCpuCores(Ljava/io/File;)Landroid/util/IntArray;

    move-result-object v5

    .line 407
    .local v5, "cpuCores":Landroid/util/IntArray;
    if-eqz v5, :cond_66

    invoke-virtual {v5}, Landroid/util/IntArray;->size()I

    move-result v6

    if-nez v6, :cond_67

    :cond_66
    goto :goto_a0

    .line 411
    :cond_67
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_68
    invoke-virtual {v5}, Landroid/util/IntArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_b0

    .line 412
    iget-object v7, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v6}, Landroid/util/IntArray;->get(I)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/util/SparseIntArray;->get(I)I

    move-result v7

    .line 413
    .local v7, "categories":I
    or-int/2addr v7, v3

    .line 414
    iget-object v8, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v6}, Landroid/util/IntArray;->get(I)I

    move-result v9

    invoke-virtual {v8, v9, v7}, Landroid/util/SparseIntArray;->append(II)V

    .line 415
    sget-boolean v8, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v8, :cond_9d

    .line 416
    sget-object v8, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 417
    invoke-virtual {v5, v6}, Landroid/util/IntArray;->get(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7}, Lcom/android/server/cpu/CpuInfoReader;->toCpusetCategoriesStr(I)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    .line 416
    const-string v10, "Mapping CPU core id %d with cpuset categories [%s]"

    invoke-static {v8, v10, v9}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 411
    .end local v7    # "categories":I
    :cond_9d
    add-int/lit8 v6, v6, 0x1

    goto :goto_68

    .line 408
    .end local v6    # "j":I
    :goto_a0
    sget-object v6, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "Failed to read CPU cores from %s"

    invoke-static {v6, v8, v7}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 409
    nop

    .line 390
    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "cpusetCategory":I
    .end local v4    # "cpuCoresFile":Ljava/io/File;
    .end local v5    # "cpuCores":Landroid/util/IntArray;
    :cond_b0
    :goto_b0
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_20

    :cond_b4
    nop

    .line 421
    .end local v1    # "i":I
    return-void

    :sswitch_data_b6
    .sparse-switch
        -0x4f67aad2 -> :sswitch_3c
        -0x44030257 -> :sswitch_31
    .end sparse-switch

    :pswitch_data_c0
    .packed-switch 0x0
        :pswitch_4d
        :pswitch_4b
    .end packed-switch
.end method

.method private readCumulativeCpuUsageStats()Landroid/util/SparseArray;
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;",
            ">;"
        }
    .end annotation

    .line 649
    move-object/from16 v1, p0

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    move-object v2, v0

    .line 651
    .local v2, "cpuUsageStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    :try_start_8
    iget-object v0, v1, Lcom/android/server/cpu/CpuInfoReader;->mProcStatFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;)Ljava/util/List;

    move-result-object v0

    .line 652
    .local v0, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_cb

    .line 653
    sget-object v4, Lcom/android/server/cpu/CpuInfoReader;->PROC_STAT_PATTERN:Ljava/util/regex/Pattern;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 654
    .local v4, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-nez v5, :cond_33

    .line 655
    move-object/from16 v28, v0

    goto/16 :goto_c3

    .line 657
    :cond_33
    const-string v5, "core"

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    new-instance v15, Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;

    const-string/jumbo v6, "userClockTicks"

    .line 658
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v7

    const-string/jumbo v6, "niceClockTicks"

    .line 659
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v9

    const-string/jumbo v6, "sysClockTicks"

    .line 660
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v11

    const-string/jumbo v6, "idleClockTicks"

    .line 661
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v13

    const-string/jumbo v6, "iowaitClockTicks"

    .line 662
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v16

    const-string/jumbo v6, "irqClockTicks"

    .line 663
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v18

    const-string/jumbo v6, "softirqClockTicks"

    .line 664
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v20

    const-string/jumbo v6, "stealClockTicks"

    .line 665
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v22

    const-string/jumbo v6, "guestClockTicks"

    .line 666
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v24

    const-string/jumbo v6, "guestNiceClockTicks"

    .line 667
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v26

    move-object v6, v15

    move-object/from16 v28, v0

    move-object v0, v15

    .end local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v28, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-wide/from16 v15, v16

    move-wide/from16 v17, v18

    move-wide/from16 v19, v20

    move-wide/from16 v21, v22

    move-wide/from16 v23, v24

    move-wide/from16 v25, v26

    invoke-direct/range {v6 .. v26}, Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;-><init>(JJJJJJJJJJ)V

    .line 657
    invoke-virtual {v2, v5, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_c3} :catch_c9

    .line 652
    .end local v4    # "m":Ljava/util/regex/Matcher;
    :goto_c3
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v28

    goto/16 :goto_13

    .line 669
    .end local v3    # "i":I
    .end local v28    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_c9
    move-exception v0

    goto :goto_ce

    .line 652
    .restart local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v3    # "i":I
    :cond_cb
    move-object/from16 v28, v0

    .line 672
    .end local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "i":I
    goto :goto_e0

    .line 669
    :goto_ce
    nop

    .line 670
    .local v0, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget-object v4, v1, Lcom/android/server/cpu/CpuInfoReader;->mProcStatFile:Ljava/io/File;

    .line 671
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 670
    const-string v5, "Failed to read cpu usage stats from %s"

    invoke-static {v3, v0, v5, v4}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 673
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_e0
    return-object v2
.end method

.method private readDynamicPolicyInfo()Landroid/util/SparseArray;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;",
            ">;"
        }
    .end annotation

    .line 444
    move-object/from16 v0, p0

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 445
    .local v1, "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    iget-object v3, v0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_b3

    .line 446
    iget-object v3, v0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 447
    .local v3, "policyId":I
    iget-object v4, v0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 448
    .local v4, "policyDir":Ljava/io/File;
    new-instance v5, Ljava/io/File;

    const-string/jumbo v6, "scaling_cur_freq"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/server/cpu/CpuInfoReader;->readCpuFreqKHz(Ljava/io/File;)J

    move-result-wide v5

    .line 449
    .local v5, "curCpuFreqKHz":J
    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-nez v9, :cond_41

    .line 450
    sget-object v7, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 451
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    .line 450
    const-string v9, "Missing current frequency information at %s"

    invoke-static {v7, v9, v8}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 452
    goto/16 :goto_af

    .line 454
    :cond_41
    invoke-direct {v0, v3, v4}, Lcom/android/server/cpu/CpuInfoReader;->readAvgTimeInStateCpuFrequency(ILjava/io/File;)J

    move-result-wide v15

    .line 455
    .local v15, "avgTimeInStateCpuFreqKHz":J
    new-instance v9, Ljava/io/File;

    const-string v10, "affected_cpus"

    invoke-direct {v9, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v17, v9

    .line 456
    .local v17, "cpuCoresFile":Ljava/io/File;
    invoke-static/range {v17 .. v17}, Lcom/android/server/cpu/CpuInfoReader;->readCpuCores(Ljava/io/File;)Landroid/util/IntArray;

    move-result-object v18

    .line 457
    .local v18, "affectedCpuCores":Landroid/util/IntArray;
    if-eqz v18, :cond_5a

    invoke-virtual/range {v18 .. v18}, Landroid/util/IntArray;->size()I

    move-result v9

    if-nez v9, :cond_5b

    :cond_5a
    goto :goto_9f

    .line 461
    :cond_5b
    new-instance v9, Ljava/io/File;

    const-string/jumbo v10, "scaling_max_freq"

    invoke-direct {v9, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v9}, Lcom/android/server/cpu/CpuInfoReader;->readCpuFreqKHz(Ljava/io/File;)J

    move-result-wide v19

    .line 462
    .local v19, "maxCpuFreqKHz":J
    cmp-long v7, v19, v7

    if-nez v7, :cond_7b

    .line 463
    sget-object v7, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 464
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    .line 463
    const-string v9, "Missing max CPU frequency information at %s"

    invoke-static {v7, v9, v8}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 465
    goto :goto_af

    .line 467
    :cond_7b
    new-instance v21, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;

    move-object/from16 v7, v21

    move-wide v8, v5

    move-wide/from16 v10, v19

    move-wide v12, v15

    move-object/from16 v14, v18

    invoke-direct/range {v7 .. v14}, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;-><init>(JJJLandroid/util/IntArray;)V

    .line 469
    .local v7, "dynamicPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;
    invoke-virtual {v1, v3, v7}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 470
    sget-boolean v8, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v8, :cond_af

    .line 471
    sget-object v8, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 472
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v9

    .line 471
    const-string v10, "Read dynamic policy info %s for policy id %d"

    invoke-static {v8, v10, v9}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_af

    .line 458
    .end local v7    # "dynamicPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;
    .end local v19    # "maxCpuFreqKHz":J
    :goto_9f
    sget-object v7, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "Failed to read CPU cores from %s"

    invoke-static {v7, v9, v8}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 459
    nop

    .line 445
    .end local v3    # "policyId":I
    .end local v4    # "policyDir":Ljava/io/File;
    .end local v5    # "curCpuFreqKHz":J
    .end local v15    # "avgTimeInStateCpuFreqKHz":J
    .end local v17    # "cpuCoresFile":Ljava/io/File;
    .end local v18    # "affectedCpuCores":Landroid/util/IntArray;
    :cond_af
    :goto_af
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_8

    :cond_b3
    nop

    .line 475
    .end local v2    # "i":I
    return-object v1
.end method

.method private readLatestCpuUsageStats()Landroid/util/SparseArray;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;",
            ">;"
        }
    .end annotation

    .line 632
    invoke-direct {p0}, Lcom/android/server/cpu/CpuInfoReader;->readCumulativeCpuUsageStats()Landroid/util/SparseArray;

    move-result-object v0

    .line 633
    .local v0, "cumulativeCpuUsageStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_13

    .line 634
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v2, "Failed to read cumulative CPU usage stats"

    invoke-static {v1, v2}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    const/4 v1, 0x0

    return-object v1

    .line 637
    :cond_13
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 638
    .local v1, "deltaCpuUsageStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_19
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_3f

    .line 639
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 640
    .local v3, "cpu":I
    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;

    .line 641
    .local v4, "newStats":Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;
    iget-object v5, p0, Lcom/android/server/cpu/CpuInfoReader;->mCumulativeCpuUsageStats:Landroid/util/SparseArray;

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;

    .line 642
    .local v5, "oldStats":Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;
    if-nez v5, :cond_35

    move-object v6, v4

    goto :goto_39

    :cond_35
    invoke-virtual {v4, v5}, Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;->delta(Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;)Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;

    move-result-object v6

    :goto_39
    invoke-virtual {v1, v3, v6}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 638
    .end local v3    # "cpu":I
    .end local v4    # "newStats":Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;
    .end local v5    # "oldStats":Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_3f
    nop

    .line 644
    .end local v2    # "i":I
    iput-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCumulativeCpuUsageStats:Landroid/util/SparseArray;

    .line 645
    return-object v1
.end method

.method private readStaticPolicyInfo()V
    .registers 10

    .line 424
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_5d

    .line 425
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 426
    .local v1, "policyId":I
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 427
    .local v2, "policyDir":Ljava/io/File;
    new-instance v3, Ljava/io/File;

    const-string/jumbo v4, "related_cpus"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 428
    .local v3, "cpuCoresFile":Ljava/io/File;
    invoke-static {v3}, Lcom/android/server/cpu/CpuInfoReader;->readCpuCores(Ljava/io/File;)Landroid/util/IntArray;

    move-result-object v4

    .line 429
    .local v4, "relatedCpuCores":Landroid/util/IntArray;
    if-eqz v4, :cond_2b

    invoke-virtual {v4}, Landroid/util/IntArray;->size()I

    move-result v5

    if-nez v5, :cond_2c

    :cond_2b
    goto :goto_4a

    .line 434
    :cond_2c
    new-instance v5, Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;

    invoke-direct {v5, v4}, Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;-><init>(Landroid/util/IntArray;)V

    .line 435
    .local v5, "staticPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;
    iget-object v6, p0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v6, v1, v5}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 436
    sget-boolean v6, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v6, :cond_5a

    .line 437
    sget-object v6, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 438
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 437
    const-string v8, "Added static policy info %s for policy id %d"

    invoke-static {v6, v8, v7}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5a

    .line 430
    .end local v5    # "staticPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;
    :goto_4a
    sget-object v5, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 431
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 430
    const-string v7, "Failed to read related CPU cores from %s"

    invoke-static {v5, v7, v6}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 432
    nop

    .line 424
    .end local v1    # "policyId":I
    .end local v2    # "policyDir":Ljava/io/File;
    .end local v3    # "cpuCoresFile":Ljava/io/File;
    .end local v4    # "relatedCpuCores":Landroid/util/IntArray;
    :cond_5a
    :goto_5a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5d
    nop

    .line 441
    .end local v0    # "i":I
    return-void
.end method

.method private readTimeInState(Ljava/io/File;)Landroid/util/LongSparseLongArray;
    .registers 12
    .param p1, "policyDir"    # Ljava/io/File;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 502
    iget-boolean v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mHasTimeInStateFile:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 503
    return-object v1

    .line 505
    :cond_6
    new-instance v0, Ljava/io/File;

    const-string/jumbo v2, "stats/time_in_state"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 507
    .local v0, "timeInStateFile":Ljava/io/File;
    :try_start_e
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;)Ljava/util/List;

    move-result-object v2

    .line 508
    .local v2, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2e

    .line 509
    sget-object v3, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v4, "Empty time in state file at %s"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 510
    return-object v1

    .line 522
    .end local v2    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_2c
    move-exception v2

    goto :goto_6f

    .line 512
    .restart local v2    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2e
    new-instance v3, Landroid/util/LongSparseLongArray;

    invoke-direct {v3}, Landroid/util/LongSparseLongArray;-><init>()V

    .line 513
    .local v3, "cpuTimeByFrequencies":Landroid/util/LongSparseLongArray;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_34
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_6d

    .line 514
    sget-object v5, Lcom/android/server/cpu/CpuInfoReader;->TIME_IN_STATE_PATTERN:Ljava/util/regex/Pattern;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 515
    .local v5, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_51

    .line 516
    goto :goto_6a

    .line 518
    :cond_51
    const-string/jumbo v6, "freqKHz"

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string/jumbo v8, "time"

    .line 519
    invoke-virtual {v5, v8}, Ljava/util/regex/Matcher;->group(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/android/server/cpu/CpuInfoReader;->clockTickStrToMillis(Ljava/lang/String;)J

    move-result-wide v8

    .line 518
    invoke-virtual {v3, v6, v7, v8, v9}, Landroid/util/LongSparseLongArray;->put(JJ)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_6a} :catch_2c

    .line 513
    .end local v5    # "m":Ljava/util/regex/Matcher;
    :goto_6a
    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    :cond_6d
    nop

    .line 521
    .end local v4    # "i":I
    return-object v3

    .line 522
    .end local v2    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v3    # "cpuTimeByFrequencies":Landroid/util/LongSparseLongArray;
    :goto_6f
    nop

    .line 523
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 524
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 523
    const-string v5, "Failed to read CPU time in state from file: %s"

    invoke-static {v3, v2, v5, v4}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 526
    .end local v2    # "e":Ljava/lang/Exception;
    return-object v1
.end method

.method private static toCpusetCategoriesStr(I)Ljava/lang/String;
    .registers 3
    .param p0, "cpusetCategories"    # I

    .line 681
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 682
    .local v0, "builder":Ljava/lang/StringBuilder;
    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_e

    .line 683
    const-string v1, "FLAG_CPUSET_CATEGORY_TOP_APP"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 685
    :cond_e
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_22

    .line 686
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1d

    .line 687
    const/16 v1, 0x7c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 689
    :cond_1d
    const-string v1, "FLAG_CPUSET_CATEGORY_BACKGROUND"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 691
    :cond_22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public dump(Landroid/util/IndentingPrintWriter;)V
    .registers 6
    .param p1, "writer"    # Landroid/util/IndentingPrintWriter;

    .line 263
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "*%s*\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 264
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 266
    iget-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "mCpusetDir = %s\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 267
    iget-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "mCpuFreqDir = %s\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 268
    iget-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mProcStatFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "mProcStatFile = %s\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 269
    iget-boolean v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mIsEnabled:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "mIsEnabled = %s\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 270
    iget-boolean v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mHasTimeInStateFile:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "mHasTimeInStateFile = %s\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 271
    iget-wide v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadUptimeMillis:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "mLastReadUptimeMillis = %d\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 272
    iget-wide v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mMinReadIntervalMillis:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "mMinReadIntervalMillis = %d\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 274
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Cpuset categories by CPU core:\n"

    invoke-virtual {p1, v1, v0}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 275
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 276
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_90
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const-string v2, "CPU core id = %d, %s\n"

    if-ge v0, v1, :cond_b8

    .line 277
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    .line 278
    invoke-virtual {v3, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/server/cpu/CpuInfoReader;->toCpusetCategoriesStr(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 277
    invoke-virtual {p1, v2, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 276
    add-int/lit8 v0, v0, 0x1

    goto :goto_90

    :cond_b8
    nop

    .line 280
    .end local v0    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 282
    const-string v0, "Cpu frequency policy directories by policy id:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 283
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 284
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_c5
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_e9

    .line 285
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    .line 286
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 285
    const-string v3, "Policy id = %d, Dir = %s\n"

    invoke-virtual {p1, v3, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 284
    add-int/lit8 v0, v0, 0x1

    goto :goto_c5

    :cond_e9
    nop

    .line 288
    .end local v0    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 290
    const-string v0, "Static cpu frequency policy infos by policy id:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 291
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 292
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_f6
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_11a

    .line 293
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    .line 294
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 293
    const-string v3, "Policy id = %d, %s\n"

    invoke-virtual {p1, v3, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 292
    add-int/lit8 v0, v0, 0x1

    goto :goto_f6

    :cond_11a
    nop

    .line 296
    .end local v0    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 298
    const-string v0, "Cpu time in frequency state by policy id:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 299
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 300
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_127
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mTimeInStateByPolicyId:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_14b

    .line 301
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mTimeInStateByPolicyId:Landroid/util/SparseArray;

    .line 302
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mTimeInStateByPolicyId:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 301
    const-string v3, "Policy id = %d, Time(millis) in state by CPU frequency(KHz) = %s\n"

    invoke-virtual {p1, v3, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 300
    add-int/lit8 v0, v0, 0x1

    goto :goto_127

    :cond_14b
    nop

    .line 304
    .end local v0    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 306
    const-string v0, "Last read CPU infos:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 307
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 308
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_158
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadCpuInfos:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_172

    .line 309
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadCpuInfos:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "%s\n"

    invoke-virtual {p1, v3, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 308
    add-int/lit8 v0, v0, 0x1

    goto :goto_158

    :cond_172
    nop

    .line 311
    .end local v0    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 313
    const-string v0, "Latest cumulative CPU usage stats by CPU core:"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 314
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 315
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_17f
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCumulativeCpuUsageStats:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1a1

    .line 316
    iget-object v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCumulativeCpuUsageStats:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mCumulativeCpuUsageStats:Landroid/util/SparseArray;

    .line 317
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 316
    invoke-virtual {p1, v2, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 315
    add-int/lit8 v0, v0, 0x1

    goto :goto_17f

    :cond_1a1
    nop

    .line 319
    .end local v0    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 321
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 322
    return-void
.end method

.method public init()Z
    .registers 7

    .line 115
    iget-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-lez v0, :cond_12

    .line 116
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v1, "Ignoring duplicate CpuInfoReader init request"

    invoke-static {v0, v1}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-boolean v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mIsEnabled:Z

    return v0

    .line 119
    :cond_12
    iget-object v0, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqDir:Ljava/io/File;

    new-instance v1, Lcom/android/server/cpu/CpuInfoReader$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/cpu/CpuInfoReader$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    .line 121
    .local v0, "policyDirs":[Ljava/io/File;
    const/4 v1, 0x0

    if-eqz v0, :cond_23

    array-length v2, v0

    if-nez v2, :cond_25

    :cond_23
    goto/16 :goto_ca

    .line 126
    :cond_25
    invoke-direct {p0, v0}, Lcom/android/server/cpu/CpuInfoReader;->populateCpuFreqPolicyDirsById([Ljava/io/File;)V

    .line 127
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-nez v2, :cond_40

    .line 128
    sget-object v2, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 129
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 128
    const-string v4, "Failed to parse CPU frequency policy directory paths: %s"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 130
    return v1

    .line 132
    :cond_40
    invoke-direct {p0}, Lcom/android/server/cpu/CpuInfoReader;->readStaticPolicyInfo()V

    .line 133
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-nez v2, :cond_5b

    .line 134
    sget-object v2, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 135
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 134
    const-string v4, "Failed to read static CPU frequency policy info from policy dirs: %s"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    return v1

    .line 138
    :cond_5b
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mProcStatFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_75

    .line 139
    sget-object v2, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mProcStatFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Missing proc stat file at %s"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 140
    return v1

    .line 142
    :cond_75
    invoke-direct {p0}, Lcom/android/server/cpu/CpuInfoReader;->readCpusetCategories()V

    .line 143
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-nez v2, :cond_92

    .line 144
    sget-object v2, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetDir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Failed to read cpuset information from %s"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 145
    return v1

    .line 152
    :cond_92
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_93
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_bb

    iget-boolean v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mHasTimeInStateFile:Z

    if-nez v2, :cond_bb

    .line 156
    iget-boolean v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mHasTimeInStateFile:Z

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    const-string/jumbo v5, "stats/time_in_state"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    or-int/2addr v2, v3

    iput-boolean v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mHasTimeInStateFile:Z

    .line 152
    add-int/lit8 v1, v1, 0x1

    goto :goto_93

    .line 159
    .end local v1    # "i":I
    :cond_bb
    iget-boolean v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mHasTimeInStateFile:Z

    if-nez v1, :cond_c6

    .line 160
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v2, "Time in state file not available for any cpufreq policy"

    invoke-static {v1, v2}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    :cond_c6
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/cpu/CpuInfoReader;->mIsEnabled:Z

    .line 163
    return v1

    .line 122
    :goto_ca
    sget-object v2, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqDir:Ljava/io/File;

    .line 123
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 122
    const-string v4, "Missing CPU frequency policy directories at %s"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    return v1
.end method

.method public readCpuInfos()Landroid/util/SparseArray;
    .registers 31
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/cpu/CpuInfoReader$CpuInfo;",
            ">;"
        }
    .end annotation

    .line 173
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/android/server/cpu/CpuInfoReader;->mIsEnabled:Z

    const/4 v2, 0x0

    if-nez v1, :cond_8

    .line 174
    return-object v2

    .line 176
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 177
    .local v3, "uptimeMillis":J
    iget-wide v5, v0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadUptimeMillis:J

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-lez v1, :cond_3a

    iget-wide v5, v0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadUptimeMillis:J

    sub-long v5, v3, v5

    iget-wide v9, v0, Lcom/android/server/cpu/CpuInfoReader;->mMinReadIntervalMillis:J

    cmp-long v1, v5, v9

    if-gez v1, :cond_3a

    .line 179
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget-wide v5, v0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadUptimeMillis:J

    sub-long v5, v3, v5

    .line 181
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-wide v5, v0, Lcom/android/server/cpu/CpuInfoReader;->mMinReadIntervalMillis:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v2, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 179
    const-string v5, "Skipping reading from device and returning the last read CpuInfos. Last read was %d ms ago, min read interval is %d ms"

    invoke-static {v1, v5, v2}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 182
    iget-object v1, v0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadCpuInfos:Landroid/util/SparseArray;

    return-object v1

    .line 184
    :cond_3a
    iput-wide v3, v0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadUptimeMillis:J

    .line 185
    iput-object v2, v0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadCpuInfos:Landroid/util/SparseArray;

    .line 186
    invoke-direct/range {p0 .. p0}, Lcom/android/server/cpu/CpuInfoReader;->readLatestCpuUsageStats()Landroid/util/SparseArray;

    move-result-object v1

    .line 187
    .local v1, "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    if-eqz v1, :cond_1f0

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-nez v5, :cond_50

    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    goto/16 :goto_1f4

    .line 191
    :cond_50
    invoke-direct/range {p0 .. p0}, Lcom/android/server/cpu/CpuInfoReader;->readDynamicPolicyInfo()Landroid/util/SparseArray;

    move-result-object v5

    .line 192
    .local v5, "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-nez v6, :cond_62

    .line 193
    sget-object v6, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v7, "Failed to read dynamic policy infos"

    invoke-static {v6, v7}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    return-object v2

    .line 196
    :cond_62
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    .line 197
    .local v2, "cpuInfoByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuInfo;>;"
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_68
    iget-object v9, v0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v9}, Landroid/util/SparseArray;->size()I

    move-result v9

    if-ge v6, v9, :cond_1ea

    .line 198
    iget-object v9, v0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v9, v6}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    .line 199
    .local v9, "policyId":I
    iget-object v10, v0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v10, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;

    .line 200
    .local v10, "staticPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;
    invoke-virtual {v5, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;

    .line 201
    .local v11, "dynamicPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;
    if-nez v11, :cond_9c

    .line 202
    sget-object v12, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    const-string v14, "Missing dynamic policy info for policy ID %d"

    invoke-static {v12, v14, v13}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 203
    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    move-object v1, v5

    goto/16 :goto_1dd

    .line 205
    :cond_9c
    iget-wide v12, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->curCpuFreqKHz:J

    cmp-long v12, v12, v7

    if-eqz v12, :cond_1c6

    iget-wide v12, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->maxCpuFreqKHz:J

    cmp-long v12, v12, v7

    if-nez v12, :cond_b1

    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    move-object v1, v5

    move/from16 v28, v9

    goto/16 :goto_1cd

    .line 211
    :cond_b1
    iget-wide v12, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->curCpuFreqKHz:J

    iget-wide v14, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->maxCpuFreqKHz:J

    cmp-long v12, v12, v14

    if-lez v12, :cond_db

    .line 212
    sget-object v12, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    iget-wide v13, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->curCpuFreqKHz:J

    .line 214
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    iget-wide v14, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->maxCpuFreqKHz:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v13, v14, v15}, [Ljava/lang/Object;

    move-result-object v13

    .line 212
    const-string v14, "Current CPU frequency (%d) is greater than maximum CPU frequency (%d) for policy ID (%d). Skipping CPU frequency policy"

    invoke-static {v12, v14, v13}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 215
    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    move-object v1, v5

    goto/16 :goto_1dd

    .line 217
    :cond_db
    const/4 v12, 0x0

    .local v12, "coreIdx":I
    :goto_dc
    iget-object v13, v10, Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;->relatedCpuCores:Landroid/util/IntArray;

    invoke-virtual {v13}, Landroid/util/IntArray;->size()I

    move-result v13

    if-ge v12, v13, :cond_1be

    .line 218
    iget-object v13, v10, Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;->relatedCpuCores:Landroid/util/IntArray;

    invoke-virtual {v13, v12}, Landroid/util/IntArray;->get(I)I

    move-result v13

    .line 219
    .local v13, "relatedCpuCore":I
    invoke-virtual {v2, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;

    .line 220
    .local v15, "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    if-eqz v15, :cond_10f

    .line 221
    sget-object v14, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 222
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    filled-new-array/range {v16 .. v16}, [Ljava/lang/Object;

    move-result-object v7

    .line 221
    const-string v8, "CPU info already available for the CPU core %d"

    invoke-static {v14, v8, v7}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 223
    iget-boolean v7, v15, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;->isOnline:Z

    if-eqz v7, :cond_10f

    .line 224
    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    move-object v1, v5

    move/from16 v28, v9

    goto/16 :goto_1af

    .line 227
    :cond_10f
    iget-object v7, v0, Lcom/android/server/cpu/CpuInfoReader;->mCpusetCategoriesByCpus:Landroid/util/SparseIntArray;

    const/4 v8, -0x1

    invoke-virtual {v7, v13, v8}, Landroid/util/SparseIntArray;->get(II)I

    move-result v7

    .line 228
    .local v7, "cpusetCategories":I
    if-gez v7, :cond_130

    .line 229
    sget-object v8, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 230
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    .line 229
    move-wide/from16 v25, v3

    .end local v3    # "uptimeMillis":J
    .local v25, "uptimeMillis":J
    const-string v3, "Missing cpuset information for the CPU core %d"

    invoke-static {v8, v3, v14}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 231
    move-object/from16 v29, v1

    move-object v1, v5

    move/from16 v28, v9

    goto/16 :goto_1af

    .line 233
    .end local v25    # "uptimeMillis":J
    .restart local v3    # "uptimeMillis":J
    :cond_130
    move-wide/from16 v25, v3

    .end local v3    # "uptimeMillis":J
    .restart local v25    # "uptimeMillis":J
    invoke-virtual {v1, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;

    .line 234
    .local v3, "usageStats":Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;
    iget-object v4, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->affectedCpuCores:Landroid/util/IntArray;

    invoke-virtual {v4, v13}, Landroid/util/IntArray;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_161

    .line 235
    new-instance v4, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;

    move-object v8, v1

    .end local v1    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .local v8, "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    iget-wide v0, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->maxCpuFreqKHz:J

    const-wide/16 v22, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    move-object v14, v4

    move-object/from16 v27, v15

    .end local v15    # "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    .local v27, "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    move v15, v13

    move/from16 v16, v7

    move-wide/from16 v20, v0

    move-object/from16 v24, v3

    invoke-direct/range {v14 .. v24}, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;-><init>(IIZJJJLcom/android/server/cpu/CpuInfoReader$CpuUsageStats;)V

    invoke-virtual {v2, v13, v4}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 239
    move-object v1, v5

    move-object/from16 v29, v8

    move/from16 v28, v9

    goto :goto_1af

    .line 243
    .end local v8    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .end local v27    # "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    .restart local v1    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .restart local v15    # "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    :cond_161
    move-object v8, v1

    move-object/from16 v27, v15

    .end local v1    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .end local v15    # "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    .restart local v8    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .restart local v27    # "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    if-nez v3, :cond_17b

    .line 244
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 245
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 244
    const-string v4, "Missing CPU usage information for online CPU core %d"

    invoke-static {v0, v4, v1}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 246
    move-object v1, v5

    move-object/from16 v29, v8

    move/from16 v28, v9

    goto :goto_1af

    .line 248
    :cond_17b
    new-instance v0, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;

    iget-wide v14, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->curCpuFreqKHz:J

    move-object v1, v5

    .end local v5    # "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    .local v1, "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    iget-wide v4, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->maxCpuFreqKHz:J

    move-object/from16 v29, v8

    move/from16 v28, v9

    .end local v8    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .end local v9    # "policyId":I
    .local v28, "policyId":I
    .local v29, "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    iget-wide v8, v11, Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;->avgTimeInStateCpuFreqKHz:J

    const/16 v17, 0x1

    move-wide/from16 v18, v14

    move-object v14, v0

    move v15, v13

    move/from16 v16, v7

    move-wide/from16 v20, v4

    move-wide/from16 v22, v8

    move-object/from16 v24, v3

    invoke-direct/range {v14 .. v24}, Lcom/android/server/cpu/CpuInfoReader$CpuInfo;-><init>(IIZJJJLcom/android/server/cpu/CpuInfoReader$CpuUsageStats;)V

    .line 251
    .local v0, "cpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    invoke-virtual {v2, v13, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 252
    sget-boolean v4, Lcom/android/server/cpu/CpuMonitorService;->DEBUG:Z

    if-eqz v4, :cond_1af

    .line 253
    sget-object v4, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v0, v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v8, "Added %s for CPU core %d"

    invoke-static {v4, v8, v5}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 217
    .end local v0    # "cpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    .end local v3    # "usageStats":Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;
    .end local v7    # "cpusetCategories":I
    .end local v13    # "relatedCpuCore":I
    .end local v27    # "prevCpuInfo":Lcom/android/server/cpu/CpuInfoReader$CpuInfo;
    :cond_1af
    :goto_1af
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move-object v5, v1

    move-wide/from16 v3, v25

    move/from16 v9, v28

    move-object/from16 v1, v29

    const-wide/16 v7, 0x0

    goto/16 :goto_dc

    .end local v25    # "uptimeMillis":J
    .end local v28    # "policyId":I
    .end local v29    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .local v1, "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .local v3, "uptimeMillis":J
    .restart local v5    # "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    .restart local v9    # "policyId":I
    :cond_1be
    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    move-object v1, v5

    move/from16 v28, v9

    .end local v3    # "uptimeMillis":J
    .end local v5    # "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    .end local v9    # "policyId":I
    .local v1, "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    .restart local v25    # "uptimeMillis":J
    .restart local v28    # "policyId":I
    .restart local v29    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    goto :goto_1dd

    .line 205
    .end local v12    # "coreIdx":I
    .end local v25    # "uptimeMillis":J
    .end local v28    # "policyId":I
    .end local v29    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .local v1, "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .restart local v3    # "uptimeMillis":J
    .restart local v5    # "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    .restart local v9    # "policyId":I
    :cond_1c6
    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    move-object v1, v5

    move/from16 v28, v9

    .line 207
    .end local v3    # "uptimeMillis":J
    .end local v5    # "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    .end local v9    # "policyId":I
    .local v1, "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    .restart local v25    # "uptimeMillis":J
    .restart local v28    # "policyId":I
    .restart local v29    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    :goto_1cd
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 208
    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 207
    const-string v4, "Current and maximum CPU frequency information mismatch/missing for policy ID %d"

    invoke-static {v0, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 209
    nop

    .line 197
    .end local v10    # "staticPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$StaticPolicyInfo;
    .end local v11    # "dynamicPolicyInfo":Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;
    .end local v28    # "policyId":I
    :goto_1dd
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    move-object v5, v1

    move-wide/from16 v3, v25

    move-object/from16 v1, v29

    const-wide/16 v7, 0x0

    goto/16 :goto_68

    .end local v25    # "uptimeMillis":J
    .end local v29    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .local v1, "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .restart local v3    # "uptimeMillis":J
    .restart local v5    # "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    :cond_1ea
    nop

    .line 257
    .end local v6    # "i":I
    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/android/server/cpu/CpuInfoReader;->mLastReadCpuInfos:Landroid/util/SparseArray;

    .line 258
    return-object v2

    .line 187
    .end local v2    # "cpuInfoByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuInfo;>;"
    .end local v5    # "dynamicPolicyInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$DynamicPolicyInfo;>;"
    :cond_1f0
    move-object/from16 v29, v1

    move-wide/from16 v25, v3

    .line 188
    .end local v1    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    .end local v3    # "uptimeMillis":J
    .restart local v25    # "uptimeMillis":J
    .restart local v29    # "cpuUsageStatsByCpus":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/cpu/CpuInfoReader$CpuUsageStats;>;"
    :goto_1f4
    sget-object v1, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    const-string v3, "Failed to read latest CPU usage stats"

    invoke-static {v1, v3}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    return-object v2
.end method

.method setCpuFreqDir(Ljava/io/File;)Z
    .registers 10
    .param p1, "cpuFreqDir"    # Ljava/io/File;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 331
    new-instance v0, Lcom/android/server/cpu/CpuInfoReader$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/cpu/CpuInfoReader$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    .line 333
    .local v0, "cpuFreqPolicyDirs":[Ljava/io/File;
    const/4 v1, 0x0

    if-eqz v0, :cond_f

    array-length v2, v0

    if-nez v2, :cond_10

    :cond_f
    goto :goto_45

    .line 338
    :cond_10
    invoke-direct {p0, v0}, Lcom/android/server/cpu/CpuInfoReader;->populateCpuFreqPolicyDirsById([Ljava/io/File;)V

    .line 339
    iget-object v2, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 340
    .local v2, "numCpuFreqPolicyDirs":I
    iget-object v3, p0, Lcom/android/server/cpu/CpuInfoReader;->mStaticPolicyInfoById:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    .line 341
    .local v3, "numStaticPolicyInfos":I
    if-eqz v2, :cond_23

    if-eq v2, v3, :cond_24

    :cond_23
    goto :goto_28

    .line 350
    :cond_24
    iput-object p1, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqDir:Ljava/io/File;

    .line 351
    const/4 v1, 0x1

    return v1

    .line 342
    :goto_28
    sget-object v4, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 345
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 346
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 342
    const-string v6, "Failed to set CPU frequency directory to %s. Total CPU frequency policies (%d) under new path is either 0 or not equal to initial total CPU frequency policies. Clearing CPU frequency policy directories"

    invoke-static {v4, v6, v5}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 347
    iget-object v4, p0, Lcom/android/server/cpu/CpuInfoReader;->mCpuFreqPolicyDirsById:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->clear()V

    .line 348
    return v1

    .line 334
    .end local v2    # "numCpuFreqPolicyDirs":I
    .end local v3    # "numStaticPolicyInfos":I
    :goto_45
    sget-object v2, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    .line 335
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 334
    const-string v4, "Failed to set CPU frequency directory. Missing policy directories at %s"

    invoke-static {v2, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 336
    return v1
.end method

.method setProcStatFile(Ljava/io/File;)Z
    .registers 5
    .param p1, "procStatFile"    # Ljava/io/File;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 361
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_17

    .line 362
    sget-object v0, Lcom/android/server/cpu/CpuMonitorService;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Missing proc stat file at %s"

    invoke-static {v0, v2, v1}, Lcom/android/server/utils/Slogf;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 363
    const/4 v0, 0x0

    return v0

    .line 365
    :cond_17
    iput-object p1, p0, Lcom/android/server/cpu/CpuInfoReader;->mProcStatFile:Ljava/io/File;

    .line 366
    const/4 v0, 0x1

    return v0
.end method
