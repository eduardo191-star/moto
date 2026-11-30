.class Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;
.super Ljava/lang/Object;
.source "WifiBlocklistMonitor.java"


# instance fields
.field public blockReason:I

.field public blocklistEndTimeMs:J

.field public blocklistStartTimeMs:J

.field public final bssid:Ljava/lang/String;

.field public final failureCount:[I

.field public isInBlocklist:Z

.field public lastRssi:I

.field public final networkId:I

.field public final ssid:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 1075
    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0xf

    .line 1065
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    const/4 p1, -0x1

    .line 1066
    iput p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blockReason:I

    const/4 p1, 0x0

    .line 1068
    iput p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->lastRssi:I

    .line 1076
    iput-object p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    .line 1077
    iput-object p3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    .line 1078
    iput p4, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->networkId:I

    return-void
.end method


# virtual methods
.method public incrementFailureCount(I)I
    .registers 3

    .line 1086
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    aget v0, p0, p1

    add-int/lit8 v0, v0, 0x1

    aput v0, p0, p1

    return v0
.end method

.method public setAsBlocked(JII)V
    .registers 7

    const/4 v0, 0x1

    .line 1096
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    .line 1097
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-static {v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiBlocklistMonitor;)Lcom/android/server/wifi/Clock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistStartTimeMs:J

    add-long/2addr v0, p1

    .line 1098
    iput-wide v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistEndTimeMs:J

    .line 1099
    iput p3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blockReason:I

    .line 1100
    iput p4, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->lastRssi:I

    .line 1101
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-static {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiBlocklistMonitor;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiMetrics;->incrementBssidBlocklistCount(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 1106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1107
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "BSSID="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1108
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", SSID="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1109
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", networkId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->networkId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1110
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", isInBlocklist="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1111
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v1, :cond_a7

    .line 1112
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", blockReason="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blockReason:I

    invoke-static {v2, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->-$$Nest$mgetFailureReasonString(Lcom/android/server/wifi/WifiBlocklistMonitor;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1113
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", lastRssi="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->lastRssi:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1114
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1115
    iget-wide v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistStartTimeMs:J

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1116
    const-string v2, ", blocklistStartTime="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1117
    iget-wide v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistEndTimeMs:J

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1118
    const-string p0, ", blocklistEndTime="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1120
    :cond_a7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
