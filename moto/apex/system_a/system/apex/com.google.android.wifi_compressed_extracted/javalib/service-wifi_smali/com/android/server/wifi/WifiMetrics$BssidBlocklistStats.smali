.class Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private final mBlockedBssidPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

.field private final mBlockedConfigurationPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

.field public networkSelectionFilteredBssidCount:Lcom/android/server/wifi/util/IntCounter;

.field public numHighMovementConnectionSkipped:I

.field public numHighMovementConnectionStarted:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 987
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 988
    new-instance p1, Lcom/android/server/wifi/util/IntCounter;

    invoke-direct {p1}, Lcom/android/server/wifi/util/IntCounter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->networkSelectionFilteredBssidCount:Lcom/android/server/wifi/util/IntCounter;

    const/4 p1, 0x0

    .line 989
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->numHighMovementConnectionSkipped:I

    .line 990
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->numHighMovementConnectionStarted:I

    .line 991
    new-instance p1, Lcom/android/server/wifi/util/IntCounter;

    invoke-direct {p1}, Lcom/android/server/wifi/util/IntCounter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedBssidPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    .line 992
    new-instance p1, Lcom/android/server/wifi/util/IntCounter;

    invoke-direct {p1}, Lcom/android/server/wifi/util/IntCounter;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedConfigurationPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    return-void
.end method


# virtual methods
.method public incrementBssidBlocklistCount(I)V
    .registers 2

    .line 1007
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedBssidPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/IntCounter;->increment(I)V

    return-void
.end method

.method public incrementWificonfigurationBlocklistCount(I)V
    .registers 2

    .line 1011
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedConfigurationPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/IntCounter;->increment(I)V

    return-void
.end method

.method public toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;
    .registers 4

    .line 995
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;-><init>()V

    .line 996
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->networkSelectionFilteredBssidCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/IntCounter;->toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->networkSelectionFilteredBssidCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 997
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiMetrics;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020031

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->highMovementMultipleScansFeatureEnabled:Z

    .line 999
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->numHighMovementConnectionSkipped:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionSkipped:I

    .line 1000
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->numHighMovementConnectionStarted:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->numHighMovementConnectionStarted:I

    .line 1001
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedBssidPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/IntCounter;->toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->bssidBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    .line 1002
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedConfigurationPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntCounter;->toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BssidBlocklistStats;->wifiConfigBlocklistPerReasonCount:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$Int32Count;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 1016
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1017
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "networkSelectionFilteredBssidCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->networkSelectionFilteredBssidCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1018
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\nmBlockedBssidPerReasonCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedBssidPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1019
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\nmBlockedConfigurationPerReasonCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedConfigurationPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1022
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", highMovementMultipleScansFeatureEnabled="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v2}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiMetrics;)Landroid/content/Context;

    move-result-object v2

    .line 1023
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020031

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1022
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1025
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", numHighMovementConnectionSkipped="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->numHighMovementConnectionSkipped:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1026
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", numHighMovementConnectionStarted="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->numHighMovementConnectionStarted:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1027
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", mBlockedBssidPerReasonCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedBssidPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1028
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", mBlockedConfigurationPerReasonCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$BssidBlocklistStats;->mBlockedConfigurationPerReasonCount:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1030
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
