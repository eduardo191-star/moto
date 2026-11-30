.class Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;
.super Landroid/os/Handler;
.source "NetworkRequestStateStatsMetrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StatsLoggingHandler"
.end annotation


# instance fields
.field private mLastLogTime:J

.field private final mPendingState:Ljava/util/ArrayDeque;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;Landroid/os/Looper;)V
    .registers 3

    .line 175
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;

    .line 176
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 171
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mPendingState:Ljava/util/ArrayDeque;

    const-wide/16 p1, 0x0

    .line 173
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mLastLogTime:J

    return-void
.end method

.method private maybeEnqueueStatsMessage(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;)V
    .registers 7

    .line 180
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mPendingState:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/16 v1, 0x14

    if-ge v0, v1, :cond_3c

    .line 181
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mPendingState:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 188
    invoke-virtual {p0, p1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_17

    return-void

    .line 191
    :cond_17
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->-$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mLastLogTime:J

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;->getMillisSinceEvent(J)J

    move-result-wide v0

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_31

    .line 195
    invoke-static {p0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p1

    .line 194
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    .line 197
    :cond_31
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->-$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

    move-result-object v4

    sub-long/2addr v2, v0

    invoke-virtual {v4, p0, p1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;->sendMessageDelayed(Landroid/os/Handler;IJ)V

    return-void

    .line 183
    :cond_3c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Too many network requests received within last 500 ms, dropping the last network request (id = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 185
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->getRequestId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") event"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 183
    const-string p1, "NetworkRequestsStateStatsLoggingHandler"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 207
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_10

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    goto :goto_43

    .line 209
    :cond_8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->maybeEnqueueStatsMessage(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;)V

    return-void

    .line 212
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mLastLogTime:J

    .line 213
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mPendingState:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_43

    .line 214
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mPendingState:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;

    .line 215
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->-$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;->writeStats(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;)V

    .line 216
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->mPendingState:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_43

    .line 217
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->-$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

    move-result-object p1

    const/4 v0, 0x0

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, p0, v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;->sendMessageDelayed(Landroid/os/Handler;IJ)V

    :cond_43
    :goto_43
    return-void
.end method
