.class Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field mNetworkMap:Ljava/util/Map;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 7156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7158
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder;->mNetworkMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method clear()V
    .registers 1

    .line 7176
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder;->mNetworkMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method put(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 8

    .line 7161
    new-instance v0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;-><init>()V

    .line 7163
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->meteredOverride:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_d

    move p2, v3

    goto :goto_11

    :cond_d
    const/4 v4, 0x2

    if-ne v1, v4, :cond_11

    move p2, v2

    .line 7168
    :cond_11
    :goto_11
    iput-boolean p2, v0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;->isMetered:Z

    if-eqz v1, :cond_16

    move v2, v3

    .line 7169
    :cond_16
    iput-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;->isMeteredOverrideSet:Z

    .line 7171
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    iput-boolean p2, v0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;->isFromSuggestion:Z

    .line 7172
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder;->mNetworkMap:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method toProto(Z)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;
    .registers 6

    .line 7180
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;-><init>()V

    .line 7181
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder;->mNetworkMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;

    .line 7182
    iget-boolean v2, v1, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;->isFromSuggestion:Z

    if-eq v2, p1, :cond_20

    goto :goto_f

    .line 7185
    :cond_20
    iget-boolean v2, v1, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;->isMetered:Z

    if-eqz v2, :cond_2b

    .line 7186
    iget v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numMetered:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numMetered:I

    goto :goto_31

    .line 7188
    :cond_2b
    iget v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numUnmetered:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numUnmetered:I

    .line 7190
    :goto_31
    iget-boolean v1, v1, Lcom/android/server/wifi/WifiMetrics$MeteredNetworkStatsBuilder$MeteredDetail;->isMeteredOverrideSet:Z

    if-eqz v1, :cond_f

    if-eqz v2, :cond_3e

    .line 7192
    iget v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideMetered:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideMetered:I

    goto :goto_f

    .line 7194
    :cond_3e
    iget v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideUnmetered:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$MeteredNetworkStats;->numOverrideUnmetered:I

    goto :goto_f

    :cond_45
    return-object v0
.end method
