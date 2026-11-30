.class public Lcom/android/commands/monkey/Monkey;
.super Ljava/lang/Object;
.source "Monkey.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/commands/monkey/Monkey$KillSelfHandler;,
        Lcom/android/commands/monkey/Monkey$ActivityController;
    }
.end annotation


# static fields
.field private static final DEBUG_ALLOW_ANY_RESTARTS:I = 0x0

.field private static final DEBUG_ALLOW_ANY_STARTS:I = 0x0

.field private static NUM_READ_TOMBSTONE_RETRIES:I = 0x0

.field private static final TOMBSTONES_PATH:Ljava/io/File;

.field private static final TOMBSTONE_PREFIX:Ljava/lang/String; = "tombstone_"

.field public static currentIntent:Landroid/content/Intent;

.field public static currentPackage:Ljava/lang/String;


# instance fields
.field private mAbort:Z

.field private mAm:Landroid/app/IActivityManager;

.field private mArgs:[Ljava/lang/String;

.field private mBugreportFrequency:J

.field mCount:I

.field private mCountEvents:Z

.field private mCurArgData:Ljava/lang/String;

.field mDeviceSleepTime:J

.field mDroppedFlipEvents:J

.field mDroppedKeyEvents:J

.field mDroppedPointerEvents:J

.field mDroppedRotationEvents:J

.field mDroppedTrackballEvents:J

.field mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

.field mFactors:[F

.field private mGenerateHprof:Z

.field private mGetPeriodicBugreport:Z

.field private mIgnoreCrashes:Z

.field private mIgnoreNativeCrashes:Z

.field private mIgnoreSecurityExceptions:Z

.field private mIgnoreTimeouts:Z

.field private mKillProcessAfterError:Z

.field private mMainApps:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/content/ComponentName;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMainCategories:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMatchDescription:Ljava/lang/String;

.field private mMonitorNativeCrashes:Z

.field private mNetworkMonitor:Lcom/android/commands/monkey/MonkeyNetworkMonitor;

.field private mNextArg:I

.field private mPermissionTargetSystem:Z

.field private mPkgBlacklistFile:Ljava/lang/String;

.field private mPkgWhitelistFile:Ljava/lang/String;

.field private mPm:Landroid/content/pm/IPackageManager;

.field mProfileWaitTime:J

.field mRandom:Ljava/util/Random;

.field mRandomizeScript:Z

.field mRandomizeThrottle:Z

.field private mReportProcessName:Ljava/lang/String;

.field private mRequestAnrBugreport:Z

.field private mRequestAnrTraces:Z

.field private mRequestAppCrashBugreport:Z

.field private mRequestBugreport:Z

.field private mRequestDumpsysMemInfo:Z

.field private mRequestPeriodicBugreport:Z

.field private mRequestProcRank:Z

.field private mRequestWatchdogBugreport:Z

.field private mScriptFileNames:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mScriptLog:Z

.field mSeed:J

.field private mSendNoEvents:Z

.field private mServerPort:I

.field private mSetupFileName:Ljava/lang/String;

.field mThrottle:J

.field private mTombstones:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mVerbose:I

.field private mWatchdogWaiting:Z

.field private mWm:Landroid/view/IWindowManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIgnoreCrashes(Lcom/android/commands/monkey/Monkey;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreCrashes:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIgnoreTimeouts(Lcom/android/commands/monkey/Monkey;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreTimeouts:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmKillProcessAfterError(Lcom/android/commands/monkey/Monkey;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/commands/monkey/Monkey;->mKillProcessAfterError:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMatchDescription(Lcom/android/commands/monkey/Monkey;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/android/commands/monkey/Monkey;->mMatchDescription:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPm(Lcom/android/commands/monkey/Monkey;)Landroid/content/pm/IPackageManager;
    .registers 1

    iget-object p0, p0, Lcom/android/commands/monkey/Monkey;->mPm:Landroid/content/pm/IPackageManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequestBugreport(Lcom/android/commands/monkey/Monkey;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/commands/monkey/Monkey;->mRequestBugreport:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerbose(Lcom/android/commands/monkey/Monkey;)I
    .registers 1

    iget p0, p0, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWatchdogWaiting(Lcom/android/commands/monkey/Monkey;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/commands/monkey/Monkey;->mWatchdogWaiting:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmAbort(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mAbort:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmReportProcessName(Lcom/android/commands/monkey/Monkey;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/android/commands/monkey/Monkey;->mReportProcessName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestAnrBugreport(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrBugreport:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestAnrTraces(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrTraces:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestAppCrashBugreport(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mRequestAppCrashBugreport:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestDumpsysMemInfo(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mRequestDumpsysMemInfo:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestProcRank(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mRequestProcRank:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestWatchdogBugreport(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mRequestWatchdogBugreport:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWatchdogWaiting(Lcom/android/commands/monkey/Monkey;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/commands/monkey/Monkey;->mWatchdogWaiting:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 242
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/tombstones"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/commands/monkey/Monkey;->TOMBSTONES_PATH:Ljava/io/File;

    .line 246
    const/4 v0, 0x5

    sput v0, Lcom/android/commands/monkey/Monkey;->NUM_READ_TOMBSTONE_RETRIES:I

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mCountEvents:Z

    .line 122
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrTraces:Z

    .line 128
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestDumpsysMemInfo:Z

    .line 134
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrBugreport:Z

    .line 140
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestWatchdogBugreport:Z

    .line 146
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mWatchdogWaiting:Z

    .line 152
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestAppCrashBugreport:Z

    .line 155
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mGetPeriodicBugreport:Z

    .line 160
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestPeriodicBugreport:Z

    .line 163
    const-wide/16 v1, 0xa

    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mBugreportFrequency:J

    .line 171
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestProcRank:Z

    .line 189
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    .line 192
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/commands/monkey/Monkey;->mMainApps:Ljava/util/HashMap;

    .line 195
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mThrottle:J

    .line 198
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRandomizeThrottle:Z

    .line 201
    const/16 v3, 0x3e8

    iput v3, p0, Lcom/android/commands/monkey/Monkey;->mCount:I

    .line 204
    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mSeed:J

    .line 207
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mRandom:Ljava/util/Random;

    .line 210
    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mDroppedKeyEvents:J

    .line 212
    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mDroppedPointerEvents:J

    .line 214
    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mDroppedTrackballEvents:J

    .line 216
    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mDroppedFlipEvents:J

    .line 218
    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mDroppedRotationEvents:J

    .line 221
    const-wide/16 v1, 0x1388

    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mProfileWaitTime:J

    .line 224
    const-wide/16 v1, 0x7530

    iput-wide v1, p0, Lcom/android/commands/monkey/Monkey;->mDeviceSleepTime:J

    .line 226
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRandomizeScript:Z

    .line 228
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mScriptLog:Z

    .line 231
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mRequestBugreport:Z

    .line 234
    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mSetupFileName:Ljava/lang/String;

    .line 237
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    .line 240
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/commands/monkey/Monkey;->mServerPort:I

    .line 248
    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mTombstones:Ljava/util/HashSet;

    .line 250
    const/16 v1, 0xc

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    .line 254
    new-instance v1, Lcom/android/commands/monkey/MonkeyNetworkMonitor;

    invoke-direct {v1}, Lcom/android/commands/monkey/MonkeyNetworkMonitor;-><init>()V

    iput-object v1, p0, Lcom/android/commands/monkey/Monkey;->mNetworkMonitor:Lcom/android/commands/monkey/MonkeyNetworkMonitor;

    .line 256
    iput-boolean v0, p0, Lcom/android/commands/monkey/Monkey;->mPermissionTargetSystem:Z

    return-void
.end method

.method private checkInternalConfiguration()Z
    .registers 2

    .line 1005
    const/4 v0, 0x1

    return v0
.end method

.method private checkNativeCrashes()Z
    .registers 12

    .line 1287
    sget-object v0, Lcom/android/commands/monkey/Monkey;->TOMBSTONES_PATH:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 1291
    .local v0, "tombstones":[Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_89

    array-length v2, v0

    if-nez v2, :cond_e

    goto/16 :goto_89

    .line 1296
    :cond_e
    const/4 v2, 0x0

    .line 1299
    .local v2, "result":Z
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1300
    .local v3, "newStones":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Long;>;"
    array-length v4, v0

    :goto_15
    if-ge v1, v4, :cond_86

    aget-object v5, v0, v1

    .line 1301
    .local v5, "t":Ljava/lang/String;
    const-string v6, "tombstone_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_83

    .line 1302
    new-instance v6, Ljava/io/File;

    sget-object v7, Lcom/android/commands/monkey/Monkey;->TOMBSTONES_PATH:Ljava/io/File;

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1303
    .local v6, "f":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1304
    iget-object v7, p0, Lcom/android/commands/monkey/Monkey;->mTombstones:Ljava/util/HashSet;

    if-eqz v7, :cond_47

    iget-object v7, p0, Lcom/android/commands/monkey/Monkey;->mTombstones:Ljava/util/HashSet;

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_83

    .line 1305
    :cond_47
    const/4 v2, 0x1

    .line 1306
    sget-object v7, Lcom/android/commands/monkey/Monkey;->TOMBSTONES_PATH:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/android/commands/monkey/Monkey;->waitForTombstoneToBeWritten(Ljava/nio/file/Path;)V

    .line 1307
    sget-object v7, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "** New tombstone found: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", size: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 1308
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1307
    invoke-virtual {v7, v8}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1300
    .end local v5    # "t":Ljava/lang/String;
    .end local v6    # "f":Ljava/io/File;
    :cond_83
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 1314
    :cond_86
    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mTombstones:Ljava/util/HashSet;

    .line 1316
    return v2

    .line 1292
    .end local v2    # "result":Z
    .end local v3    # "newStones":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Long;>;"
    :cond_89
    :goto_89
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/commands/monkey/Monkey;->mTombstones:Ljava/util/HashSet;

    .line 1293
    return v1
.end method

.method private commandLineReport(Ljava/lang/String;Ljava/lang/String;)V
    .registers 15
    .param p1, "reportName"    # Ljava/lang/String;
    .param p2, "command"    # Ljava/lang/String;

    .line 482
    sget-object v0, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 483
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    .line 485
    .local v0, "rt":Ljava/lang/Runtime;
    :try_start_1c
    iget-boolean v1, p0, Lcom/android/commands/monkey/Monkey;->mRequestBugreport:Z

    if-eqz v1, :cond_35

    .line 486
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/FileWriter;

    new-instance v4, Ljava/io/File;

    .line 487
    invoke-static {}, Landroid/os/Environment;->getLegacyExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v1, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_34} :catch_b0

    goto :goto_36

    :cond_35
    const/4 v1, 0x0

    .line 490
    .local v1, "logOutput":Ljava/io/Writer;
    :goto_36
    :try_start_36
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v3

    .line 493
    .local v3, "p":Ljava/lang/Process;
    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    .line 494
    .local v4, "inStream":Ljava/io/InputStream;
    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 495
    .local v5, "inReader":Ljava/io/InputStreamReader;
    new-instance v6, Ljava/io/BufferedReader;

    invoke-direct {v6, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 497
    .local v6, "inBuffer":Ljava/io/BufferedReader;
    :goto_4c
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    move-object v8, v7

    .local v8, "s":Ljava/lang/String;
    if-eqz v7, :cond_78

    .line 498
    iget-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestBugreport:Z
    :try_end_55
    .catchall {:try_start_36 .. :try_end_55} :catchall_a4

    if-eqz v7, :cond_72

    .line 504
    :try_start_57
    invoke-virtual {v1, v8}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 505
    const-string v7, "\n"

    invoke-virtual {v1, v7}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_5f} :catch_60
    .catchall {:try_start_57 .. :try_end_5f} :catchall_a4

    .line 510
    goto :goto_4c

    .line 506
    :catch_60
    move-exception v7

    .line 507
    .local v7, "e":Ljava/io/IOException;
    :goto_61
    :try_start_61
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_68

    goto :goto_61

    .line 508
    :cond_68
    sget-object v9, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 509
    goto :goto_78

    .line 512
    .end local v7    # "e":Ljava/io/IOException;
    :cond_72
    sget-object v7, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    invoke-virtual {v7, v8}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    goto :goto_4c

    .line 516
    :cond_78
    :goto_78
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    move-result v7

    .line 517
    .local v7, "status":I
    sget-object v9, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "// "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " status was "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_61 .. :try_end_9e} :catchall_a4

    .line 518
    .end local v3    # "p":Ljava/lang/Process;
    .end local v4    # "inStream":Ljava/io/InputStream;
    .end local v5    # "inReader":Ljava/io/InputStreamReader;
    .end local v6    # "inBuffer":Ljava/io/BufferedReader;
    .end local v7    # "status":I
    .end local v8    # "s":Ljava/lang/String;
    if-eqz v1, :cond_a3

    :try_start_a0
    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_a3} :catch_b0

    .line 521
    .end local v1    # "logOutput":Ljava/io/Writer;
    :cond_a3
    goto :goto_d6

    .line 485
    .restart local v1    # "logOutput":Ljava/io/Writer;
    :catchall_a4
    move-exception v3

    if-eqz v1, :cond_af

    :try_start_a7
    invoke-virtual {v1}, Ljava/io/Writer;->close()V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_ab

    goto :goto_af

    :catchall_ab
    move-exception v4

    :try_start_ac
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "rt":Ljava/lang/Runtime;
    .end local p0    # "this":Lcom/android/commands/monkey/Monkey;
    .end local p1    # "reportName":Ljava/lang/String;
    .end local p2    # "command":Ljava/lang/String;
    :cond_af
    :goto_af
    throw v3
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_b0} :catch_b0

    .line 518
    .end local v1    # "logOutput":Ljava/io/Writer;
    .restart local v0    # "rt":Ljava/lang/Runtime;
    .restart local p0    # "this":Lcom/android/commands/monkey/Monkey;
    .restart local p1    # "reportName":Ljava/lang/String;
    .restart local p2    # "command":Ljava/lang/String;
    :catch_b0
    move-exception v1

    .line 519
    .local v1, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "// Exception from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 520
    sget-object v2, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 522
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_d6
    return-void
.end method

.method private getBugreport(Ljava/lang/String;)V
    .registers 5
    .param p1, "reportName"    # Ljava/lang/String;

    .line 540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/android/commands/monkey/MonkeyUtils;->toCalendarTime(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 541
    const-string v0, "[ ,:]"

    const-string v1, "_"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 542
    .local v0, "bugreportName":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bugreport"

    invoke-direct {p0, v1, v2}, Lcom/android/commands/monkey/Monkey;->commandLineReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    return-void
.end method

.method private getMainApps()Z
    .registers 17

    .line 1055
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_3
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1056
    .local v0, "N":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_a
    if-ge v3, v0, :cond_108

    .line 1057
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.MAIN"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1058
    .local v4, "intent":Landroid/content/Intent;
    iget-object v5, v1, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1059
    .local v5, "category":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_24

    .line 1060
    invoke-virtual {v4, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1062
    :cond_24
    iget-object v6, v1, Lcom/android/commands/monkey/Monkey;->mPm:Landroid/content/pm/IPackageManager;

    .line 1063
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v11

    .line 1062
    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    move-object v7, v4

    invoke-interface/range {v6 .. v11}, Landroid/content/pm/IPackageManager;->queryIntentActivities(Landroid/content/Intent;Ljava/lang/String;JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v6

    .line 1063
    invoke-virtual {v6}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v6

    .line 1064
    .local v6, "mainApps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v6, :cond_eb

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    if-nez v7, :cond_40

    goto/16 :goto_eb

    .line 1068
    :cond_40
    iget v7, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    const/4 v8, 0x2

    if-lt v7, v8, :cond_5d

    .line 1069
    sget-object v7, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "// Selecting main activities from category "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1071
    :cond_5d
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 1072
    .local v7, "NA":I
    const/4 v9, 0x0

    .local v9, "a":I
    :goto_62
    if-ge v9, v7, :cond_104

    .line 1073
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/ResolveInfo;

    .line 1074
    .local v10, "r":Landroid/content/pm/ResolveInfo;
    iget-object v11, v10, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v11, v11, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v11, v11, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 1075
    .local v11, "packageName":Ljava/lang/String;
    invoke-static {}, Lcom/android/commands/monkey/MonkeyUtils;->getPackageFilter()Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;

    move-result-object v12

    invoke-virtual {v12, v11}, Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;->checkEnteringPackage(Ljava/lang/String;)Z

    move-result v12
    :try_end_78
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_78} :catch_11b

    const-string v13, ")"

    const-string v14, " (from package "

    if-eqz v12, :cond_b9

    .line 1076
    :try_start_7e
    iget v12, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    if-lt v12, v8, :cond_aa

    .line 1077
    sget-object v12, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "//   + Using main activity "

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v15, v10, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v15, v15, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1080
    :cond_aa
    iget-object v8, v1, Lcom/android/commands/monkey/Monkey;->mMainApps:Ljava/util/HashMap;

    new-instance v12, Landroid/content/ComponentName;

    iget-object v13, v10, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v13, v13, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v12, v11, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v12, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e6

    .line 1083
    :cond_b9
    iget v8, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    const/4 v12, 0x3

    if-lt v8, v12, :cond_e6

    .line 1084
    sget-object v8, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "//   - NOT USING main activity "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v15, v10, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v15, v15, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1072
    .end local v10    # "r":Landroid/content/pm/ResolveInfo;
    .end local v11    # "packageName":Ljava/lang/String;
    :cond_e6
    :goto_e6
    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x2

    goto/16 :goto_62

    .line 1065
    .end local v7    # "NA":I
    .end local v9    # "a":I
    :cond_eb
    :goto_eb
    sget-object v7, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "// Warning: no activities found for category "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V
    :try_end_103
    .catch Landroid/os/RemoteException; {:try_start_7e .. :try_end_103} :catch_11b

    .line 1066
    nop

    .line 1056
    .end local v4    # "intent":Landroid/content/Intent;
    .end local v5    # "category":Ljava/lang/String;
    .end local v6    # "mainApps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_104
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_a

    .line 1093
    .end local v0    # "N":I
    .end local v3    # "i":I
    :cond_108
    nop

    .line 1095
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mMainApps:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-nez v0, :cond_119

    .line 1096
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v3, "** No activities found to run, monkey aborted."

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1097
    return v2

    .line 1100
    :cond_119
    const/4 v0, 0x1

    return v0

    .line 1090
    :catch_11b
    move-exception v0

    .line 1091
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v3, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v4, "** Failed talking with package manager!"

    invoke-virtual {v3, v4}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1092
    return v2
.end method

.method private getSystemInterfaces()Z
    .registers 5

    .line 1014
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    .line 1015
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 1016
    sget-object v0, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v2, "** Error: Unable to connect to activity manager; is the system running?"

    invoke-virtual {v0, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1018
    return v1

    .line 1021
    :cond_13
    const-string v0, "window"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IWindowManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWindowManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/commands/monkey/Monkey;->mWm:Landroid/view/IWindowManager;

    .line 1022
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mWm:Landroid/view/IWindowManager;

    if-nez v0, :cond_2b

    .line 1023
    sget-object v0, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v2, "** Error: Unable to connect to window manager; is the system running?"

    invoke-virtual {v0, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1025
    return v1

    .line 1028
    :cond_2b
    const-string v0, "package"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/pm/IPackageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/pm/IPackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/commands/monkey/Monkey;->mPm:Landroid/content/pm/IPackageManager;

    .line 1029
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mPm:Landroid/content/pm/IPackageManager;

    if-nez v0, :cond_43

    .line 1030
    sget-object v0, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v2, "** Error: Unable to connect to package manager; is the system running?"

    invoke-virtual {v0, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1032
    return v1

    .line 1036
    :cond_43
    :try_start_43
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    new-instance v2, Lcom/android/commands/monkey/Monkey$ActivityController;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/commands/monkey/Monkey$ActivityController;-><init>(Lcom/android/commands/monkey/Monkey;Lcom/android/commands/monkey/Monkey$ActivityController-IA;)V

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/app/IActivityManager;->setActivityController(Landroid/app/IActivityController;Z)V

    .line 1037
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mNetworkMonitor:Lcom/android/commands/monkey/MonkeyNetworkMonitor;

    iget-object v2, p0, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    invoke-virtual {v0, v2}, Lcom/android/commands/monkey/MonkeyNetworkMonitor;->register(Landroid/app/IActivityManager;)V
    :try_end_56
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_56} :catch_58

    .line 1041
    nop

    .line 1043
    return v3

    .line 1038
    :catch_58
    move-exception v0

    .line 1039
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v3, "** Failed talking with activity manager!"

    invoke-virtual {v2, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1040
    return v1
.end method

.method private static loadPackageListFromFile(Ljava/lang/String;Ljava/util/Set;)Z
    .registers 8
    .param p0, "fileName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 947
    .local p1, "list":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v0, ""

    const/4 v1, 0x0

    .line 949
    .local v1, "reader":Ljava/io/BufferedReader;
    :try_start_3
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v1, v2

    .line 951
    :cond_e
    :goto_e
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "s":Ljava/lang/String;
    if-eqz v2, :cond_2b

    .line 952
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 953
    .end local v3    # "s":Ljava/lang/String;
    .local v2, "s":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_e

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 954
    invoke-interface {p1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_2a} :catch_4c
    .catchall {:try_start_3 .. :try_end_2a} :catchall_4a

    goto :goto_e

    .line 961
    .end local v2    # "s":Ljava/lang/String;
    :cond_2b
    nop

    .line 963
    :try_start_2c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2f} :catch_30

    .line 966
    :goto_2f
    goto :goto_48

    .line 964
    :catch_30
    move-exception v2

    .line 965
    .local v2, "ioe":Ljava/io/IOException;
    sget-object v3, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .end local v2    # "ioe":Ljava/io/IOException;
    goto :goto_2f

    .line 969
    :goto_48
    const/4 v0, 0x1

    return v0

    .line 961
    :catchall_4a
    move-exception v2

    goto :goto_83

    .line 957
    :catch_4c
    move-exception v2

    .line 958
    .restart local v2    # "ioe":Ljava/io/IOException;
    :try_start_4d
    sget-object v3, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V
    :try_end_63
    .catchall {:try_start_4d .. :try_end_63} :catchall_4a

    .line 959
    nop

    .line 961
    if-eqz v1, :cond_81

    .line 963
    :try_start_66
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_69} :catch_6a

    .line 966
    goto :goto_81

    .line 964
    :catch_6a
    move-exception v3

    .line 965
    .local v3, "ioe":Ljava/io/IOException;
    sget-object v4, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 959
    .end local v3    # "ioe":Ljava/io/IOException;
    :cond_81
    :goto_81
    const/4 v0, 0x0

    return v0

    .line 961
    .end local v2    # "ioe":Ljava/io/IOException;
    :goto_83
    if-eqz v1, :cond_a0

    .line 963
    :try_start_85
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_88} :catch_89

    .line 966
    goto :goto_a0

    .line 964
    :catch_89
    move-exception v3

    .line 965
    .restart local v3    # "ioe":Ljava/io/IOException;
    sget-object v4, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 968
    .end local v3    # "ioe":Ljava/io/IOException;
    :cond_a0
    :goto_a0
    throw v2
.end method

.method private loadPackageLists()Z
    .registers 5

    .line 978
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mPkgWhitelistFile:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_f

    invoke-static {}, Lcom/android/commands/monkey/MonkeyUtils;->getPackageFilter()Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;->hasValidPackages()Z

    move-result v0

    if-eqz v0, :cond_1b

    :cond_f
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mPkgBlacklistFile:Ljava/lang/String;

    if-eqz v0, :cond_1b

    .line 980
    sget-object v0, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v2, "** Error: you can not specify a package blacklist together with a whitelist or individual packages (via -p)."

    invoke-virtual {v0, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 982
    return v1

    .line 984
    :cond_1b
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 985
    .local v0, "validPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/android/commands/monkey/Monkey;->mPkgWhitelistFile:Ljava/lang/String;

    if-eqz v2, :cond_2d

    iget-object v2, p0, Lcom/android/commands/monkey/Monkey;->mPkgWhitelistFile:Ljava/lang/String;

    .line 986
    invoke-static {v2, v0}, Lcom/android/commands/monkey/Monkey;->loadPackageListFromFile(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 987
    return v1

    .line 989
    :cond_2d
    invoke-static {}, Lcom/android/commands/monkey/MonkeyUtils;->getPackageFilter()Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;->addValidPackages(Ljava/util/Set;)V

    .line 990
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 991
    .local v2, "invalidPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v3, p0, Lcom/android/commands/monkey/Monkey;->mPkgBlacklistFile:Ljava/lang/String;

    if-eqz v3, :cond_46

    iget-object v3, p0, Lcom/android/commands/monkey/Monkey;->mPkgBlacklistFile:Ljava/lang/String;

    .line 992
    invoke-static {v3, v2}, Lcom/android/commands/monkey/Monkey;->loadPackageListFromFile(Ljava/lang/String;Ljava/util/Set;)Z

    move-result v3

    if-nez v3, :cond_46

    .line 993
    return v1

    .line 995
    :cond_46
    invoke-static {}, Lcom/android/commands/monkey/MonkeyUtils;->getPackageFilter()Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;->addInvalidPackages(Ljava/util/Set;)V

    .line 996
    const/4 v1, 0x1

    return v1
.end method

.method public static main([Ljava/lang/String;)V
    .registers 4
    .param p0, "args"    # [Ljava/lang/String;

    .line 562
    const-string v0, "com.android.commands.monkey"

    invoke-static {v0}, Landroid/os/Process;->setArgV0(Ljava/lang/String;)V

    .line 564
    new-instance v0, Lcom/android/commands/monkey/Monkey$KillSelfHandler;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/commands/monkey/Monkey$KillSelfHandler;-><init>(Lcom/android/commands/monkey/Monkey$KillSelfHandler-IA;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 565
    sget-object v0, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "args: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 566
    new-instance v0, Lcom/android/commands/monkey/Monkey;

    invoke-direct {v0}, Lcom/android/commands/monkey/Monkey;-><init>()V

    invoke-direct {v0, p0}, Lcom/android/commands/monkey/Monkey;->run([Ljava/lang/String;)I

    move-result v0

    .line 567
    .local v0, "resultCode":I
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 568
    return-void
.end method

.method private nextArg()Ljava/lang/String;
    .registers 3

    .line 1436
    iget v0, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    iget-object v1, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_9

    .line 1437
    const/4 v0, 0x0

    return-object v0

    .line 1439
    :cond_9
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    iget v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    aget-object v0, v0, v1

    .line 1440
    .local v0, "arg":Ljava/lang/String;
    iget v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    .line 1441
    return-object v0
.end method

.method private nextOption()Ljava/lang/String;
    .registers 7

    .line 1367
    iget v0, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    iget-object v1, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_9

    .line 1368
    return-object v2

    .line 1370
    :cond_9
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    iget v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    aget-object v0, v0, v1

    .line 1371
    .local v0, "arg":Ljava/lang/String;
    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    .line 1372
    return-object v2

    .line 1374
    :cond_18
    iget v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    .line 1375
    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 1376
    return-object v2

    .line 1378
    :cond_27
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v3, :cond_4b

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x2d

    if-eq v1, v4, :cond_4b

    .line 1379
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x2

    if-le v1, v3, :cond_48

    .line 1380
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/commands/monkey/Monkey;->mCurArgData:Ljava/lang/String;

    .line 1381
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1383
    :cond_48
    iput-object v2, p0, Lcom/android/commands/monkey/Monkey;->mCurArgData:Ljava/lang/String;

    .line 1384
    return-object v0

    .line 1387
    :cond_4b
    iput-object v2, p0, Lcom/android/commands/monkey/Monkey;->mCurArgData:Ljava/lang/String;

    .line 1388
    sget-object v1, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "arg=\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\" mCurArgData=\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/android/commands/monkey/Monkey;->mCurArgData:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\" mNextArg="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " argwas=\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    iget v5, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    sub-int/2addr v5, v3

    aget-object v3, v4, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" nextarg=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    iget v4, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1391
    return-object v0
.end method

.method private nextOptionData()Ljava/lang/String;
    .registers 5

    .line 1400
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mCurArgData:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 1401
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mCurArgData:Ljava/lang/String;

    return-object v0

    .line 1403
    :cond_7
    iget v0, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    iget-object v1, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_10

    .line 1404
    const/4 v0, 0x0

    return-object v0

    .line 1406
    :cond_10
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    iget v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    aget-object v0, v0, v1

    .line 1407
    .local v0, "data":Ljava/lang/String;
    sget-object v1, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "data=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1408
    iget v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    .line 1409
    return-object v0
.end method

.method private nextOptionLong(Ljava/lang/String;)J
    .registers 6
    .param p1, "opt"    # Ljava/lang/String;

    .line 1422
    :try_start_0
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_8} :catch_a

    .line 1426
    .local v0, "result":J
    nop

    .line 1427
    return-wide v0

    .line 1423
    .end local v0    # "result":J
    :catch_a
    move-exception v0

    .line 1424
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v1, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "** Error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is not a number"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1425
    throw v0
.end method

.method private processOptions()Z
    .registers 9

    .line 797
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_b

    .line 798
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->showUsage()V

    .line 799
    return v1

    .line 804
    :cond_b
    :try_start_b
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 805
    .local v0, "validPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_10
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOption()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "opt":Ljava/lang/String;
    if-eqz v3, :cond_2e9

    .line 806
    const-string v3, "-s"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 807
    const-string v3, "Seed"

    invoke-direct {p0, v3}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/commands/monkey/Monkey;->mSeed:J

    goto :goto_10

    .line 808
    :cond_28
    const-string v3, "-p"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 809
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 810
    :cond_38
    const-string v3, "-c"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4a

    .line 811
    iget-object v3, p0, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 812
    :cond_4a
    const-string v3, "-v"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_58

    .line 813
    iget v3, p0, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    goto :goto_10

    .line 814
    :cond_58
    const-string v3, "--ignore-crashes"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_63

    .line 815
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreCrashes:Z

    goto :goto_10

    .line 816
    :cond_63
    const-string v3, "--ignore-timeouts"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 817
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreTimeouts:Z

    goto :goto_10

    .line 818
    :cond_6e
    const-string v3, "--ignore-security-exceptions"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_79

    .line 819
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreSecurityExceptions:Z

    goto :goto_10

    .line 820
    :cond_79
    const-string v3, "--monitor-native-crashes"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_84

    .line 821
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mMonitorNativeCrashes:Z

    goto :goto_10

    .line 822
    :cond_84
    const-string v3, "--ignore-native-crashes"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8f

    .line 823
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreNativeCrashes:Z

    goto :goto_10

    .line 824
    :cond_8f
    const-string v3, "--kill-process-after-error"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9b

    .line 825
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mKillProcessAfterError:Z

    goto/16 :goto_10

    .line 826
    :cond_9b
    const-string v3, "--hprof"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a7

    .line 827
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mGenerateHprof:Z

    goto/16 :goto_10

    .line 828
    :cond_a7
    const-string v3, "--match-description"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b7

    .line 829
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mMatchDescription:Ljava/lang/String;

    goto/16 :goto_10

    .line 830
    :cond_b7
    const-string v3, "--pct-touch"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ce

    .line 831
    const/4 v3, 0x0

    .line 832
    .local v3, "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "touch events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 833
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_ce
    const-string v3, "--pct-motion"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e5

    .line 834
    const/4 v3, 0x1

    .line 835
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "motion events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 836
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_e5
    const-string v3, "--pct-trackball"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_fc

    .line 837
    const/4 v3, 0x3

    .line 838
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "trackball events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 839
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_fc
    const-string v3, "--pct-rotation"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_113

    .line 840
    const/4 v3, 0x4

    .line 841
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "screen rotation events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 842
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_113
    const-string v3, "--pct-syskeys"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12b

    .line 843
    const/16 v3, 0x8

    .line 844
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "system (key) operations percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 845
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_12b
    const-string v3, "--pct-nav"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_142

    .line 846
    const/4 v3, 0x6

    .line 847
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "nav events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 848
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_142
    const-string v3, "--pct-majornav"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_159

    .line 849
    const/4 v3, 0x7

    .line 850
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "major nav events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 851
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_159
    const-string v3, "--pct-appswitch"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_171

    .line 852
    const/16 v3, 0x9

    .line 853
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "app switch events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 854
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_171
    const-string v3, "--pct-flip"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_189

    .line 855
    const/16 v3, 0xa

    .line 856
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "keyboard flip percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 857
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_189
    const-string v3, "--pct-anyevent"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a1

    .line 858
    const/16 v3, 0xb

    .line 859
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "any events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 860
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_1a1
    const-string v3, "--pct-pinchzoom"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b8

    .line 861
    const/4 v3, 0x2

    .line 862
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "pinch zoom events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 863
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_1b8
    const-string v3, "--pct-permission"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1cf

    .line 864
    const/4 v3, 0x5

    .line 865
    .restart local v3    # "i":I
    iget-object v5, p0, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const-string v6, "runtime permission toggle events percentage"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v6

    neg-long v6, v6

    long-to-float v6, v6

    aput v6, v5, v3

    .line 866
    .end local v3    # "i":I
    goto/16 :goto_10

    :cond_1cf
    const-string v3, "--pkg-blacklist-file"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1df

    .line 867
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mPkgBlacklistFile:Ljava/lang/String;

    goto/16 :goto_10

    .line 868
    :cond_1df
    const-string v3, "--pkg-whitelist-file"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1ef

    .line 869
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mPkgWhitelistFile:Ljava/lang/String;

    goto/16 :goto_10

    .line 870
    :cond_1ef
    const-string v3, "--throttle"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_201

    .line 871
    const-string v3, "delay (in milliseconds) to wait between events"

    invoke-direct {p0, v3}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/commands/monkey/Monkey;->mThrottle:J

    goto/16 :goto_10

    .line 872
    :cond_201
    const-string v3, "--randomize-throttle"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20d

    .line 873
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mRandomizeThrottle:Z

    goto/16 :goto_10

    .line 874
    :cond_20d
    const-string v3, "--wait-dbg"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_217

    goto/16 :goto_10

    .line 876
    :cond_217
    const-string v3, "--dbg-no-events"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_223

    .line 877
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mSendNoEvents:Z

    goto/16 :goto_10

    .line 878
    :cond_223
    const-string v3, "--port"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_236

    .line 879
    const-string v3, "Server port to listen on for commands"

    invoke-direct {p0, v3}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v5

    long-to-int v3, v5

    iput v3, p0, Lcom/android/commands/monkey/Monkey;->mServerPort:I

    goto/16 :goto_10

    .line 880
    :cond_236
    const-string v3, "--setup"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_246

    .line 881
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/commands/monkey/Monkey;->mSetupFileName:Ljava/lang/String;

    goto/16 :goto_10

    .line 882
    :cond_246
    const-string v3, "-f"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_259

    .line 883
    iget-object v3, p0, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextOptionData()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_10

    .line 884
    :cond_259
    const-string v3, "--profile-wait"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26b

    .line 885
    const-string v3, "Profile delay (in milliseconds) to wait between user action"

    invoke-direct {p0, v3}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/commands/monkey/Monkey;->mProfileWaitTime:J

    goto/16 :goto_10

    .line 887
    :cond_26b
    const-string v3, "--device-sleep-time"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27d

    .line 888
    const-string v3, "Device sleep time(in milliseconds)"

    invoke-direct {p0, v3}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/commands/monkey/Monkey;->mDeviceSleepTime:J

    goto/16 :goto_10

    .line 890
    :cond_27d
    const-string v3, "--randomize-script"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_289

    .line 891
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mRandomizeScript:Z

    goto/16 :goto_10

    .line 892
    :cond_289
    const-string v3, "--script-log"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_295

    .line 893
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mScriptLog:Z

    goto/16 :goto_10

    .line 894
    :cond_295
    const-string v3, "--bugreport"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a1

    .line 895
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mRequestBugreport:Z

    goto/16 :goto_10

    .line 896
    :cond_2a1
    const-string v3, "--periodic-bugreport"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b5

    .line 897
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mGetPeriodicBugreport:Z

    .line 898
    const-string v3, "Number of iterations"

    invoke-direct {p0, v3}, Lcom/android/commands/monkey/Monkey;->nextOptionLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/android/commands/monkey/Monkey;->mBugreportFrequency:J

    goto/16 :goto_10

    .line 899
    :cond_2b5
    const-string v3, "--permission-target-system"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c1

    .line 900
    iput-boolean v2, p0, Lcom/android/commands/monkey/Monkey;->mPermissionTargetSystem:Z

    goto/16 :goto_10

    .line 901
    :cond_2c1
    const-string v2, "-h"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2cd

    .line 902
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->showUsage()V

    .line 903
    return v1

    .line 905
    :cond_2cd
    sget-object v2, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "** Error: Unknown option: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 906
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->showUsage()V

    .line 907
    return v1

    .line 910
    :cond_2e9
    invoke-static {}, Lcom/android/commands/monkey/MonkeyUtils;->getPackageFilter()Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;->addValidPackages(Ljava/util/Set;)V
    :try_end_2f0
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_2f0} :catch_332

    .line 915
    .end local v0    # "validPackages":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v4    # "opt":Ljava/lang/String;
    nop

    .line 919
    iget v0, p0, Lcom/android/commands/monkey/Monkey;->mServerPort:I

    const/4 v3, -0x1

    if-ne v0, v3, :cond_331

    .line 920
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->nextArg()Ljava/lang/String;

    move-result-object v0

    .line 921
    .local v0, "countStr":Ljava/lang/String;
    if-nez v0, :cond_307

    .line 922
    sget-object v2, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v3, "** Error: Count not specified"

    invoke-virtual {v2, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 923
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->showUsage()V

    .line 924
    return v1

    .line 928
    :cond_307
    :try_start_307
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/android/commands/monkey/Monkey;->mCount:I
    :try_end_30d
    .catch Ljava/lang/NumberFormatException; {:try_start_307 .. :try_end_30d} :catch_30e

    .line 933
    goto :goto_331

    .line 929
    :catch_30e
    move-exception v2

    .line 930
    .local v2, "e":Ljava/lang/NumberFormatException;
    sget-object v3, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "** Error: Count is not a number: \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 931
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->showUsage()V

    .line 932
    return v1

    .line 936
    .end local v0    # "countStr":Ljava/lang/String;
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_331
    :goto_331
    return v2

    .line 911
    :catch_332
    move-exception v0

    .line 912
    .local v0, "ex":Ljava/lang/RuntimeException;
    sget-object v2, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "** Error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 913
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->showUsage()V

    .line 914
    return v1
.end method

.method private reportAnrTraces()V
    .registers 11

    .line 436
    const-wide/16 v0, 0x1388

    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_5} :catch_6

    .line 438
    goto :goto_7

    .line 437
    :catch_6
    move-exception v0

    .line 442
    :goto_7
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/anr/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 443
    .local v0, "recentTraces":[Ljava/io/File;
    if-eqz v0, :cond_48

    .line 444
    const/4 v1, 0x0

    .line 445
    .local v1, "mostRecent":Ljava/io/File;
    const-wide/16 v2, 0x0

    .line 446
    .local v2, "mostRecentMtime":J
    array-length v4, v0

    const/4 v5, 0x0

    :goto_19
    if-ge v5, v4, :cond_2a

    aget-object v6, v0, v5

    .line 447
    .local v6, "trace":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    .line 448
    .local v7, "mtime":J
    cmp-long v9, v7, v2

    if-lez v9, :cond_27

    .line 449
    move-wide v2, v7

    .line 450
    move-object v1, v6

    .line 446
    .end local v6    # "trace":Ljava/io/File;
    .end local v7    # "mtime":J
    :cond_27
    add-int/lit8 v5, v5, 0x1

    goto :goto_19

    .line 454
    :cond_2a
    if-eqz v1, :cond_48

    .line 455
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cat "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "anr traces"

    invoke-direct {p0, v5, v4}, Lcom/android/commands/monkey/Monkey;->commandLineReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    .end local v1    # "mostRecent":Ljava/io/File;
    .end local v2    # "mostRecentMtime":J
    :cond_48
    return-void
.end method

.method private reportDumpsysMemInfo()V
    .registers 3

    .line 468
    const-string v0, "meminfo"

    const-string v1, "dumpsys meminfo"

    invoke-direct {p0, v0, v1}, Lcom/android/commands/monkey/Monkey;->commandLineReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    return-void
.end method

.method private reportProcRank()V
    .registers 2

    .line 427
    const-string v0, "procrank"

    invoke-direct {p0, v0, v0}, Lcom/android/commands/monkey/Monkey;->commandLineReport(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    return-void
.end method

.method private run([Ljava/lang/String;)I
    .registers 20
    .param p1, "args"    # [Ljava/lang/String;

    .line 578
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    array-length v0, v2

    const/4 v3, 0x0

    move v4, v3

    :goto_7
    if-ge v4, v0, :cond_19

    aget-object v5, v2, v4

    .line 579
    .local v5, "s":Ljava/lang/String;
    const-string v6, "--wait-dbg"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16

    .line 580
    invoke-static {}, Landroid/os/Debug;->waitForDebugger()V

    .line 578
    .end local v5    # "s":Ljava/lang/String;
    :cond_16
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 585
    :cond_19
    iput v3, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    .line 586
    const/16 v0, 0x3e8

    iput v0, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    .line 587
    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lcom/android/commands/monkey/Monkey;->mSeed:J

    .line 588
    iput-wide v4, v1, Lcom/android/commands/monkey/Monkey;->mThrottle:J

    .line 591
    iput-object v2, v1, Lcom/android/commands/monkey/Monkey;->mArgs:[Ljava/lang/String;

    .line 592
    array-length v0, v2

    move v6, v3

    :goto_29
    if-ge v6, v0, :cond_4e

    aget-object v7, v2, v6

    .line 593
    .local v7, "a":Ljava/lang/String;
    sget-object v8, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " arg: \""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 592
    .end local v7    # "a":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_29

    .line 595
    :cond_4e
    iput v3, v1, Lcom/android/commands/monkey/Monkey;->mNextArg:I

    .line 598
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_51
    const/16 v6, 0xc

    if-ge v0, v6, :cond_5e

    .line 599
    iget-object v6, v1, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    const/high16 v7, 0x3f800000    # 1.0f

    aput v7, v6, v0

    .line 598
    add-int/lit8 v0, v0, 0x1

    goto :goto_51

    .line 602
    .end local v0    # "i":I
    :cond_5e
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->processOptions()Z

    move-result v0

    const/4 v7, -0x1

    if-nez v0, :cond_66

    .line 603
    return v7

    .line 606
    :cond_66
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->loadPackageLists()Z

    move-result v0

    if-nez v0, :cond_6d

    .line 607
    return v7

    .line 611
    :cond_6d
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_83

    .line 612
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    const-string v8, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 613
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    const-string v8, "android.intent.category.MONKEY"

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 616
    :cond_83
    iget-wide v8, v1, Lcom/android/commands/monkey/Monkey;->mSeed:J

    cmp-long v0, v8, v4

    if-nez v0, :cond_95

    .line 617
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static/range {p0 .. p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    int-to-long v8, v0

    add-long/2addr v4, v8

    iput-wide v4, v1, Lcom/android/commands/monkey/Monkey;->mSeed:J

    .line 620
    :cond_95
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    if-lez v0, :cond_f9

    .line 621
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ":Monkey: seed="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v8, v1, Lcom/android/commands/monkey/Monkey;->mSeed:J

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " count="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 622
    invoke-static {}, Lcom/android/commands/monkey/MonkeyUtils;->getPackageFilter()Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/commands/monkey/MonkeyUtils$PackageFilter;->dump()V

    .line 623
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_f9

    .line 624
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mMainCategories:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 625
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_d4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f9

    .line 626
    sget-object v4, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ":IncludeCategory: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    goto :goto_d4

    .line 631
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_f9
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->checkInternalConfiguration()Z

    move-result v0

    if-nez v0, :cond_101

    .line 632
    const/4 v0, -0x2

    return v0

    .line 635
    :cond_101
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->getSystemInterfaces()Z

    move-result v0

    if-nez v0, :cond_109

    .line 636
    const/4 v0, -0x3

    return v0

    .line 639
    :cond_109
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->getMainApps()Z

    move-result v0

    if-nez v0, :cond_111

    .line 640
    const/4 v0, -0x4

    return v0

    .line 643
    :cond_111
    new-instance v0, Ljava/util/Random;

    iget-wide v4, v1, Lcom/android/commands/monkey/Monkey;->mSeed:J

    invoke-direct {v0, v4, v5}, Ljava/util/Random;-><init>(J)V

    iput-object v0, v1, Lcom/android/commands/monkey/Monkey;->mRandom:Ljava/util/Random;

    .line 645
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    const/4 v5, 0x1

    if-eqz v0, :cond_14f

    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v5, :cond_14f

    .line 647
    new-instance v0, Lcom/android/commands/monkey/MonkeySourceScript;

    iget-object v9, v1, Lcom/android/commands/monkey/Monkey;->mRandom:Ljava/util/Random;

    iget-object v6, v1, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Ljava/lang/String;

    iget-wide v11, v1, Lcom/android/commands/monkey/Monkey;->mThrottle:J

    iget-boolean v13, v1, Lcom/android/commands/monkey/Monkey;->mRandomizeThrottle:Z

    iget-wide v14, v1, Lcom/android/commands/monkey/Monkey;->mProfileWaitTime:J

    iget-wide v6, v1, Lcom/android/commands/monkey/Monkey;->mDeviceSleepTime:J

    move-object v8, v0

    move-wide/from16 v16, v6

    invoke-direct/range {v8 .. v17}, Lcom/android/commands/monkey/MonkeySourceScript;-><init>(Ljava/util/Random;Ljava/lang/String;JZJJ)V

    iput-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    .line 649
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    iget v6, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    invoke-interface {v0, v6}, Lcom/android/commands/monkey/MonkeyEventSource;->setVerbose(I)V

    .line 651
    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mCountEvents:Z

    goto/16 :goto_21b

    .line 652
    :cond_14f
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    if-eqz v0, :cond_1a4

    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v5, :cond_1a4

    .line 653
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mSetupFileName:Ljava/lang/String;

    if-eqz v0, :cond_180

    .line 654
    new-instance v0, Lcom/android/commands/monkey/MonkeySourceRandomScript;

    iget-object v7, v1, Lcom/android/commands/monkey/Monkey;->mSetupFileName:Ljava/lang/String;

    iget-object v8, v1, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    iget-wide v9, v1, Lcom/android/commands/monkey/Monkey;->mThrottle:J

    iget-boolean v11, v1, Lcom/android/commands/monkey/Monkey;->mRandomizeThrottle:Z

    iget-object v12, v1, Lcom/android/commands/monkey/Monkey;->mRandom:Ljava/util/Random;

    iget-wide v13, v1, Lcom/android/commands/monkey/Monkey;->mProfileWaitTime:J

    iget-wide v3, v1, Lcom/android/commands/monkey/Monkey;->mDeviceSleepTime:J

    iget-boolean v15, v1, Lcom/android/commands/monkey/Monkey;->mRandomizeScript:Z

    move-object v6, v0

    move/from16 v17, v15

    move-wide v15, v3

    invoke-direct/range {v6 .. v17}, Lcom/android/commands/monkey/MonkeySourceRandomScript;-><init>(Ljava/lang/String;Ljava/util/ArrayList;JZLjava/util/Random;JJZ)V

    iput-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    .line 657
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    add-int/2addr v0, v5

    iput v0, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    goto :goto_198

    .line 659
    :cond_180
    new-instance v0, Lcom/android/commands/monkey/MonkeySourceRandomScript;

    iget-object v7, v1, Lcom/android/commands/monkey/Monkey;->mScriptFileNames:Ljava/util/ArrayList;

    iget-wide v8, v1, Lcom/android/commands/monkey/Monkey;->mThrottle:J

    iget-boolean v10, v1, Lcom/android/commands/monkey/Monkey;->mRandomizeThrottle:Z

    iget-object v11, v1, Lcom/android/commands/monkey/Monkey;->mRandom:Ljava/util/Random;

    iget-wide v12, v1, Lcom/android/commands/monkey/Monkey;->mProfileWaitTime:J

    iget-wide v14, v1, Lcom/android/commands/monkey/Monkey;->mDeviceSleepTime:J

    iget-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mRandomizeScript:Z

    move-object v6, v0

    move/from16 v16, v3

    invoke-direct/range {v6 .. v16}, Lcom/android/commands/monkey/MonkeySourceRandomScript;-><init>(Ljava/util/ArrayList;JZLjava/util/Random;JJZ)V

    iput-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    .line 663
    :goto_198
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    iget v3, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    invoke-interface {v0, v3}, Lcom/android/commands/monkey/MonkeyEventSource;->setVerbose(I)V

    .line 664
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mCountEvents:Z

    goto/16 :goto_21b

    .line 665
    :cond_1a4
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mServerPort:I

    if-eq v0, v7, :cond_1c2

    .line 667
    :try_start_1a8
    new-instance v0, Lcom/android/commands/monkey/MonkeySourceNetwork;

    iget v3, v1, Lcom/android/commands/monkey/Monkey;->mServerPort:I

    invoke-direct {v0, v3}, Lcom/android/commands/monkey/MonkeySourceNetwork;-><init>(I)V

    iput-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;
    :try_end_1b1
    .catch Ljava/io/IOException; {:try_start_1a8 .. :try_end_1b1} :catch_1b8

    .line 671
    nop

    .line 672
    const v0, 0x7fffffff

    iput v0, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    goto :goto_21b

    .line 668
    :catch_1b8
    move-exception v0

    .line 669
    .local v0, "e":Ljava/io/IOException;
    sget-object v3, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v4, "Error binding to network socket."

    invoke-virtual {v3, v4}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 670
    const/4 v3, -0x5

    return v3

    .line 675
    .end local v0    # "e":Ljava/io/IOException;
    :cond_1c2
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    const/4 v3, 0x2

    if-lt v0, v3, :cond_1e1

    .line 676
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "// Seeded: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v7, v1, Lcom/android/commands/monkey/Monkey;->mSeed:J

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 678
    :cond_1e1
    new-instance v0, Lcom/android/commands/monkey/MonkeySourceRandom;

    iget-object v8, v1, Lcom/android/commands/monkey/Monkey;->mRandom:Ljava/util/Random;

    iget-object v9, v1, Lcom/android/commands/monkey/Monkey;->mMainApps:Ljava/util/HashMap;

    iget-wide v10, v1, Lcom/android/commands/monkey/Monkey;->mThrottle:J

    iget-boolean v12, v1, Lcom/android/commands/monkey/Monkey;->mRandomizeThrottle:Z

    iget-boolean v13, v1, Lcom/android/commands/monkey/Monkey;->mPermissionTargetSystem:Z

    move-object v7, v0

    invoke-direct/range {v7 .. v13}, Lcom/android/commands/monkey/MonkeySourceRandom;-><init>(Ljava/util/Random;Ljava/util/HashMap;JZZ)V

    iput-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    .line 680
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    iget v3, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    invoke-interface {v0, v3}, Lcom/android/commands/monkey/MonkeyEventSource;->setVerbose(I)V

    .line 682
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1fb
    if-ge v0, v6, :cond_214

    .line 683
    iget-object v3, v1, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    aget v3, v3, v0

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_211

    .line 684
    iget-object v3, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    check-cast v3, Lcom/android/commands/monkey/MonkeySourceRandom;

    iget-object v4, v1, Lcom/android/commands/monkey/Monkey;->mFactors:[F

    aget v4, v4, v0

    invoke-virtual {v3, v0, v4}, Lcom/android/commands/monkey/MonkeySourceRandom;->setFactors(IF)V

    .line 682
    :cond_211
    add-int/lit8 v0, v0, 0x1

    goto :goto_1fb

    .line 689
    .end local v0    # "i":I
    :cond_214
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    check-cast v0, Lcom/android/commands/monkey/MonkeySourceRandom;

    invoke-virtual {v0}, Lcom/android/commands/monkey/MonkeySourceRandom;->generateActivity()V

    .line 693
    :goto_21b
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    invoke-interface {v0}, Lcom/android/commands/monkey/MonkeyEventSource;->validate()Z

    move-result v0

    if-nez v0, :cond_225

    .line 694
    const/4 v3, -0x5

    return v3

    .line 699
    :cond_225
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mGenerateHprof:Z

    if-eqz v0, :cond_22c

    .line 700
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->signalPersistentProcesses()V

    .line 703
    :cond_22c
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mNetworkMonitor:Lcom/android/commands/monkey/MonkeyNetworkMonitor;

    invoke-virtual {v0}, Lcom/android/commands/monkey/MonkeyNetworkMonitor;->start()V

    .line 704
    const/4 v3, 0x0

    .line 706
    .local v3, "crashedAtCycle":I
    :try_start_232
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->runMonkeyCycles()I

    move-result v0
    :try_end_236
    .catchall {:try_start_232 .. :try_end_236} :catchall_39e

    move v4, v0

    .line 710
    .end local v3    # "crashedAtCycle":I
    .local v4, "crashedAtCycle":I
    new-instance v0, Lcom/android/commands/monkey/MonkeyRotationEvent;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3}, Lcom/android/commands/monkey/MonkeyRotationEvent;-><init>(IZ)V

    iget-object v3, v1, Lcom/android/commands/monkey/Monkey;->mWm:Landroid/view/IWindowManager;

    iget-object v6, v1, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    iget v7, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    invoke-virtual {v0, v3, v6, v7}, Lcom/android/commands/monkey/MonkeyRotationEvent;->injectEvent(Landroid/view/IWindowManager;Landroid/app/IActivityManager;I)I

    .line 712
    nop

    .line 713
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mNetworkMonitor:Lcom/android/commands/monkey/MonkeyNetworkMonitor;

    invoke-virtual {v0}, Lcom/android/commands/monkey/MonkeyNetworkMonitor;->stop()V

    .line 715
    monitor-enter p0

    .line 716
    :try_start_24d
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mRequestAnrTraces:Z

    if-eqz v0, :cond_257

    .line 717
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->reportAnrTraces()V

    .line 718
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mRequestAnrTraces:Z

    .line 720
    :cond_257
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mRequestAnrBugreport:Z

    if-eqz v0, :cond_283

    .line 721
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v3, "Print the anr report"

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 722
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "anr_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v1, Lcom/android/commands/monkey/Monkey;->mReportProcessName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 723
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mRequestAnrBugreport:Z

    .line 725
    :cond_283
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mRequestWatchdogBugreport:Z

    if-eqz v0, :cond_296

    .line 726
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v3, "Print the watchdog report"

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 727
    const-string v0, "anr_watchdog_"

    invoke-direct {v1, v0}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 728
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mRequestWatchdogBugreport:Z

    .line 730
    :cond_296
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mRequestAppCrashBugreport:Z

    if-eqz v0, :cond_2bb

    .line 731
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "app_crash"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v1, Lcom/android/commands/monkey/Monkey;->mReportProcessName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 732
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mRequestAppCrashBugreport:Z

    .line 734
    :cond_2bb
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mRequestDumpsysMemInfo:Z

    if-eqz v0, :cond_2c5

    .line 735
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->reportDumpsysMemInfo()V

    .line 736
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mRequestDumpsysMemInfo:Z

    .line 738
    :cond_2c5
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mRequestPeriodicBugreport:Z

    if-eqz v0, :cond_2d1

    .line 739
    const-string v0, "Bugreport_"

    invoke-direct {v1, v0}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 740
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mRequestPeriodicBugreport:Z

    .line 742
    :cond_2d1
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mWatchdogWaiting:Z

    if-eqz v0, :cond_2db

    .line 743
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/commands/monkey/Monkey;->mWatchdogWaiting:Z

    .line 744
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->notifyAll()V

    .line 746
    :cond_2db
    monitor-exit p0
    :try_end_2dc
    .catchall {:try_start_24d .. :try_end_2dc} :catchall_39b

    .line 748
    iget-boolean v0, v1, Lcom/android/commands/monkey/Monkey;->mGenerateHprof:Z

    if-eqz v0, :cond_2ee

    .line 749
    invoke-direct/range {p0 .. p0}, Lcom/android/commands/monkey/Monkey;->signalPersistentProcesses()V

    .line 750
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    if-lez v0, :cond_2ee

    .line 751
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v3, "// Generated profiling reports in /data/misc"

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 756
    :cond_2ee
    :try_start_2ee
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    const/4 v3, 0x0

    invoke-interface {v0, v3, v5}, Landroid/app/IActivityManager;->setActivityController(Landroid/app/IActivityController;Z)V

    .line 757
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mNetworkMonitor:Lcom/android/commands/monkey/MonkeyNetworkMonitor;

    iget-object v3, v1, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/MonkeyNetworkMonitor;->unregister(Landroid/app/IActivityManager;)V
    :try_end_2fb
    .catch Landroid/os/RemoteException; {:try_start_2ee .. :try_end_2fb} :catch_2fc

    .line 764
    goto :goto_305

    .line 758
    :catch_2fc
    move-exception v0

    .line 761
    .local v0, "e":Landroid/os/RemoteException;
    iget v3, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    if-lt v4, v3, :cond_305

    .line 762
    iget v3, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    add-int/lit8 v4, v3, -0x1

    .line 767
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_305
    :goto_305
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    if-lez v0, :cond_353

    .line 768
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ":Dropped: keys="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v1, Lcom/android/commands/monkey/Monkey;->mDroppedKeyEvents:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " pointers="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v1, Lcom/android/commands/monkey/Monkey;->mDroppedPointerEvents:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " trackballs="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v1, Lcom/android/commands/monkey/Monkey;->mDroppedTrackballEvents:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " flips="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v1, Lcom/android/commands/monkey/Monkey;->mDroppedFlipEvents:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " rotations="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v1, Lcom/android/commands/monkey/Monkey;->mDroppedRotationEvents:J

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 776
    :cond_353
    iget-object v0, v1, Lcom/android/commands/monkey/Monkey;->mNetworkMonitor:Lcom/android/commands/monkey/MonkeyNetworkMonitor;

    invoke-virtual {v0}, Lcom/android/commands/monkey/MonkeyNetworkMonitor;->dump()V

    .line 778
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    sub-int/2addr v0, v5

    if-ge v4, v0, :cond_38e

    .line 779
    sget-object v0, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "** System appears to have crashed at event "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " of "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, v1, Lcom/android/commands/monkey/Monkey;->mCount:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " using seed "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v5, v1, Lcom/android/commands/monkey/Monkey;->mSeed:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 781
    return v4

    .line 783
    :cond_38e
    iget v0, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    if-lez v0, :cond_399

    .line 784
    sget-object v0, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v3, "// Monkey finished"

    invoke-virtual {v0, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 786
    :cond_399
    const/4 v3, 0x0

    return v3

    .line 746
    :catchall_39b
    move-exception v0

    :try_start_39c
    monitor-exit p0
    :try_end_39d
    .catchall {:try_start_39c .. :try_end_39d} :catchall_39b

    throw v0

    .line 710
    .end local v4    # "crashedAtCycle":I
    .restart local v3    # "crashedAtCycle":I
    :catchall_39e
    move-exception v0

    move-object v4, v0

    new-instance v0, Lcom/android/commands/monkey/MonkeyRotationEvent;

    const/4 v5, 0x0

    invoke-direct {v0, v5, v5}, Lcom/android/commands/monkey/MonkeyRotationEvent;-><init>(IZ)V

    iget-object v5, v1, Lcom/android/commands/monkey/Monkey;->mWm:Landroid/view/IWindowManager;

    iget-object v6, v1, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    iget v7, v1, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    invoke-virtual {v0, v5, v6, v7}, Lcom/android/commands/monkey/MonkeyRotationEvent;->injectEvent(Landroid/view/IWindowManager;Landroid/app/IActivityManager;I)I

    .line 712
    throw v4
.end method

.method private runMonkeyCycles()I
    .registers 14

    .line 1112
    const/4 v0, 0x0

    .line 1113
    .local v0, "eventCounter":I
    const/4 v1, 0x0

    .line 1115
    .local v1, "cycleCounter":I
    const/4 v2, 0x0

    .line 1116
    .local v2, "shouldReportAnrTraces":Z
    const/4 v3, 0x0

    .line 1117
    .local v3, "shouldReportDumpsysMemInfo":Z
    const/4 v4, 0x0

    .line 1118
    .local v4, "shouldAbort":Z
    const/4 v5, 0x0

    .line 1122
    .local v5, "systemCrashed":Z
    :goto_6
    if-nez v5, :cond_1ea

    :try_start_8
    iget v6, p0, Lcom/android/commands/monkey/Monkey;->mCount:I

    if-ge v1, v6, :cond_1ea

    .line 1123
    monitor-enter p0
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_d} :catch_1e3

    .line 1124
    :try_start_d
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestProcRank:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_17

    .line 1125
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->reportProcRank()V

    .line 1126
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestProcRank:Z

    .line 1128
    :cond_17
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrTraces:Z

    if-eqz v6, :cond_1e

    .line 1129
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrTraces:Z

    .line 1130
    const/4 v2, 0x1

    .line 1132
    :cond_1e
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrBugreport:Z

    if-eqz v6, :cond_42

    .line 1133
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "anr_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/android/commands/monkey/Monkey;->mReportProcessName:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 1134
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestAnrBugreport:Z

    .line 1136
    :cond_42
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestWatchdogBugreport:Z

    if-eqz v6, :cond_54

    .line 1137
    sget-object v6, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v8, "Print the watchdog report"

    invoke-virtual {v6, v8}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1138
    const-string v6, "anr_watchdog_"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 1139
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestWatchdogBugreport:Z

    .line 1141
    :cond_54
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestAppCrashBugreport:Z

    if-eqz v6, :cond_78

    .line 1142
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "app_crash"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/android/commands/monkey/Monkey;->mReportProcessName:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "_"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 1143
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestAppCrashBugreport:Z

    .line 1145
    :cond_78
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestPeriodicBugreport:Z

    if-eqz v6, :cond_83

    .line 1146
    const-string v6, "Bugreport_"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 1147
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestPeriodicBugreport:Z

    .line 1149
    :cond_83
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestDumpsysMemInfo:Z

    if-eqz v6, :cond_8a

    .line 1150
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mRequestDumpsysMemInfo:Z

    .line 1151
    const/4 v3, 0x1

    .line 1153
    :cond_8a
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mMonitorNativeCrashes:Z

    const/4 v8, 0x1

    if-eqz v6, :cond_b9

    .line 1156
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->checkNativeCrashes()Z

    move-result v6

    if-eqz v6, :cond_b9

    if-lez v0, :cond_b9

    .line 1157
    sget-object v6, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v9, "** New native crash detected."

    invoke-virtual {v6, v9}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1158
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mRequestBugreport:Z

    if-eqz v6, :cond_a7

    .line 1159
    const-string v6, "native_crash_"

    invoke-direct {p0, v6}, Lcom/android/commands/monkey/Monkey;->getBugreport(Ljava/lang/String;)V

    .line 1161
    :cond_a7
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mAbort:Z

    if-nez v6, :cond_b6

    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreNativeCrashes:Z

    if-eqz v6, :cond_b6

    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mKillProcessAfterError:Z

    if-eqz v6, :cond_b4

    goto :goto_b6

    :cond_b4
    move v6, v7

    goto :goto_b7

    :cond_b6
    :goto_b6
    move v6, v8

    :goto_b7
    iput-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mAbort:Z

    .line 1164
    :cond_b9
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mAbort:Z

    if-eqz v6, :cond_be

    .line 1165
    const/4 v4, 0x1

    .line 1167
    :cond_be
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mWatchdogWaiting:Z

    if-eqz v6, :cond_c7

    .line 1168
    iput-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mWatchdogWaiting:Z

    .line 1169
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1171
    :cond_c7
    monitor-exit p0
    :try_end_c8
    .catchall {:try_start_d .. :try_end_c8} :catchall_1e0

    .line 1175
    if-eqz v2, :cond_ce

    .line 1176
    const/4 v2, 0x0

    .line 1177
    :try_start_cb
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->reportAnrTraces()V

    .line 1180
    :cond_ce
    if-eqz v3, :cond_d4

    .line 1181
    const/4 v3, 0x0

    .line 1182
    invoke-direct {p0}, Lcom/android/commands/monkey/Monkey;->reportDumpsysMemInfo()V

    .line 1185
    :cond_d4
    if-eqz v4, :cond_f7

    .line 1186
    const/4 v4, 0x0

    .line 1187
    sget-object v6, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v7, "** Monkey aborted due to error."

    invoke-virtual {v6, v7}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1188
    sget-object v6, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Events injected: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1189
    return v0

    .line 1195
    :cond_f7
    iget-boolean v6, p0, Lcom/android/commands/monkey/Monkey;->mSendNoEvents:Z

    if-eqz v6, :cond_101

    .line 1196
    add-int/lit8 v0, v0, 0x1

    .line 1197
    add-int/lit8 v1, v1, 0x1

    .line 1198
    goto/16 :goto_6

    .line 1201
    :cond_101
    iget v6, p0, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    if-lez v6, :cond_157

    rem-int/lit8 v6, v0, 0x64

    if-nez v6, :cond_157

    if-eqz v0, :cond_157

    .line 1202
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/android/commands/monkey/MonkeyUtils;->toCalendarTime(J)Ljava/lang/String;

    move-result-object v6

    .line 1203
    .local v6, "calendarTime":Ljava/lang/String;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 1204
    .local v9, "systemUpTime":J
    sget-object v7, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "    //[calendar_time:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " system_uptime:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "]"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1206
    sget-object v7, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "    // Sending event #"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1209
    .end local v6    # "calendarTime":Ljava/lang/String;
    .end local v9    # "systemUpTime":J
    :cond_157
    iget-object v6, p0, Lcom/android/commands/monkey/Monkey;->mEventSource:Lcom/android/commands/monkey/MonkeyEventSource;

    invoke-interface {v6}, Lcom/android/commands/monkey/MonkeyEventSource;->getNextEvent()Lcom/android/commands/monkey/MonkeyEvent;

    move-result-object v6

    .line 1210
    .local v6, "ev":Lcom/android/commands/monkey/MonkeyEvent;
    if-eqz v6, :cond_1c5

    .line 1211
    iget-object v7, p0, Lcom/android/commands/monkey/Monkey;->mWm:Landroid/view/IWindowManager;

    iget-object v9, p0, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    iget v10, p0, Lcom/android/commands/monkey/Monkey;->mVerbose:I

    invoke-virtual {v6, v7, v9, v10}, Lcom/android/commands/monkey/MonkeyEvent;->injectEvent(Landroid/view/IWindowManager;Landroid/app/IActivityManager;I)I

    move-result v7

    .line 1212
    .local v7, "injectCode":I
    if-nez v7, :cond_19c

    .line 1213
    sget-object v8, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v9, "    // Injection Failed"

    invoke-virtual {v8, v9}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1214
    instance-of v8, v6, Lcom/android/commands/monkey/MonkeyKeyEvent;

    const-wide/16 v9, 0x1

    if-eqz v8, :cond_17e

    .line 1215
    iget-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedKeyEvents:J

    add-long/2addr v11, v9

    iput-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedKeyEvents:J

    goto :goto_1b8

    .line 1216
    :cond_17e
    instance-of v8, v6, Lcom/android/commands/monkey/MonkeyMotionEvent;

    if-eqz v8, :cond_188

    .line 1217
    iget-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedPointerEvents:J

    add-long/2addr v11, v9

    iput-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedPointerEvents:J

    goto :goto_1b8

    .line 1218
    :cond_188
    instance-of v8, v6, Lcom/android/commands/monkey/MonkeyFlipEvent;

    if-eqz v8, :cond_192

    .line 1219
    iget-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedFlipEvents:J

    add-long/2addr v11, v9

    iput-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedFlipEvents:J

    goto :goto_1b8

    .line 1220
    :cond_192
    instance-of v8, v6, Lcom/android/commands/monkey/MonkeyRotationEvent;

    if-eqz v8, :cond_1b8

    .line 1221
    iget-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedRotationEvents:J

    add-long/2addr v11, v9

    iput-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mDroppedRotationEvents:J

    goto :goto_1b8

    .line 1223
    :cond_19c
    const/4 v9, -0x1

    if-ne v7, v9, :cond_1a8

    .line 1224
    const/4 v5, 0x1

    .line 1225
    sget-object v8, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v9, "** Error: RemoteException while injecting event."

    invoke-virtual {v8, v9}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    goto :goto_1b8

    .line 1226
    :cond_1a8
    const/4 v9, -0x2

    if-ne v7, v9, :cond_1b8

    .line 1227
    iget-boolean v9, p0, Lcom/android/commands/monkey/Monkey;->mIgnoreSecurityExceptions:Z

    xor-int/2addr v8, v9

    move v5, v8

    .line 1228
    if-eqz v5, :cond_1b8

    .line 1229
    sget-object v8, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v9, "** Error: SecurityException while injecting event."

    invoke-virtual {v8, v9}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1234
    :cond_1b8
    :goto_1b8
    instance-of v8, v6, Lcom/android/commands/monkey/MonkeyThrottleEvent;

    if-nez v8, :cond_1c4

    .line 1235
    add-int/lit8 v0, v0, 0x1

    .line 1236
    iget-boolean v8, p0, Lcom/android/commands/monkey/Monkey;->mCountEvents:Z

    if-eqz v8, :cond_1c4

    .line 1237
    add-int/lit8 v1, v1, 0x1

    .line 1240
    .end local v7    # "injectCode":I
    :cond_1c4
    goto :goto_1de

    .line 1241
    :cond_1c5
    iget-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mCountEvents:Z

    if-nez v7, :cond_1ea

    .line 1242
    add-int/lit8 v1, v1, 0x1

    .line 1243
    invoke-direct {p0, v1}, Lcom/android/commands/monkey/Monkey;->writeScriptLog(I)V

    .line 1245
    iget-boolean v7, p0, Lcom/android/commands/monkey/Monkey;->mGetPeriodicBugreport:Z

    if-eqz v7, :cond_1de

    .line 1246
    int-to-long v9, v1

    iget-wide v11, p0, Lcom/android/commands/monkey/Monkey;->mBugreportFrequency:J

    rem-long/2addr v9, v11

    const-wide/16 v11, 0x0

    cmp-long v7, v9, v11

    if-nez v7, :cond_1de

    .line 1247
    iput-boolean v8, p0, Lcom/android/commands/monkey/Monkey;->mRequestPeriodicBugreport:Z
    :try_end_1de
    .catch Ljava/lang/RuntimeException; {:try_start_cb .. :try_end_1de} :catch_1e3

    .line 1255
    .end local v6    # "ev":Lcom/android/commands/monkey/MonkeyEvent;
    :cond_1de
    :goto_1de
    goto/16 :goto_6

    .line 1171
    :catchall_1e0
    move-exception v6

    :try_start_1e1
    monitor-exit p0
    :try_end_1e2
    .catchall {:try_start_1e1 .. :try_end_1e2} :catchall_1e0

    .end local v0    # "eventCounter":I
    .end local v1    # "cycleCounter":I
    .end local v2    # "shouldReportAnrTraces":Z
    .end local v3    # "shouldReportDumpsysMemInfo":Z
    .end local v4    # "shouldAbort":Z
    .end local v5    # "systemCrashed":Z
    .end local p0    # "this":Lcom/android/commands/monkey/Monkey;
    :try_start_1e2
    throw v6
    :try_end_1e3
    .catch Ljava/lang/RuntimeException; {:try_start_1e2 .. :try_end_1e3} :catch_1e3

    .line 1256
    .restart local v0    # "eventCounter":I
    .restart local v1    # "cycleCounter":I
    .restart local v2    # "shouldReportAnrTraces":Z
    .restart local v3    # "shouldReportDumpsysMemInfo":Z
    .restart local v4    # "shouldAbort":Z
    .restart local v5    # "systemCrashed":Z
    .restart local p0    # "this":Lcom/android/commands/monkey/Monkey;
    :catch_1e3
    move-exception v6

    .line 1257
    .local v6, "e":Ljava/lang/RuntimeException;
    const-string v7, "** Error: A RuntimeException occurred:"

    invoke-static {v7, v6}, Lcom/android/commands/monkey/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1eb

    .line 1258
    .end local v6    # "e":Ljava/lang/RuntimeException;
    :cond_1ea
    nop

    .line 1259
    :goto_1eb
    sget-object v6, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Events injected: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1260
    return v0
.end method

.method private showUsage()V
    .registers 4

    .line 1448
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 1449
    .local v0, "usage":Ljava/lang/StringBuffer;
    const-string v1, "usage: monkey [-p ALLOWED_PACKAGE [-p ALLOWED_PACKAGE] ...]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1450
    const-string v1, "              [-c MAIN_CATEGORY [-c MAIN_CATEGORY] ...]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1451
    const-string v1, "              [--ignore-crashes] [--ignore-timeouts]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1452
    const-string v1, "              [--ignore-security-exceptions]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1453
    const-string v1, "              [--monitor-native-crashes] [--ignore-native-crashes]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1454
    const-string v1, "              [--kill-process-after-error] [--hprof]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1455
    const-string v1, "              [--match-description TEXT]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1456
    const-string v1, "              [--pct-touch PERCENT] [--pct-motion PERCENT]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1457
    const-string v1, "              [--pct-trackball PERCENT] [--pct-syskeys PERCENT]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1458
    const-string v1, "              [--pct-nav PERCENT] [--pct-majornav PERCENT]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1459
    const-string v1, "              [--pct-appswitch PERCENT] [--pct-flip PERCENT]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1460
    const-string v1, "              [--pct-anyevent PERCENT] [--pct-pinchzoom PERCENT]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1461
    const-string v1, "              [--pct-permission PERCENT]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1462
    const-string v1, "              [--pkg-blacklist-file PACKAGE_BLACKLIST_FILE]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1463
    const-string v1, "              [--pkg-whitelist-file PACKAGE_WHITELIST_FILE]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1464
    const-string v1, "              [--wait-dbg] [--dbg-no-events]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1465
    const-string v1, "              [--setup scriptfile] [-f scriptfile [-f scriptfile] ...]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1466
    const-string v1, "              [--port port]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1467
    const-string v1, "              [-s SEED] [-v [-v] ...]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1468
    const-string v1, "              [--throttle MILLISEC] [--randomize-throttle]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1469
    const-string v1, "              [--profile-wait MILLISEC]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1470
    const-string v1, "              [--device-sleep-time MILLISEC]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1471
    const-string v1, "              [--randomize-script]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1472
    const-string v1, "              [--script-log]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1473
    const-string v1, "              [--bugreport]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1474
    const-string v1, "              [--periodic-bugreport]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1475
    const-string v1, "              [--permission-target-system]\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1476
    const-string v1, "              COUNT\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1477
    sget-object v1, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1478
    return-void
.end method

.method private signalPersistentProcesses()V
    .registers 4

    .line 1269
    :try_start_0
    iget-object v0, p0, Lcom/android/commands/monkey/Monkey;->mAm:Landroid/app/IActivityManager;

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Landroid/app/IActivityManager;->signalPersistentProcesses(I)V

    .line 1271
    monitor-enter p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_14
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_8} :catch_12

    .line 1272
    const-wide/16 v0, 0x7d0

    :try_start_a
    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    .line 1273
    monitor-exit p0

    goto :goto_1c

    :catchall_f
    move-exception v0

    monitor-exit p0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_f

    .end local p0    # "this":Lcom/android/commands/monkey/Monkey;
    :try_start_11
    throw v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_12} :catch_14
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_12} :catch_12

    .line 1276
    .restart local p0    # "this":Lcom/android/commands/monkey/Monkey;
    :catch_12
    move-exception v0

    goto :goto_1d

    .line 1274
    :catch_14
    move-exception v0

    .line 1275
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v2, "** Failed talking with activity manager!"

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1277
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1c
    nop

    .line 1278
    :goto_1d
    return-void
.end method

.method private waitForTombstoneToBeWritten(Ljava/nio/file/Path;)V
    .registers 8
    .param p1, "path"    # Ljava/nio/file/Path;

    .line 1325
    const/4 v0, 0x0

    .line 1328
    .local v0, "isWritten":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    :try_start_2
    sget v2, Lcom/android/commands/monkey/Monkey;->NUM_READ_TOMBSTONE_RETRIES:I

    if-ge v1, v2, :cond_25

    .line 1329
    invoke-static {p1}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v2
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_a} :catch_26

    .line 1331
    .local v2, "size":J
    const-wide/16 v4, 0x3e8

    :try_start_c
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_f} :catch_10
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_f} :catch_26

    .line 1332
    :goto_f
    goto :goto_12

    :catch_10
    move-exception v4

    goto :goto_f

    .line 1333
    :goto_12
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_22

    :try_start_18
    invoke-static {p1}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v4
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1c} :catch_26

    cmp-long v4, v4, v2

    if-nez v4, :cond_22

    .line 1335
    const/4 v0, 0x1

    .line 1336
    goto :goto_25

    .line 1328
    .end local v2    # "size":J
    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1341
    .end local v1    # "i":I
    :cond_25
    :goto_25
    goto :goto_43

    .line 1339
    :catch_26
    move-exception v1

    .line 1340
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to get tombstone file size: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1342
    .end local v1    # "e":Ljava/io/IOException;
    :goto_43
    if-nez v0, :cond_4d

    .line 1343
    sget-object v1, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    const-string v2, "Incomplete tombstone file."

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 1344
    return-void

    .line 1346
    :cond_4d
    return-void
.end method

.method private writeScriptLog(I)V
    .registers 7
    .param p1, "count"    # I

    .line 528
    :try_start_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    new-instance v2, Ljava/io/File;

    .line 529
    invoke-static {}, Landroid/os/Environment;->getLegacyExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const-string v4, "scriptlog.txt"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 530
    .local v0, "output":Ljava/io/Writer;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "iteration: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " time: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 531
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/android/commands/monkey/MonkeyUtils;->toCalendarTime(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 530
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 532
    invoke-virtual {v0}, Ljava/io/Writer;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_47} :catch_48

    .line 535
    .end local v0    # "output":Ljava/io/Writer;
    goto :goto_52

    .line 533
    :catch_48
    move-exception v0

    .line 534
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lcom/android/commands/monkey/Logger;->err:Lcom/android/commands/monkey/Logger;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 536
    .end local v0    # "e":Ljava/io/IOException;
    :goto_52
    return-void
.end method
