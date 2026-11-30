.class public abstract Lcom/android/server/wifi/RunnerState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "RunnerState.java"


# instance fields
.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mRunningTimeThresholdInMilliseconds:I

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method public constructor <init>(ILcom/android/wifi/x/android/util/LocalLog;)V
    .registers 3

    .line 58
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    .line 59
    iput p1, p0, Lcom/android/server/wifi/RunnerState;->mRunningTimeThresholdInMilliseconds:I

    .line 60
    iput-object p2, p0, Lcom/android/server/wifi/RunnerState;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 61
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/RunnerState;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-void
.end method

.method private isVerboseLoggingEnabled()Z
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/RunnerState;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->isVerboseLoggingEnabled()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public enter()V
    .registers 9

    const/4 v0, -0x3

    .line 99
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/RunnerState;->getMessageLogRec(I)Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-direct {p0}, Lcom/android/server/wifi/RunnerState;->isVerboseLoggingEnabled()Z

    move-result v1

    const-wide/32 v2, 0x200000

    if-eqz v1, :cond_11

    .line 102
    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 104
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 105
    invoke-virtual {p0}, Lcom/android/server/wifi/RunnerState;->enterImpl()V

    .line 106
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    if-eqz v1, :cond_22

    .line 108
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 110
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/RunnerState;->mRunningTimeThresholdInMilliseconds:I

    int-to-long v1, v1

    cmp-long v1, v6, v1

    if-lez v1, :cond_47

    .line 111
    iget-object p0, p0, Lcom/android/server/wifi/RunnerState;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " was running for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    :cond_47
    const-wide/16 v1, 0x64

    cmp-long p0, v6, v1

    if-lez p0, :cond_54

    long-to-int p0, v6

    const/4 v1, 0x0

    const/16 v2, 0x2b6

    .line 114
    invoke-static {v2, p0, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIILjava/lang/String;)V

    :cond_54
    return-void
.end method

.method public abstract enterImpl()V
.end method

.method public exit()V
    .registers 9

    const/4 v0, -0x4

    .line 120
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/RunnerState;->getMessageLogRec(I)Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-direct {p0}, Lcom/android/server/wifi/RunnerState;->isVerboseLoggingEnabled()Z

    move-result v1

    const-wide/32 v2, 0x200000

    if-eqz v1, :cond_11

    .line 123
    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 125
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 126
    invoke-virtual {p0}, Lcom/android/server/wifi/RunnerState;->exitImpl()V

    .line 127
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    if-eqz v1, :cond_22

    .line 129
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 132
    :cond_22
    iget v1, p0, Lcom/android/server/wifi/RunnerState;->mRunningTimeThresholdInMilliseconds:I

    int-to-long v1, v1

    cmp-long v1, v6, v1

    if-lez v1, :cond_47

    .line 133
    iget-object p0, p0, Lcom/android/server/wifi/RunnerState;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " was running for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    :cond_47
    const-wide/16 v1, 0x64

    cmp-long p0, v6, v1

    if-lez p0, :cond_54

    long-to-int p0, v6

    const/4 v1, 0x0

    const/16 v2, 0x2b6

    .line 136
    invoke-static {v2, p0, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIILjava/lang/String;)V

    :cond_54
    return-void
.end method

.method public abstract exitImpl()V
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMessageLogRec(Landroid/os/Message;)Ljava/lang/String;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 12

    .line 70
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/RunnerState;->getMessageLogRec(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    .line 72
    iget v0, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/RunnerState;->getMessageLogRec(I)Ljava/lang/String;

    move-result-object v0

    .line 74
    :cond_c
    invoke-direct {p0}, Lcom/android/server/wifi/RunnerState;->isVerboseLoggingEnabled()Z

    move-result v1

    const-wide/32 v2, 0x200000

    if-eqz v1, :cond_18

    .line 76
    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 79
    :cond_18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 81
    invoke-virtual {p1}, Landroid/os/Message;->getWhen()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-eqz v6, :cond_2c

    invoke-virtual {p1}, Landroid/os/Message;->getWhen()J

    move-result-wide v6

    sub-long v8, v4, v6

    .line 82
    :cond_2c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/RunnerState;->processMessageImpl(Landroid/os/Message;)Z

    move-result p1

    .line 83
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    if-eqz v1, :cond_3a

    .line 85
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 87
    :cond_3a
    iget v1, p0, Lcom/android/server/wifi/RunnerState;->mRunningTimeThresholdInMilliseconds:I

    int-to-long v1, v1

    cmp-long v1, v6, v1

    if-lez v1, :cond_5f

    .line 88
    iget-object p0, p0, Lcom/android/server/wifi/RunnerState;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " was running for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    :cond_5f
    const-wide/16 v1, 0x64

    cmp-long p0, v6, v1

    if-gtz p0, :cond_6b

    cmp-long p0, v8, v1

    if-lez p0, :cond_6a

    goto :goto_6b

    :cond_6a
    return p1

    :cond_6b
    :goto_6b
    long-to-int p0, v6

    long-to-int v1, v8

    const/16 v2, 0x2b6

    .line 91
    invoke-static {v2, p0, v1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIILjava/lang/String;)V

    return p1
.end method

.method public abstract processMessageImpl(Landroid/os/Message;)Z
.end method
