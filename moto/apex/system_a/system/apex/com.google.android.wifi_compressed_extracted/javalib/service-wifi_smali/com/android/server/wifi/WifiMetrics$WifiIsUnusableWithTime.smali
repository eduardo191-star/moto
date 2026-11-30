.class Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

.field public wallClockMillis:J


# direct methods
.method constructor <init>(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;J)V
    .registers 4

    .line 7068
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7069
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    .line 7070
    iput-wide p2, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->wallClockMillis:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 9

    .line 7074
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    if-nez v0, :cond_7

    const-string p0, "<NULL>"

    return-object p0

    .line 7075
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7076
    iget-wide v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->wallClockMillis:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_30

    .line 7077
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 7078
    iget-wide v3, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->wallClockMillis:J

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 7079
    const-string v1, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    move-object v6, v2

    move-object v7, v2

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_35

    .line 7081
    :cond_30
    const-string v1, "                  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7083
    :goto_35
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7085
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->type:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_7b

    const/4 v2, 0x2

    if-eq v1, v2, :cond_75

    const/4 v2, 0x3

    if-eq v1, v2, :cond_6f

    const/4 v2, 0x4

    if-eq v1, v2, :cond_69

    const/4 v2, 0x5

    if-eq v1, v2, :cond_63

    .line 7102
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UNKNOWN "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->type:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    .line 7099
    :cond_63
    const-string v1, "IP_REACHABILITY_LOST"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    .line 7096
    :cond_69
    const-string v1, "FIRMWARE_ALERT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    .line 7093
    :cond_6f
    const-string v1, "DATA_STALL_BOTH"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    .line 7090
    :cond_75
    const-string v1, "DATA_STALL_TX_WITHOUT_RX"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_80

    .line 7087
    :cond_7b
    const-string v1, "DATA_STALL_BAD_TX"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7106
    :goto_80
    const-string v1, " lastScore="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastScore:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 7107
    const-string v1, " txSuccessDelta="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txSuccessDelta:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7108
    const-string v1, " txRetriesDelta="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txRetriesDelta:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7109
    const-string v1, " txBadDelta="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->txBadDelta:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7110
    const-string v1, " rxSuccessDelta="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->rxSuccessDelta:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7111
    const-string v1, " packetUpdateTimeDelta="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->packetUpdateTimeDelta:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms"

    .line 7112
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7113
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->firmwareAlertCode:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_e0

    .line 7114
    const-string v1, " firmwareAlertCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->firmwareAlertCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 7116
    :cond_e0
    const-string v1, " lastWifiUsabilityScore="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastWifiUsabilityScore:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 7117
    const-string v1, " lastPredictionHorizonSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->lastPredictionHorizonSec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 7118
    const-string v1, " screenOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-boolean v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->screenOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 7119
    const-string v1, " mobileTxBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileTxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7120
    const-string v1, " mobileRxBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->mobileRxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7121
    const-string v1, " totalTxBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalTxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7122
    const-string v1, " totalRxBytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiIsUnusableWithTime;->event:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;

    iget-wide v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiIsUnusableEvent;->totalRxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 7123
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
