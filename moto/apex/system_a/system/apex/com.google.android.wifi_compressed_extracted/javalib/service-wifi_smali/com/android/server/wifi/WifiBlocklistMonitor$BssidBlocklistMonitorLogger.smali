.class Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;
.super Ljava/lang/Object;
.source "WifiBlocklistMonitor.java"


# instance fields
.field private mBufferSize:I

.field private mLogBuffer:Ljava/util/LinkedList;

.field final synthetic this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiBlocklistMonitor;I)V
    .registers 3

    .line 1000
    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 997
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mLogBuffer:Ljava/util/LinkedList;

    .line 1001
    iput p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mBufferSize:I

    return-void
.end method

.method private createStringBuilderWithLogTime()Ljava/lang/StringBuilder;
    .registers 5

    .line 1026
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1027
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1028
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-static {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiBlocklistMonitor;)Lcom/android/server/wifi/Clock;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1029
    const-string p0, "logTime="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method private logInternal(Ljava/lang/String;)V
    .registers 3

    .line 1034
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mLogBuffer:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1035
    iget-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mLogBuffer:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    iget v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mBufferSize:I

    if-le p1, v0, :cond_14

    .line 1036
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mLogBuffer:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    :cond_14
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 1046
    const-string v0, "WifiBlocklistMonitor - Bssid blocklist logs begin ----"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1047
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mLogBuffer:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1048
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_b

    .line 1050
    :cond_1b
    const-string v0, "List of SSIDs to never block:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1051
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->this$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    invoke-static {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->-$$Nest$fgetmSsidsAllowlistForNetworkSelection(Lcom/android/server/wifi/WifiBlocklistMonitor;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiSsid;

    .line 1052
    invoke-virtual {v0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_2a

    .line 1054
    :cond_3e
    const-string p0, "WifiBlocklistMonitor - Bssid blocklist logs end ----"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public log(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 1020
    :cond_3
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->createStringBuilderWithLogTime()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1021
    const-string v1, " "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1022
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->logInternal(Ljava/lang/String;)V

    return-void
.end method

.method public logBssidUnblocked(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;Ljava/lang/String;)V
    .registers 6

    if-eqz p1, :cond_3d

    .line 1006
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-nez v0, :cond_7

    goto :goto_3d

    .line 1009
    :cond_7
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->createStringBuilderWithLogTime()Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1010
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", Bssid unblocked, Reason="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1011
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, ", Unblocked BssidStatus={"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1012
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->logInternal(Ljava/lang/String;)V

    :cond_3d
    :goto_3d
    return-void
.end method

.method public size()I
    .registers 1

    .line 1042
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->mLogBuffer:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->size()I

    move-result p0

    return p0
.end method
