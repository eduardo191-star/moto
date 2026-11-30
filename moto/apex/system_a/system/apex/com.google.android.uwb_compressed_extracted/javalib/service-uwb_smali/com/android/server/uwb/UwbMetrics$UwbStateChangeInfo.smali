.class public Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;
.super Ljava/lang/Object;
.source "UwbMetrics.java"


# instance fields
.field private mEnable:Z

.field private mInitTimeWallClockMs:J

.field private mSucceeded:Z

.field final synthetic this$0:Lcom/android/server/uwb/UwbMetrics;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbMetrics;ZZ)V
    .registers 4

    .line 77
    iput-object p1, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-boolean p2, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->mEnable:Z

    .line 79
    iput-boolean p3, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->mSucceeded:Z

    .line 80
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbMetrics;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getWallClockMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->mInitTimeWallClockMs:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 10

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initTime="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 88
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-static {v1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmLock(Lcom/android/server/uwb/UwbMetrics;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 89
    :try_start_12
    iget-wide v3, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->mInitTimeWallClockMs:J

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 90
    iget-wide v3, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->mInitTimeWallClockMs:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_25

    const-string v2, "            <null>"

    goto :goto_34

    :catchall_22
    move-exception v0

    move-object p0, v0

    goto :goto_51

    .line 91
    :cond_25
    const-string v8, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    move-object v6, v2

    move-object v7, v2

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v8, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 90
    :goto_34
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    const-string v2, ", mEnable="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->mEnable:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 93
    const-string v2, ", mSucceeded="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/uwb/UwbMetrics$UwbStateChangeInfo;->mSucceeded:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 95
    :goto_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_12 .. :try_end_52} :catchall_22

    throw p0
.end method
