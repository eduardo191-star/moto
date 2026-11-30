.class Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public numWifiOff:I

.field public numWifiOffDeferring:I

.field public numWifiOffDeferringTimeout:I

.field public final wifiOffDeferringTimeHistogram:Lcom/android/server/wifi/util/IntCounter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 1656
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1657
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOff:I

    .line 1658
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferring:I

    .line 1659
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    .line 1660
    new-instance p1, Lcom/android/server/wifi/util/IntCounter;

    invoke-direct {p1}, Lcom/android/server/wifi/util/IntCounter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->wifiOffDeferringTimeHistogram:Lcom/android/server/wifi/util/IntCounter;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 1673
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOff:I

    .line 1674
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferring:I

    .line 1675
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    .line 1676
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->wifiOffDeferringTimeHistogram:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;
    .registers 3

    .line 1663
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;-><init>()V

    .line 1665
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOff:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOff:I

    .line 1666
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferring:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferring:I

    .line 1667
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    .line 1668
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->wifiOffDeferringTimeHistogram:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntCounter;->toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiOffMetrics;->wifiOffDeferringTimeHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1681
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "numWifiOff="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1682
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOff:I

    .line 1683
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numWifiOffDeferring="

    .line 1684
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferring:I

    .line 1685
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numWifiOffDeferringTimeout="

    .line 1686
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->numWifiOffDeferringTimeout:I

    .line 1687
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", wifiOffDeferringTimeHistogram="

    .line 1688
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiOffMetrics;->wifiOffDeferringTimeHistogram:Lcom/android/server/wifi/util/IntCounter;

    .line 1689
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1690
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
