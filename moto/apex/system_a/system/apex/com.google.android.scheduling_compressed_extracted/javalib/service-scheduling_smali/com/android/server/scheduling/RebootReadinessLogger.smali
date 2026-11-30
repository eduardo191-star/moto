.class final Lcom/android/server/scheduling/RebootReadinessLogger;
.super Ljava/lang/Object;
.source "RebootReadinessLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;
    }
.end annotation


# instance fields
.field private final mBlockingApps:Landroid/util/SparseArray;

.field private final mBlockingComponents:Landroid/util/ArrayMap;

.field private final mContext:Landroid/content/Context;

.field private final mDeDir:Ljava/io/File;

.field private final mLock:Ljava/lang/Object;

.field private mNeedsToLogMetrics:Z

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private mReadyTime:J

.field private mShouldDumpMetrics:Z

.field private mStartTime:J

.field private mTimeUntilNextInteractionMs:J

.field private mTimesBlockedByAppActivity:I

.field private mTimesBlockedByInteractivity:I

.field private mTimesBlockedBySubsystems:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    .line 59
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    .line 62
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    .line 105
    const-string v0, "com.android.scheduling"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mDeDir:Ljava/io/File;

    .line 106
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mContext:Landroid/content/Context;

    .line 107
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mPackageManager:Landroid/content/pm/PackageManager;

    return-void
.end method

.method constructor <init>(Ljava/io/File;Landroid/content/Context;)V
    .registers 4

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    .line 59
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    .line 62
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    .line 99
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mDeDir:Ljava/io/File;

    .line 100
    iput-object p2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mContext:Landroid/content/Context;

    .line 101
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mPackageManager:Landroid/content/pm/PackageManager;

    return-void
.end method

.method private writeRebootStatsToFile(Lcom/android/server/scheduling/RebootStats;Landroid/util/AtomicFile;)V
    .registers 5

    .line 343
    :try_start_0
    invoke-virtual {p2}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_1a

    .line 344
    :try_start_4
    new-instance v0, Ljava/io/PrintWriter;

    invoke-direct {v0, p0}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    .line 345
    new-instance v1, Lcom/android/server/scheduling/XmlWriter;

    invoke-direct {v1, v0}, Lcom/android/server/scheduling/XmlWriter;-><init>(Ljava/io/PrintWriter;)V

    .line 346
    invoke-static {v1, p1}, Lcom/android/server/scheduling/XmlWriter;->write(Lcom/android/server/scheduling/XmlWriter;Lcom/android/server/scheduling/RebootStats;)V

    .line 347
    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 348
    invoke-virtual {p2, p0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    const/4 p0, 0x0

    .line 350
    :goto_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not write reboot readiness stats: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RebootReadinessLogger"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    invoke-virtual {p2, p0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    return-void
.end method


# virtual methods
.method deleteLoggingInformation()V
    .registers 3

    .line 151
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 152
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessLogger;->getRebootStatsFile()Landroid/util/AtomicFile;

    move-result-object v1

    if-eqz v1, :cond_12

    .line 154
    invoke-virtual {v1}, Landroid/util/AtomicFile;->delete()V

    const/4 v1, 0x0

    .line 155
    iput-boolean v1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mNeedsToLogMetrics:Z

    goto :goto_12

    :catchall_10
    move-exception p0

    goto :goto_14

    .line 157
    :cond_12
    :goto_12
    monitor-exit v0

    return-void

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_10

    throw p0
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 6

    .line 356
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 357
    :try_start_3
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-lez v1, :cond_12

    .line 358
    invoke-virtual {p0, p1}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeBlockingSubsystems(Ljava/io/PrintWriter;)V

    goto :goto_12

    :catchall_f
    move-exception p0

    goto/16 :goto_ac

    .line 361
    :cond_12
    :goto_12
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-lez v1, :cond_1d

    .line 362
    invoke-virtual {p0, p1}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeBlockingUids(Ljava/io/PrintWriter;)V

    .line 365
    :cond_1d
    iget-boolean v1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mShouldDumpMetrics:Z

    if-eqz v1, :cond_aa

    .line 366
    const-string v1, "Previous reboot readiness checks:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 367
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Start timestamp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mStartTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 368
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Ready timestamp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mReadyTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 369
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Times blocked by interactivity "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByInteractivity:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 370
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Times blocked by subsystems "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedBySubsystems:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Times blocked by app activity "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByAppActivity:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 372
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    Time until next interaction "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimeUntilNextInteractionMs:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 374
    :cond_aa
    monitor-exit v0

    return-void

    :goto_ac
    monitor-exit v0
    :try_end_ad
    .catchall {:try_start_3 .. :try_end_ad} :catchall_f

    throw p0
.end method

.method getRebootStatsFile()Landroid/util/AtomicFile;
    .registers 4

    .line 312
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mDeDir:Ljava/io/File;

    const-string v2, "reboot-readiness/reboot-stats.xml"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 313
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 314
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mDeDir:Ljava/io/File;

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    return-object v0

    :cond_1c
    const/4 p0, 0x0

    return-object p0
.end method

.method maybeLogLongBlockingApps(Ljava/util/List;J)V
    .registers 10

    .line 286
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 287
    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 288
    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;

    if-nez v3, :cond_37

    .line 290
    new-instance v3, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v5}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;-><init>(ILcom/android/server/scheduling/RebootReadinessLogger-IA;)V

    .line 291
    iget-object v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_37

    :catchall_35
    move-exception p0

    goto :goto_7e

    .line 293
    :cond_37
    :goto_37
    invoke-static {v3, p2, p3}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->-$$Nest$mlogLongRebootBlockingIfNecessary(Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;J)V

    goto :goto_7

    .line 296
    :cond_3b
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 p3, 0x0

    move v1, p3

    .line 297
    :goto_42
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_64

    .line 298
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 299
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    .line 300
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_61
    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    .line 304
    :cond_64
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_68
    if-ge p3, p1, :cond_7c

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 p3, p3, 0x1

    check-cast v1, Ljava/lang/Integer;

    .line 305
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_68

    .line 307
    :cond_7c
    monitor-exit v0

    return-void

    :goto_7e
    monitor-exit v0
    :try_end_7f
    .catchall {:try_start_3 .. :try_end_7f} :catchall_35

    throw p0
