.class Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public final maxClientSettingWhenReachHistogram:Lcom/android/server/wifi/util/IntCounter;

.field public numClientControlByUserResetToDefault:I

.field public numMaxClientSettingResetToDefault:I

.field public numSecurityTypeResetToDefault:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 1694
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1696
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    .line 1698
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    .line 1700
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    .line 1702
    new-instance p1, Lcom/android/server/wifi/util/IntCounter;

    invoke-direct {p1}, Lcom/android/server/wifi/util/IntCounter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:Lcom/android/server/wifi/util/IntCounter;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 1715
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    .line 1716
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    .line 1717
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    .line 1718
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;
    .registers 3

    .line 1705
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;-><init>()V

    .line 1707
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    .line 1708
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    .line 1709
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    .line 1710
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntCounter;->toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1723
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "numSecurityTypeResetToDefault="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1724
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numSecurityTypeResetToDefault:I

    .line 1725
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numMaxClientSettingResetToDefault="

    .line 1726
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numMaxClientSettingResetToDefault:I

    .line 1727
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numClientControlByUserResetToDefault="

    .line 1728
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->numClientControlByUserResetToDefault:I

    .line 1729
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxClientSettingWhenReachHistogram="

    .line 1730
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$SoftApConfigLimitationMetrics;->maxClientSettingWhenReachHistogram:Lcom/android/server/wifi/util/IntCounter;

    .line 1731
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1732
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
