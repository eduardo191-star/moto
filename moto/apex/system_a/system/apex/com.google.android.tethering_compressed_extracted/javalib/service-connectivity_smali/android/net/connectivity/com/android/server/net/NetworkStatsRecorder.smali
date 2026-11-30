.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;
.super Ljava/lang/Object;
.source "NetworkStatsRecorder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;
    }
.end annotation


# instance fields
.field private final mBucketDuration:J

.field private mComplete:Ljava/lang/ref/WeakReference;

.field private final mCookie:Ljava/lang/String;

.field private final mDropBox:Landroid/os/DropBoxManager;

.field private mLastSnapshot:Landroid/net/NetworkStats;

.field private final mMetricsLogger:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;

.field private final mObserver:Landroid/net/NetworkStats$NonMonotonicObserver;

.field private final mOnlyTags:Z

.field private final mPending:Landroid/net/NetworkStatsCollection;

.field private final mPendingRewriter:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;

.field private mPersistThresholdBytes:J

.field private final mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

.field private final mSinceBoot:Landroid/net/NetworkStatsCollection;

.field private final mStatsDir:Ljava/io/File;

.field private final mStoreTransportTypes:Z

.field private final mUseFastDataInput:Z

.field private final mWipeOnError:Z


# direct methods
.method public constructor <init>()V
    .registers 7

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0x200000

    .line 89
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPersistThresholdBytes:J

    .line 98
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mMetricsLogger:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    .line 107
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mObserver:Landroid/net/NetworkStats$NonMonotonicObserver;

    .line 108
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mDropBox:Landroid/os/DropBoxManager;

    .line 109
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mCookie:Ljava/lang/String;

    const-wide v1, 0x7528ad000L

    .line 113
    iput-wide v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mBucketDuration:J

    const/4 v3, 0x0

    .line 114
    iput-boolean v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mOnlyTags:Z

    const/4 v4, 0x1

    .line 115
    iput-boolean v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mWipeOnError:Z

    .line 116
    iput-boolean v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mUseFastDataInput:Z

    .line 117
    iput-boolean v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStoreTransportTypes:Z

    .line 119
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    .line 123
    new-instance v5, Landroid/net/NetworkStatsCollection;

    invoke-direct {v5, v1, v2, v3, v4}, Landroid/net/NetworkStatsCollection;-><init>(JZZ)V

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    .line 126
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPendingRewriter:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;

    .line 127
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStatsDir:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/internal/util/FileRotator;Landroid/net/NetworkStats$NonMonotonicObserver;Landroid/os/DropBoxManager;Ljava/lang/String;JZZZZLjava/io/File;)V
    .registers 14

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0x200000

    .line 89
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPersistThresholdBytes:J

    .line 98
    new-instance v0, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mMetricsLogger:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;

    .line 137
    const-string v0, "missing FileRotator"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/net/connectivity/com/android/internal/util/FileRotator;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    .line 138
    const-string p1, "missing NonMonotonicObserver"

    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p2, Landroid/net/NetworkStats$NonMonotonicObserver;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mObserver:Landroid/net/NetworkStats$NonMonotonicObserver;

    .line 139
    const-string p1, "missing DropBoxManager"

    invoke-static {p3, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p1, p3

    check-cast p1, Landroid/os/DropBoxManager;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mDropBox:Landroid/os/DropBoxManager;

    .line 140
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mCookie:Ljava/lang/String;

    .line 142
    iput-wide p5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mBucketDuration:J

    .line 143
    iput-boolean p7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mOnlyTags:Z

    .line 144
    iput-boolean p8, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mWipeOnError:Z

    .line 145
    iput-boolean p9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mUseFastDataInput:Z

    .line 146
    iput-boolean p10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStoreTransportTypes:Z

    .line 148
    new-instance p1, Landroid/net/NetworkStatsCollection;

    invoke-direct {p1, p5, p6, p9, p10}, Landroid/net/NetworkStatsCollection;-><init>(JZZ)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    .line 150
    new-instance p2, Landroid/net/NetworkStatsCollection;

    invoke-direct {p2, p5, p6, p9, p10}, Landroid/net/NetworkStatsCollection;-><init>(JZZ)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    .line 153
    new-instance p2, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;-><init>(Landroid/net/NetworkStatsCollection;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPendingRewriter:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;

    .line 154
    iput-object p11, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStatsDir:Ljava/io/File;

    return-void
.end method

.method private loadLocked(JJ)Landroid/net/NetworkStatsCollection;
    .registers 14

    .line 232
    const-string v1, "problem completely reading network stats"

    const-string v2, "NetworkStatsRecorder"

    new-instance v4, Landroid/net/NetworkStatsCollection;

    iget-wide v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mBucketDuration:J

    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mUseFastDataInput:Z

    iget-boolean v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStoreTransportTypes:Z

    invoke-direct {v4, v5, v6, v0, v3}, Landroid/net/NetworkStatsCollection;-><init>(JZZ)V

    .line 236
    :try_start_f
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    move-wide v5, p1

    move-wide v7, p3

    invoke-virtual/range {v3 .. v8}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->readMatching(Landroid/net/connectivity/com/android/internal/util/FileRotator$Reader;JJ)V

    .line 237
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v4, p1}, Landroid/net/NetworkStatsCollection;->recordCollection(Landroid/net/NetworkStatsCollection;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_1b} :catch_1f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_f .. :try_end_1b} :catch_1c

    return-object v4

    :catch_1c
    move-exception v0

    move-object p1, v0

    goto :goto_22

    :catch_1f
    move-exception v0

    move-object p1, v0

    goto :goto_29

    .line 242
    :goto_22
    invoke-static {v2, v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 243
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    goto :goto_2f

    .line 239
    :goto_29
    invoke-static {v2, v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    :goto_2f
    return-object v4
.end method


# virtual methods
.method public dumpCheckin(Ljava/io/PrintWriter;JJ)V
    .registers 6

    .line 577
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadPartialLocked(JJ)Landroid/net/NetworkStatsCollection;

    move-result-object p0

    invoke-virtual/range {p0 .. p5}, Landroid/net/NetworkStatsCollection;->dumpCheckin(Ljava/io/PrintWriter;JJ)V

    return-void
.end method

.method public dumpDebugLocked(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 9

    .line 565
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide p2

    .line 566
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    if-eqz v0, :cond_14

    const-wide v1, 0x10300000001L

    .line 568
    invoke-virtual {v0}, Landroid/net/NetworkStatsCollection;->getTotalBytes()J

    move-result-wide v3

    .line 567
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 570
    :cond_14
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;

    move-result-object p0

    const-wide v0, 0x10b00000002L

    invoke-virtual {p0, p1, v0, v1}, Landroid/net/NetworkStatsCollection;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 572
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    return-void
.end method

.method public dumpLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;Z)V
    .registers 5

    .line 552
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    if-eqz v0, :cond_12

    .line 553
    const-string v0, "Pending bytes: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v0}, Landroid/net/NetworkStatsCollection;->getTotalBytes()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->println(J)V

    :cond_12
    if-eqz p2, :cond_21

    .line 556
    const-string p2, "Complete history:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 557
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/NetworkStatsCollection;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    return-void

    .line 559
    :cond_21
    const-string p2, "History since boot:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 560
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0, p1}, Landroid/net/NetworkStatsCollection;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    return-void
.end method

.method public forcePersistLocked(J)V
    .registers 7

    .line 342
    const-string v0, "problem persisting pending stats"

    const-string v1, "NetworkStatsRecorder"

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    const-string v3, "missing FileRotator"

    invoke-static {v2, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 343
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v2}, Landroid/net/NetworkStatsCollection;->isDirty()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 346
    :try_start_13
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPendingRewriter:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;

    invoke-virtual {v2, v3, p1, p2}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->rewriteActive(Landroid/net/connectivity/com/android/internal/util/FileRotator$Rewriter;J)V

    .line 347
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    invoke-virtual {v2, p1, p2}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->maybeRotate(J)V

    .line 348
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p1}, Landroid/net/NetworkStatsCollection;->reset()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_24} :catch_27
    .catch Ljava/lang/OutOfMemoryError; {:try_start_13 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception p1

    goto :goto_29

    :catch_27
    move-exception p1

    goto :goto_30

    .line 353
    :goto_29
    invoke-static {v1, v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 354
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    goto :goto_36

    .line 350
    :goto_30
    invoke-static {v1, v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 351
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    :cond_36
    :goto_36
    return-void
.end method

.method public getBucketDuration()J
    .registers 3

    .line 186
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mBucketDuration:J

    return-wide v0
.end method

.method public getCookie()Ljava/lang/String;
    .registers 1

    .line 191
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mCookie:Ljava/lang/String;

    return-object p0
.end method

.method public getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;
    .registers 13

    .line 201
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    const-string v1, "missing FileRotator"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 202
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mComplete:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkStatsCollection;

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-nez v0, :cond_41

    .line 204
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    const-wide v4, 0x7fffffffffffffffL

    .line 205
    invoke-direct {p0, v2, v3, v4, v5}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->loadLocked(JJ)Landroid/net/NetworkStatsCollection;

    move-result-object v10

    .line 206
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v10}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mComplete:Ljava/lang/ref/WeakReference;

    .line 207
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 210
    iget-boolean v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mWipeOnError:Z

    if-eqz v4, :cond_40

    .line 211
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mMetricsLogger:Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mCookie:Ljava/lang/String;

    sub-long/2addr v2, v0

    long-to-int v8, v2

    iget-object v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStatsDir:Ljava/io/File;

    iget-boolean v11, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mUseFastDataInput:Z

    invoke-virtual/range {v6 .. v11}, Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;->logRecorderFileReading(Ljava/lang/String;ILjava/io/File;Landroid/net/NetworkStatsCollection;Z)V

    :cond_40
    return-object v10

    :cond_41
    return-object v0
.end method

.method public getOrLoadPartialLocked(JJ)Landroid/net/NetworkStatsCollection;
    .registers 7

    .line 219
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    const-string v1, "missing FileRotator"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 220
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mComplete:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkStatsCollection;

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-nez v0, :cond_1a

    .line 222
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->loadLocked(JJ)Landroid/net/NetworkStatsCollection;

    move-result-object p0

    return-object p0

    :cond_1a
    return-object v0
.end method

.method public getSinceBoot()Landroid/net/NetworkStatsCollection;
    .registers 1

    .line 182
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    return-object p0
.end method

.method public getTotalSinceBootLocked(Landroid/net/NetworkTemplate;)Landroid/net/NetworkStats$Entry;
    .registers 10

    .line 177
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    const/4 v6, 0x3

    .line 178
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    const-wide/high16 v2, -0x8000000000000000L

    const-wide v4, 0x7fffffffffffffffL

    move-object v1, p1

    .line 177
    invoke-virtual/range {v0 .. v7}, Landroid/net/NetworkStatsCollection;->getSummary(Landroid/net/NetworkTemplate;JJII)Landroid/net/NetworkStats;

    move-result-object p0

    const/4 p1, 0x0

    .line 178
    invoke-virtual {p0, p1}, Landroid/net/NetworkStats;->getTotal(Landroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    return-object p0
.end method

.method public importCollectionLocked(Landroid/net/NetworkStatsCollection;)V
    .registers 8

    .line 473
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    if-eqz v0, :cond_14

    .line 474
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$CombiningRewriter;-><init>(Landroid/net/NetworkStatsCollection;)V

    invoke-virtual {p1}, Landroid/net/NetworkStatsCollection;->getStartMillis()J

    move-result-wide v2

    .line 475
    invoke-virtual {p1}, Landroid/net/NetworkStatsCollection;->getEndMillis()J

    move-result-wide v4

    .line 474
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->rewriteSingle(Landroid/net/connectivity/com/android/internal/util/FileRotator$Rewriter;JJ)V

    .line 478
    :cond_14
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mComplete:Ljava/lang/ref/WeakReference;

    if-nez p0, :cond_19

    return-void

    .line 479
    :cond_19
    const-string p0, "cannot import data when data already loaded"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public maybePersistLocked(J)V
    .registers 7

    .line 329
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    const-string v1, "missing FileRotator"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 330
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v0}, Landroid/net/NetworkStatsCollection;->getTotalBytes()J

    move-result-wide v0

    .line 331
    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPersistThresholdBytes:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_17

    .line 332
    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->forcePersistLocked(J)V

    return-void

    .line 334
    :cond_17
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->maybeRotate(J)V

    return-void
.end method

.method public recordSnapshotLocked(Landroid/net/NetworkStats;Ljava/util/Map;J)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 255
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    if-nez v1, :cond_c

    return-void

    .line 261
    :cond_c
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mLastSnapshot:Landroid/net/NetworkStats;

    if-nez v3, :cond_13

    .line 262
    iput-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mLastSnapshot:Landroid/net/NetworkStats;

    return-void

    .line 266
    :cond_13
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mComplete:Ljava/lang/ref/WeakReference;

    const/4 v4, 0x0

    if-eqz v3, :cond_20

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/NetworkStatsCollection;

    move-object v5, v3

    goto :goto_21

    :cond_20
    move-object v5, v4

    .line 268
    :goto_21
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mLastSnapshot:Landroid/net/NetworkStats;

    iget-object v6, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mObserver:Landroid/net/NetworkStats$NonMonotonicObserver;

    iget-object v7, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mCookie:Ljava/lang/String;

    invoke-static {v1, v3, v6, v7}, Landroid/net/NetworkStats;->subtract(Landroid/net/NetworkStats;Landroid/net/NetworkStats;Landroid/net/NetworkStats$NonMonotonicObserver;Ljava/lang/Object;)Landroid/net/NetworkStats;

    move-result-object v3

    .line 271
    invoke-virtual {v3}, Landroid/net/NetworkStats;->getElapsedRealtime()J

    move-result-wide v6

    sub-long v13, p3, v6

    const/16 v18, 0x0

    move/from16 v6, v18

    .line 274
    :goto_35
    invoke-virtual {v3}, Landroid/net/NetworkStats;->size()I

    move-result v7

    if-ge v6, v7, :cond_e1

    .line 275
    invoke-virtual {v3, v6, v4}, Landroid/net/NetworkStats;->getValues(ILandroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats$Entry;

    move-result-object v4

    .line 279
    invoke-virtual {v4}, Landroid/net/NetworkStats$Entry;->isNegative()Z

    move-result v7

    if-eqz v7, :cond_78

    .line 280
    iget-object v7, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mObserver:Landroid/net/NetworkStats$NonMonotonicObserver;

    if-eqz v7, :cond_4e

    .line 281
    iget-object v8, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mCookie:Ljava/lang/String;

    invoke-interface {v7, v3, v6, v8}, Landroid/net/NetworkStats$NonMonotonicObserver;->foundNonMonotonic(Landroid/net/NetworkStats;ILjava/lang/Object;)V

    .line 283
    :cond_4e
    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    const-wide/16 v9, 0x0

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 284
    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    .line 285
    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    .line 286
    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    .line 287
    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->operations:J

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v4, Landroid/net/NetworkStats$Entry;->operations:J

    .line 290
    :cond_78
    iget-object v7, v4, Landroid/net/NetworkStats$Entry;->iface:Ljava/lang/String;

    move-object/from16 v8, p2

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Landroid/net/connectivity/android/net/NetworkIdentitySet;

    if-nez v9, :cond_8e

    .line 292
    iget-object v7, v4, Landroid/net/NetworkStats$Entry;->iface:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_8a
    :goto_8a
    move-object/from16 v17, v4

    move v4, v6

    goto :goto_db

    .line 297
    :cond_8e
    invoke-virtual {v4}, Landroid/net/NetworkStats$Entry;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_95

    goto :goto_8a

    .line 300
    :cond_95
    iget v7, v4, Landroid/net/NetworkStats$Entry;->tag:I

    if-nez v7, :cond_9b

    const/4 v7, 0x1

    goto :goto_9d

    :cond_9b
    move/from16 v7, v18

    :goto_9d
    iget-boolean v10, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mOnlyTags:Z

    if-eq v7, v10, :cond_8a

    .line 301
    iget-object v8, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    if-eqz v8, :cond_b2

    .line 302
    iget v10, v4, Landroid/net/NetworkStats$Entry;->uid:I

    iget v11, v4, Landroid/net/NetworkStats$Entry;->set:I

    iget v12, v4, Landroid/net/NetworkStats$Entry;->tag:I

    move-wide/from16 v15, p3

    move-object/from16 v17, v4

    invoke-virtual/range {v8 .. v17}, Landroid/net/NetworkStatsCollection;->recordData(Landroid/net/connectivity/android/net/NetworkIdentitySet;IIIJJLandroid/net/NetworkStats$Entry;)V

    .line 306
    :cond_b2
    iget-object v8, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    if-eqz v8, :cond_c3

    .line 307
    iget v10, v4, Landroid/net/NetworkStats$Entry;->uid:I

    iget v11, v4, Landroid/net/NetworkStats$Entry;->set:I

    iget v12, v4, Landroid/net/NetworkStats$Entry;->tag:I

    move-wide/from16 v15, p3

    move-object/from16 v17, v4

    invoke-virtual/range {v8 .. v17}, Landroid/net/NetworkStatsCollection;->recordData(Landroid/net/connectivity/android/net/NetworkIdentitySet;IIIJJLandroid/net/NetworkStats$Entry;)V

    :cond_c3
    if-eqz v5, :cond_8a

    .line 312
    iget v7, v4, Landroid/net/NetworkStats$Entry;->uid:I

    iget v8, v4, Landroid/net/NetworkStats$Entry;->set:I

    move v10, v6

    move-object v6, v9

    iget v9, v4, Landroid/net/NetworkStats$Entry;->tag:I

    move-wide/from16 v19, v13

    move-object v14, v4

    move v4, v10

    move-wide/from16 v10, v19

    move-wide/from16 v12, p3

    invoke-virtual/range {v5 .. v14}, Landroid/net/NetworkStatsCollection;->recordData(Landroid/net/connectivity/android/net/NetworkIdentitySet;IIIJJLandroid/net/NetworkStats$Entry;)V

    move-object/from16 v17, v14

    move-wide v13, v10

    :goto_db
    add-int/lit8 v6, v4, 0x1

    move-object/from16 v4, v17

    goto/16 :goto_35

    .line 317
    :cond_e1
    iput-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mLastSnapshot:Landroid/net/NetworkStats;

    return-void
.end method

.method recoverAndDeleteData()V
    .registers 5

    .line 587
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 589
    :try_start_5
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->dumpAll(Ljava/io/OutputStream;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_10
    .catchall {:try_start_5 .. :try_end_a} :catchall_e

    .line 594
    :goto_a
    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    goto :goto_14

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 592
    :catch_10
    :try_start_10
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_e

    goto :goto_a

    .line 596
    :goto_14
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mDropBox:Landroid/os/DropBoxManager;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "netstats_dump"

    invoke-virtual {v1, v3, v0, v2}, Landroid/os/DropBoxManager;->addData(Ljava/lang/String;[BI)V

    .line 599
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mWipeOnError:Z

    if-eqz v0, :cond_29

    .line 600
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->deleteAll()V

    :cond_29
    return-void

    .line 594
    :goto_2a
    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 595
    throw p0
.end method

.method public removeDataBefore(J)V
    .registers 10

    .line 523
    const-string v0, "problem importing netstats"

    const-string v1, "NetworkStatsRecorder"

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    if-eqz v2, :cond_2f

    .line 525
    :try_start_8
    new-instance v2, Landroid/net/NetworkStatsCollection;

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mBucketDuration:J

    iget-boolean v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mUseFastDataInput:Z

    iget-boolean v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStoreTransportTypes:Z

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/net/NetworkStatsCollection;-><init>(JZZ)V

    .line 527
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    new-instance v4, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;

    invoke-direct {v4, v2, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveDataBeforeRewriter;-><init>(Landroid/net/NetworkStatsCollection;J)V

    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->rewriteAll(Landroid/net/connectivity/com/android/internal/util/FileRotator$Rewriter;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_1d} :catch_20
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_1d} :catch_1e

    goto :goto_2f

    :catch_1e
    move-exception v2

    goto :goto_22

    :catch_20
    move-exception v2

    goto :goto_29

    .line 532
    :goto_22
    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 533
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    goto :goto_2f

    .line 529
    :goto_29
    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 530
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    .line 538
    :cond_2f
    :goto_2f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    if-eqz v0, :cond_36

    .line 539
    invoke-virtual {v0, p1, p2}, Landroid/net/NetworkStatsCollection;->removeHistoryBefore(J)V

    .line 541
    :cond_36
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    if-eqz v0, :cond_3d

    .line 542
    invoke-virtual {v0, p1, p2}, Landroid/net/NetworkStatsCollection;->removeHistoryBefore(J)V

    .line 545
    :cond_3d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mComplete:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_48

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkStatsCollection;

    goto :goto_49

    :cond_48
    const/4 p0, 0x0

    :goto_49
    if-eqz p0, :cond_4e

    .line 547
    invoke-virtual {p0, p1, p2}, Landroid/net/NetworkStatsCollection;->removeHistoryBefore(J)V

    :cond_4e
    return-void
.end method

.method public removeUidsLocked([I)V
    .registers 9

    .line 364
    const-string v0, "problem removing UIDs "

    const-string v1, "NetworkStatsRecorder"

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    if-eqz v2, :cond_4f

    .line 367
    :try_start_8
    new-instance v2, Landroid/net/NetworkStatsCollection;

    iget-wide v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mBucketDuration:J

    iget-boolean v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mUseFastDataInput:Z

    iget-boolean v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mStoreTransportTypes:Z

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/net/NetworkStatsCollection;-><init>(JZZ)V

    .line 369
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mRotator:Landroid/net/connectivity/com/android/internal/util/FileRotator;

    new-instance v4, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;

    invoke-direct {v4, v2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder$RemoveUidRewriter;-><init>(Landroid/net/NetworkStatsCollection;[I)V

    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/internal/util/FileRotator;->rewriteAll(Landroid/net/connectivity/com/android/internal/util/FileRotator$Rewriter;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_1d} :catch_20
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_1d} :catch_1e

    goto :goto_4f

    :catch_1e
    move-exception v2

    goto :goto_22

    :catch_20
    move-exception v2

    goto :goto_39

    .line 374
    :goto_22
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 375
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    goto :goto_4f

    .line 371
    :goto_39
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 372
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    .line 380
    :cond_4f
    :goto_4f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPending:Landroid/net/NetworkStatsCollection;

    if-eqz v0, :cond_56

    .line 381
    invoke-virtual {v0, p1}, Landroid/net/NetworkStatsCollection;->removeUids([I)V

    .line 383
    :cond_56
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mSinceBoot:Landroid/net/NetworkStatsCollection;

    if-eqz v0, :cond_5d

    .line 384
    invoke-virtual {v0, p1}, Landroid/net/NetworkStatsCollection;->removeUids([I)V

    .line 388
    :cond_5d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mLastSnapshot:Landroid/net/NetworkStats;

    if-eqz v0, :cond_64

    .line 389
    invoke-virtual {v0, p1}, Landroid/net/NetworkStats;->removeUids([I)V

    .line 392
    :cond_64
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mComplete:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_6f

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkStatsCollection;

    goto :goto_70

    :cond_6f
    const/4 p0, 0x0

    :goto_70
    if-eqz p0, :cond_75

    .line 394
    invoke-virtual {p0, p1}, Landroid/net/NetworkStatsCollection;->removeUids([I)V

    :cond_75
    return-void
.end method

.method public setPersistThreshold(J)V
    .registers 9

    const-wide/16 v2, 0x400

    const-wide/32 v4, 0x6400000

    move-wide v0, p1

    .line 159
    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/NetworkStatsUtils;->constrain(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->mPersistThresholdBytes:J

    return-void
.end method
