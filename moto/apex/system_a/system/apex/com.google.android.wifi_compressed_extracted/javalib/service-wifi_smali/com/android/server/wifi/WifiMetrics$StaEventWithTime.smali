.class Lcom/android/server/wifi/WifiMetrics$StaEventWithTime;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public staEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

.field public wallClockMillis:J


# direct methods
.method constructor <init>(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;J)V
    .registers 4

    .line 7034
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7035
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$StaEventWithTime;->staEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    .line 7036
    iput-wide p2, p0, Lcom/android/server/wifi/WifiMetrics$StaEventWithTime;->wallClockMillis:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 9

    .line 7040
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7041
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 7042
    iget-wide v2, p0, Lcom/android/server/wifi/WifiMetrics$StaEventWithTime;->wallClockMillis:J

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 7043
    iget-wide v2, p0, Lcom/android/server/wifi/WifiMetrics$StaEventWithTime;->wallClockMillis:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_29

    .line 7044
    const-string v7, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v2, v1

    move-object v3, v1

    move-object v4, v1

    move-object v5, v1

    move-object v6, v1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2e

    .line 7046
    :cond_29
    const-string v1, "                  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7048
    :goto_2e
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$StaEventWithTime;->staEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;

    invoke-static {p0}, Lcom/android/server/wifi/WifiMetrics;->staEventToString(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$StaEvent;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7049
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
