.class Lcom/android/ranging/rtt/backend/RttRanger$1;
.super Landroid/net/wifi/rtt/RangingResultCallback;
.source "RttRanger.java"


# instance fields
.field final synthetic this$0:Lcom/android/ranging/rtt/backend/RttRanger;


# direct methods
.method constructor <init>(Lcom/android/ranging/rtt/backend/RttRanger;)V
    .registers 2

    .line 164
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-direct {p0}, Landroid/net/wifi/rtt/RangingResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRangingFailure(I)V
    .registers 5

    .line 167
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RTT ranging failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$fgetmRttRangerListener(Lcom/android/ranging/rtt/backend/RttRanger;)Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;->onRangingFailure(I)V

    return-void
.end method

.method public onRangingResults(Ljava/util/List;)V
    .registers 11

    .line 173
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$fgetmIsRunning(Lcom/android/ranging/rtt/backend/RttRanger;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 174
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$fgetmRangingRequestDelay(Lcom/android/ranging/rtt/backend/RttRanger;)I

    move-result v1

    int-to-long v1, v1

    iget-object v3, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {v3}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$fgetmCurrentUpdateRateMs(Lcom/android/ranging/rtt/backend/RttRanger;)I

    move-result v3

    int-to-long v3, v3

    .line 175
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-object v7, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {v7}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$fgetmLastRangingRequestTimestamp(Lcom/android/ranging/rtt/backend/RttRanger;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v7

    .line 176
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7

    sub-long/2addr v5, v7

    sub-long/2addr v3, v5

    .line 174
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$msetPeriodicAlarm(Lcom/android/ranging/rtt/backend/RttRanger;J)V

    .line 178
    :cond_2d
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RTT ranging results: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {v0}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$fgetmRttRangerListener(Lcom/android/ranging/rtt/backend/RttRanger;)Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    move-result-object v0

    if-nez v0, :cond_54

    .line 180
    invoke-static {}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Rtt Ranging Listener is null"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 183
    :cond_54
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRanger$1;->this$0:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRanger;->-$$Nest$fgetmRttRangerListener(Lcom/android/ranging/rtt/backend/RttRanger;)Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;->onRangingResults(Ljava/util/List;)V

    return-void
.end method