.end method

.method maybeLogLongBlockingComponents(Ljava/util/List;J)V
    .registers 9

    .line 256
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 257
    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 258
    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;

    if-nez v3, :cond_2b

    .line 260
    new-instance v3, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;-><init>(Ljava/lang/String;Lcom/android/server/scheduling/RebootReadinessLogger-IA;)V

    .line 261
    iget-object v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_53

    .line 263
    :cond_2b
    :goto_2b
    invoke-static {v3, p2, p3}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->-$$Nest$mlogLongRebootBlockingIfNecessary(Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;J)V

    goto :goto_7

    .line 266
    :cond_2f
    iget-object p2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    invoke-virtual {p2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_39
    :goto_39
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_51

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 267
    invoke-interface {p1, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 268
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    invoke-virtual {v1, p3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_39

    .line 271
    :cond_51
    monitor-exit v0

    return-void

    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_3 .. :try_end_54} :catchall_29

    throw p0
.end method

.method readMetricsPostReboot()V
    .registers 7

    .line 190
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 191
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessLogger;->getRebootStatsFile()Landroid/util/AtomicFile;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_4f

    if-eqz v1, :cond_77

    .line 193
    :try_start_9
    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_49
    .catchall {:try_start_9 .. :try_end_d} :catchall_47

    .line 194
    :try_start_d
    invoke-static {v2}, Lcom/android/server/scheduling/XmlParser;->read(Ljava/io/InputStream;)Lcom/android/server/scheduling/RebootStats;

    move-result-object v3

    .line 195
    invoke-virtual {v3}, Lcom/android/server/scheduling/RebootStats;->getReadyTimeMs()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mReadyTime:J

    .line 196
    invoke-virtual {v3}, Lcom/android/server/scheduling/RebootStats;->getStartTimeMs()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mStartTime:J

    .line 197
    invoke-virtual {v3}, Lcom/android/server/scheduling/RebootStats;->getTimesBlockedByInteractivity()I

    move-result v4

    iput v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByInteractivity:I

    .line 198
    invoke-virtual {v3}, Lcom/android/server/scheduling/RebootStats;->getTimesBlockedBySubsystems()I

    move-result v4

    iput v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedBySubsystems:I

    .line 199
    invoke-virtual {v3}, Lcom/android/server/scheduling/RebootStats;->getTimesBlockedByAppActivity()I

    move-result v4

    iput v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByAppActivity:I

    .line 200
    invoke-virtual {v3}, Lcom/android/server/scheduling/RebootStats;->hasTimeUntilNextInteractionMs()Z

    move-result v4

    if-eqz v4, :cond_3e

    .line 201
    invoke-virtual {v3}, Lcom/android/server/scheduling/RebootStats;->getTimeUntilNextInteractionMs()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimeUntilNextInteractionMs:J

    goto :goto_3e

    :catchall_3c
    move-exception p0

    goto :goto_51

    :cond_3e
    :goto_3e
    const/4 v3, 0x1

    .line 203
    iput-boolean v3, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mNeedsToLogMetrics:Z
    :try_end_41
    .catchall {:try_start_d .. :try_end_41} :catchall_3c

    if-eqz v2, :cond_4b

    .line 204
    :try_start_43
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_46} :catch_49
    .catchall {:try_start_43 .. :try_end_46} :catchall_47

    goto :goto_4b

    :catchall_47
    move-exception p0

    goto :goto_73

    :catch_49
    move-exception p0

    goto :goto_5c

    .line 207
    :cond_4b
    :goto_4b
    :try_start_4b
    invoke-virtual {v1}, Landroid/util/AtomicFile;->delete()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_77

    :catchall_4f
    move-exception p0

    goto :goto_79

    :goto_51
    if-eqz v2, :cond_5b

    .line 193
    :try_start_53
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5b

    :catchall_57
    move-exception v2

    :try_start_58
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b
    :goto_5b
    throw p0
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5c} :catch_49
    .catchall {:try_start_58 .. :try_end_5c} :catchall_47

    .line 205
    :goto_5c
    :try_start_5c
    const-string v2, "RebootReadinessLogger"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not read reboot readiness stats: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_72
    .catchall {:try_start_5c .. :try_end_72} :catchall_47

    goto :goto_4b

    .line 207
    :goto_73
    :try_start_73
    invoke-virtual {v1}, Landroid/util/AtomicFile;->delete()V

    .line 208
    throw p0

    .line 210
    :cond_77
    :goto_77
    monitor-exit v0

    return-void

    :goto_79
    monitor-exit v0
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_4f

    throw p0
