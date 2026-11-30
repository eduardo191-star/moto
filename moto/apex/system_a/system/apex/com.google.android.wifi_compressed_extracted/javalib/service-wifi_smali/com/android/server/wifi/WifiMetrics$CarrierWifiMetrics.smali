.class Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public numConnectionAuthFailure:I

.field public numConnectionNonAuthFailure:I

.field public numConnectionSuccess:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 1736
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1737
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionSuccess:I

    .line 1738
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionAuthFailure:I

    .line 1739
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 1751
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionSuccess:I

    .line 1752
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionAuthFailure:I

    .line 1753
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    return-void
.end method

.method public toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;
    .registers 3

    .line 1742
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;-><init>()V

    .line 1744
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionSuccess:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionSuccess:I

    .line 1745
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionAuthFailure:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionAuthFailure:I

    .line 1746
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    iput p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1758
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "numConnectionSuccess="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1759
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionSuccess:I

    .line 1760
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numConnectionAuthFailure="

    .line 1761
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionAuthFailure:I

    .line 1762
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numConnectionNonAuthFailure"

    .line 1763
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$CarrierWifiMetrics;->numConnectionNonAuthFailure:I

    .line 1764
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1765
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
