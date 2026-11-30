.class public Lcom/android/server/wifi/RunnerHandler;
.super Landroid/os/Handler;
.source "RunnerHandler.java"


# instance fields
.field private mIgnoredClasses:Ljava/util/Set;

.field private mIgnoredMethods:Ljava/util/Set;

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private final mRunningTimeThresholdInMilliseconds:I

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>(Landroid/os/Looper;ILcom/android/wifi/x/android/util/LocalLog;)V
    .registers 4

    .line 64
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 50
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    .line 51
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredMethods:Ljava/util/Set;

    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Lcom/android/server/wifi/RunnerHandler;->mVerboseLoggingEnabled:Z

    .line 65
    iput p2, p0, Lcom/android/server/wifi/RunnerHandler;->mRunningTimeThresholdInMilliseconds:I

    .line 66
    iput-object p3, p0, Lcom/android/server/wifi/RunnerHandler;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 67
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    const-class p2, Lcom/android/server/wifi/WifiThreadRunner;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 68
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    const-string p3, "$BlockingRunnable"

    invoke-virtual {p2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 69
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    const-class p2, Lcom/android/server/wifi/RunnerHandler;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 70
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    const-class p2, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 71
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    const-class p2, Landroid/os/Handler;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    const-class p2, Landroid/os/HandlerThread;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 73
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    const-class p2, Landroid/os/Looper;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object p0, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredMethods:Ljava/util/Set;

    const-string p1, "handleMessage"

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private getSignature([Ljava/lang/StackTraceElement;Ljava/lang/Runnable;)Ljava/lang/String;
    .registers 10

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_5c

    aget-object v3, p1, v2

    .line 88
    iget-object v4, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredClasses:Ljava/util/Set;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_45

    iget-object v4, p0, Lcom/android/server/wifi/RunnerHandler;->mIgnoredMethods:Ljava/util/Set;

    .line 89
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    .line 88
    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_45

    .line 90
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "\\."

    const/4 v6, 0x5

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 91
    array-length v5, v4

    if-lez v5, :cond_45

    add-int/lit8 v5, v5, -0x1

    .line 93
    aget-object p0, v4, v5

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "#"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5c

    .line 100
    :cond_45
    const-class v4, Landroid/os/HandlerThread;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_59

    .line 101
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_5c

    :cond_59
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 105
    :cond_5c
    :goto_5c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_65

    const-string p0, "<UNKNOWN>"

    return-object p0

    :cond_65
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public dispatchMessage(Landroid/os/Message;)V
    .registers 13

    .line 121
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 122
    const-string v1, "KEY_RUNNER_HANDLER_SIGNATURE"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 123
    iget-boolean v2, p0, Lcom/android/server/wifi/RunnerHandler;->mVerboseLoggingEnabled:Z

    const-wide/32 v3, 0x200000

    if-eqz v1, :cond_16

    if-eqz v2, :cond_16

    .line 125
    invoke-static {v3, v4, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 128
    :cond_16
    invoke-virtual {p1}, Landroid/os/Message;->getWhen()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_25

    invoke-virtual {p1}, Landroid/os/Message;->getWhen()J

    move-result-wide v5

    goto :goto_2b

    :cond_25
    const-string v5, "KEY_RUNNER_HANDLER_WHEN"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 129
    :goto_2b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long v5, v7, v5

    .line 131
    invoke-super {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    .line 132
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v7

    if-eqz v1, :cond_40

    if-eqz v2, :cond_40

    .line 134
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    :cond_40
    if-eqz v1, :cond_43

    goto :goto_45

    .line 136
    :cond_43
    const-string v1, "unknown"

    .line 137
    :goto_45
    iget p1, p0, Lcom/android/server/wifi/RunnerHandler;->mRunningTimeThresholdInMilliseconds:I

    int-to-long v2, p1

    cmp-long p1, v9, v2

    if-lez p1, :cond_65

    .line 138
    iget-object p1, p0, Lcom/android/server/wifi/RunnerHandler;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " was running for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 140
    :cond_65
    invoke-static {}, Lcom/android/server/wifi/WifiThreadRunner;->getScissorsTimeoutThreshold()J

    move-result-wide v2

    cmp-long p1, v5, v2

    if-lez p1, :cond_8b

    .line 141
    iget-object p0, p0, Lcom/android/server/wifi/RunnerHandler;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " schedule latency "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    :cond_8b
    const-wide/16 p0, 0x64

    cmp-long v0, v9, p0

    if-gtz v0, :cond_97

    cmp-long p0, v5, p0

    if-lez p0, :cond_96

    goto :goto_97

    :cond_96
    return-void

    :cond_97
    :goto_97
    long-to-int p0, v9

    long-to-int p1, v5

    const/16 v0, 0x2b6

    .line 144
    invoke-static {v0, p0, p1, v1}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIILjava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 79
    iput-boolean p1, p0, Lcom/android/server/wifi/RunnerHandler;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public final postToFront(Ljava/lang/Runnable;)Z
    .registers 6

    .line 160
    invoke-static {p0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    .line 161
    new-instance v0, Ljava/lang/Throwable;

    const-string v1, "RunnerHandler:"

    invoke-direct {v0, v1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 162
    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v1

    .line 161
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/RunnerHandler;->getSignature([Ljava/lang/StackTraceElement;Ljava/lang/Runnable;)Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 164
    const-string v2, "KEY_RUNNER_HANDLER_SIGNATURE"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const-string v0, "KEY_RUNNER_HANDLER_WHEN"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 166
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method public sendMessageAtTime(Landroid/os/Message;J)Z
    .registers 8

    .line 110
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 111
    const-string v1, "KEY_RUNNER_HANDLER_SIGNATURE"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_22

    .line 112
    new-instance v2, Ljava/lang/Throwable;

    const-string v3, "RunnerHandler:"

    invoke-direct {v2, v3}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    .line 113
    invoke-virtual {p1}, Landroid/os/Message;->getCallback()Ljava/lang/Runnable;

    move-result-object v3

    .line 112
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/RunnerHandler;->getSignature([Ljava/lang/StackTraceElement;Ljava/lang/Runnable;)Ljava/lang/String;

    move-result-object v2

    .line 114
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    :cond_22
    invoke-super {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result p0

    return p0
.end method
