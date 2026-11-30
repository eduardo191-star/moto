.class Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mConnectionDurationCellularDataOffMs:I

.field private mConnectionDurationInSufficientThroughputDefaultWifiMs:I

.field private mConnectionDurationInSufficientThroughputMs:I

.field private mConnectionDurationSufficientThroughputMs:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 1034
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 1051
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationCellularDataOffMs:I

    .line 1052
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationSufficientThroughputMs:I

    .line 1053
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputMs:I

    .line 1054
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputDefaultWifiMs:I

    return-void
.end method

.method public incrementDurationCount(IZZZ)V
    .registers 5

    if-nez p3, :cond_8

    .line 1060
    iget p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationCellularDataOffMs:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationCellularDataOffMs:I

    return-void

    :cond_8
    if-eqz p2, :cond_10

    .line 1063
    iget p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationSufficientThroughputMs:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationSufficientThroughputMs:I

    return-void

    .line 1065
    :cond_10
    iget p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputMs:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputMs:I

    if-eqz p4, :cond_1c

    .line 1067
    iget p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputDefaultWifiMs:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputDefaultWifiMs:I

    :cond_1c
    return-void
.end method

.method public toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;
    .registers 3

    .line 1041
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;-><init>()V

    .line 1043
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationSufficientThroughputMs:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeSufficientThroughputMs:I

    .line 1044
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputMs:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputMs:I

    .line 1045
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputDefaultWifiMs:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeInsufficientThroughputDefaultWifiMs:I

    .line 1047
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationCellularDataOffMs:I

    iput p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionDurationStats;->totalTimeCellularDataOffMs:I

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1075
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "connectionDurationSufficientThroughputMs="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1076
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationSufficientThroughputMs:I

    .line 1077
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", connectionDurationInSufficientThroughputMs="

    .line 1078
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputMs:I

    .line 1079
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", connectionDurationInSufficientThroughputDefaultWifiMs="

    .line 1080
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationInSufficientThroughputDefaultWifiMs:I

    .line 1081
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", connectionDurationCellularDataOffMs="

    .line 1082
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionDurationStats;->mConnectionDurationCellularDataOffMs:I

    .line 1083
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1084
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