.end method

.method writeAfterNotRebootReadyBroadcast()V
    .registers 9

    .line 166
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 167
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessLogger;->getRebootStatsFile()Landroid/util/AtomicFile;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_17

    if-eqz v1, :cond_4f

    .line 170
    :try_start_9
    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_19
    .catchall {:try_start_9 .. :try_end_d} :catchall_17

    .line 171
    :try_start_d
    invoke-static {v2}, Lcom/android/server/scheduling/XmlParser;->read(Ljava/io/InputStream;)Lcom/android/server/scheduling/RebootStats;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_2b

    if-eqz v2, :cond_1b

    .line 172
    :try_start_13
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_16} :catch_19
    .catchall {:try_start_13 .. :try_end_16} :catchall_17

    goto :goto_1b

    :catchall_17
    move-exception p0

    goto :goto_51

    :catch_19
    move-exception p0

    goto :goto_37

    .line 177
    :cond_1b
    :goto_1b
    :try_start_1b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mReadyTime:J

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimeUntilNextInteractionMs:J

    .line 178
    invoke-virtual {v3, v4, v5}, Lcom/android/server/scheduling/RebootStats;->setTimeUntilNextInteractionMs(J)V

    .line 179
    invoke-direct {p0, v3, v1}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeRebootStatsToFile(Lcom/android/server/scheduling/RebootStats;Landroid/util/AtomicFile;)V
    :try_end_2a
    .catchall {:try_start_1b .. :try_end_2a} :catchall_17

    goto :goto_4f

    :catchall_2b
    move-exception p0

    if-eqz v2, :cond_36

    .line 170
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_36

    :catchall_32
    move-exception v1

    :try_start_33
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_36
    :goto_36
    throw p0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_37} :catch_19
    .catchall {:try_start_33 .. :try_end_37} :catchall_17

    .line 173
    :goto_37
    :try_start_37
    const-string v1, "RebootReadinessLogger"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not read reboot readiness stats: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    monitor-exit v0

    return-void

    .line 182
    :cond_4f
    :goto_4f
    monitor-exit v0

    return-void

    :goto_51
    monitor-exit v0
    :try_end_52
    .catchall {:try_start_37 .. :try_end_52} :catchall_17

    throw p0
.end method

