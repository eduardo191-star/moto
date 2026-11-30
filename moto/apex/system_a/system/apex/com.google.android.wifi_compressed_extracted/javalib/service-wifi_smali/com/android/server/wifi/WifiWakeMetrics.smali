.class public Lcom/android/server/wifi/WifiWakeMetrics;
.super Ljava/lang/Object;
.source "WifiWakeMetrics.java"


# static fields
.field static final MAX_RECORDED_SESSIONS:I = 0xa


# instance fields
.field private mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

.field private mIgnoredStarts:I

.field private mIsInSession:Z

.field private final mLock:Ljava/lang/Object;

.field private final mSessions:Ljava/util/List;

.field private mTotalSessions:I

.field private mTotalWakeups:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    .line 44
    iput v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalSessions:I

    .line 45
    iput v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalWakeups:I

    .line 46
    iput v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIgnoredStarts:I

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;
    .registers 5

    .line 164
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;-><init>()V

    .line 166
    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalSessions:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numSessions:I

    .line 167
    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalWakeups:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numWakeups:I

    .line 168
    iget v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIgnoredStarts:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->numIgnoredStarts:I

    .line 169
    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    const/4 v1, 0x0

    .line 171
    :goto_1c
    iget-object v2, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_37

    .line 172
    iget-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats;->sessions:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    iget-object v3, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->buildProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiWakeStats$Session;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_37
    return-object v0
.end method

.method public clear()V
    .registers 3

    .line 207
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 208
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 209
    iput v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalSessions:I

    .line 210
    iput v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalWakeups:I

    .line 211
    iput v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIgnoredStarts:I

    .line 212
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 9

    .line 183
    const-string v0, "Stored Sessions: "

    const-string v1, "mIsInSession: "

    const-string v2, "mIgnoredStarts: "

    const-string v3, "mTotalWakeups: "

    const-string v4, "mTotalSessions: "

    iget-object v5, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 184
    :try_start_d
    const-string v6, "-------WifiWake metrics-------"

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 185
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalSessions:I

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 186
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalWakeups:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 187
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIgnoredStarts:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 188
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 189
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 190
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_71
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_83

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiWakeMetrics$Session;

    .line 191
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->dump(Ljava/io/PrintWriter;)V

    goto :goto_71

    :catchall_81
    move-exception p0

    goto :goto_98

    .line 193
    :cond_83
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    if-eqz v0, :cond_91

    .line 194
    const-string v0, "Current Session: "

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 195
    iget-object p0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->dump(Ljava/io/PrintWriter;)V

    .line 197
    :cond_91
    const-string p0, "----end of WifiWake metrics----"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 198
    monitor-exit v5

    return-void

    :goto_98
    monitor-exit v5
    :try_end_99
    .catchall {:try_start_d .. :try_end_99} :catchall_81

    throw p0
.end method

.method public recordIgnoredStart()V
    .registers 2

    .line 157
    iget v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIgnoredStarts:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIgnoredStarts:I

    return-void
.end method

.method public recordInitializeEvent(II)V
    .registers 6

    .line 74
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 75
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    if-nez v1, :cond_b

    .line 76
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_16

    .line 78
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    .line 79
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 78
    invoke-virtual {p0, p1, p2, v1, v2}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->recordInitializeEvent(IIJ)V

    .line 80
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_9

    throw p0
.end method

.method public recordResetEvent(I)V
    .registers 6

    .line 134
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 135
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    if-nez v1, :cond_b

    .line 136
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_3e

    .line 138
    :cond_b
    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->recordResetEvent(IJ)V

    .line 141
    iget-object p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->hasWakeupTriggered()Z

    move-result p1

    if-eqz p1, :cond_22

    .line 142
    iget p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalWakeups:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalWakeups:I

    .line 145
    :cond_22
    iget p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalSessions:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mTotalSessions:I

    .line 146
    iget-object p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v1, 0xa

    if-ge p1, v1, :cond_39

    .line 147
    iget-object p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mSessions:Ljava/util/List;

    iget-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_39
    const/4 p1, 0x0

    .line 149
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    .line 150
    monitor-exit v0

    return-void

    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_9

    throw p0
.end method

.method public recordStartEvent(I)V
    .registers 6

    .line 58
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 59
    :try_start_3
    new-instance v1, Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-direct {v1, p1, v2, v3}, Lcom/android/server/wifi/WifiWakeMetrics$Session;-><init>(IJ)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    const/4 p1, 0x1

    .line 60
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    .line 61
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public recordUnlockEvent(I)V
    .registers 5

    .line 95
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 96
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    if-nez v1, :cond_b

    .line 97
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_16

    .line 99
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->recordUnlockEvent(IJ)V

    .line 100
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_9

    throw p0
.end method

.method public recordWakeupEvent(I)V
    .registers 5

    .line 114
    iget-object v0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 115
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mIsInSession:Z

    if-nez v1, :cond_b

    .line 116
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_16

    .line 118
    :cond_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiWakeMetrics;->mCurrentSession:Lcom/android/server/wifi/WifiWakeMetrics$Session;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiWakeMetrics$Session;->recordWakeupEvent(IJ)V

    .line 119
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_9

    throw p0
.end method
