.class Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mConnected:Z

.field private mEstimatedRxKbps:I

.field private mEstimatedTxKbps:I

.field private mIsStuckDueToUserChoice:Z

.field private mNetworkId:I

.field private mRssi:I

.field private mValidated:Z


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 1088
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 1089
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mNetworkId:I

    return-void
.end method


# virtual methods
.method public getNetworkId()I
    .registers 1

    .line 1102
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mNetworkId:I

    return p0
.end method

.method public setConnected(Z)V
    .registers 2

    .line 1106
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mConnected:Z

    return-void
.end method

.method public setEstimatedRxKbps(I)V
    .registers 2

    .line 1122
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mEstimatedRxKbps:I

    return-void
.end method

.method public setEstimatedTxKbps(I)V
    .registers 2

    .line 1118
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mEstimatedTxKbps:I

    return-void
.end method

.method public setNetworkId(I)V
    .registers 2

    .line 1098
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mNetworkId:I

    return-void
.end method

.method public setRssi(I)V
    .registers 2

    .line 1114
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mRssi:I

    return-void
.end method

.method public setUserChoice(Z)V
    .registers 2

    .line 1126
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mIsStuckDueToUserChoice:Z

    return-void
.end method

.method public setValidated(Z)V
    .registers 2

    .line 1110
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mValidated:Z

    return-void
.end method

.method public toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;
    .registers 3

    .line 1130
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;-><init>()V

    .line 1131
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mConnected:Z

    iput-boolean v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isConnected:Z

    .line 1132
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mValidated:Z

    iput-boolean v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isValidated:Z

    .line 1133
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mRssi:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->lastRssi:I

    .line 1134
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mEstimatedTxKbps:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedTxKbps:I

    .line 1135
    iget v1, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mEstimatedRxKbps:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedRxKbps:I

    .line 1136
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->mIsStuckDueToUserChoice:Z

    iput-boolean p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isStuckDueToUserConnectChoice:Z

    return-object v0
.end method