.method writeAfterRebootReadyBroadcast(JJIII)V
    .registers 13

    .line 126
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 127
    :try_start_3
    new-instance v1, Landroid/util/AtomicFile;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mDeDir:Ljava/io/File;

    const-string v4, "reboot-readiness/reboot-stats.xml"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 129
    iput-wide p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mStartTime:J

    .line 130
    iput-wide p3, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mReadyTime:J

    .line 131
    iput p5, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByInteractivity:I

    .line 132
    iput p6, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedBySubsystems:I

    .line 133
    iput p7, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByAppActivity:I

    const/4 v2, 0x1

    .line 134
    iput-boolean v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mShouldDumpMetrics:Z

    .line 136
    new-instance v2, Lcom/android/server/scheduling/RebootStats;

    invoke-direct {v2}, Lcom/android/server/scheduling/RebootStats;-><init>()V

    .line 137
    invoke-virtual {v2, p1, p2}, Lcom/android/server/scheduling/RebootStats;->setStartTimeMs(J)V

    .line 138
    invoke-virtual {v2, p3, p4}, Lcom/android/server/scheduling/RebootStats;->setReadyTimeMs(J)V

    .line 139
    invoke-virtual {v2, p5}, Lcom/android/server/scheduling/RebootStats;->setTimesBlockedByInteractivity(I)V

    .line 140
    invoke-virtual {v2, p6}, Lcom/android/server/scheduling/RebootStats;->setTimesBlockedBySubsystems(I)V

    .line 141
    invoke-virtual {v2, p7}, Lcom/android/server/scheduling/RebootStats;->setTimesBlockedByAppActivity(I)V

    .line 142
    invoke-direct {p0, v2, v1}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeRebootStatsToFile(Lcom/android/server/scheduling/RebootStats;Landroid/util/AtomicFile;)V

    .line 143
    monitor-exit v0

    return-void

    :catchall_37
    move-exception p0

    monitor-exit v0
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_37

    throw p0
.end method

.method writeBlockingSubsystems(Ljava/io/PrintWriter;)V
    .registers 6

    .line 333
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 334
    :try_start_3
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingComponents:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 335
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Blocking subsystem: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_d

    :catchall_2e
    move-exception p0

    goto :goto_32

    .line 337
    :cond_30
    monitor-exit v0

    return-void

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_2e

    throw p0
.end method

.method writeBlockingUids(Ljava/io/PrintWriter;)V
    .registers 8

    .line 322
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 323
    :goto_4
    :try_start_4
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_45

    .line 324
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mBlockingApps:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;

    invoke-static {v2}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->-$$Nest$fgetmAppUid(Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;)I

    move-result v2

    .line 325
    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, v2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v3

    .line 326
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Blocking uid: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", package(s): "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-static {v2, v3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :catchall_43
    move-exception p0

    goto :goto_47

    .line 328
    :cond_45
    monitor-exit v0

    return-void

    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_4 .. :try_end_48} :catchall_43

    throw p0
.end method

.method writePostRebootMetrics()V
    .registers 14

    .line 218
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 219
    :try_start_3
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mNeedsToLogMetrics:Z

    if-eqz v0, :cond_7c

    const/4 v0, 0x0

    .line 220
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mNeedsToLogMetrics:Z

    .line 221
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 222
    iget-wide v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mReadyTime:J

    iget-wide v7, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mStartTime:J

    sub-long v3, v2, v7

    .line 223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mReadyTime:J

    sub-long/2addr v7, v9

    .line 224
    iget-wide v9, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimeUntilNextInteractionMs:J

    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-eqz v0, :cond_25

    move-wide v10, v9

    goto :goto_26

    :cond_25
    move-wide v10, v7

    .line 227
    :goto_26
    const-string v0, "RebootReadinessLogger"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "UnattendedRebootOccurred rebootReadyMs="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " timeUntilFirstUnlockMs="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " blockedByInteractivity="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByInteractivity:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " blockedBySubsystems="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedBySubsystems:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " blockedByAppActivity="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByAppActivity:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " timeToNextInteractionMs="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    iget v7, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByAppActivity:I

    iget v8, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedBySubsystems:I

    iget v9, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mTimesBlockedByInteractivity:I

    const/16 v2, 0x165

    invoke-static/range {v2 .. v11}, Lcom/android/server/scheduling/SchedulingStatsLog;->write(IJJIIIJ)V

    const/4 v0, 0x1

    .line 241
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger;->mShouldDumpMetrics:Z

    goto :goto_7c

    :catchall_79
    move-exception v0

    move-object p0, v0

    goto :goto_7e

    .line 243
    :cond_7c
    :goto_7c
    monitor-exit v1

    return-void

    :goto_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_3 .. :try_end_7f} :catchall_79

    throw p0
.end method
