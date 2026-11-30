.class Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mAuthType:I

.field private mCarrierId:I

.field private mConfigBssid:Ljava/lang/String;

.field private mConfigSsid:Ljava/lang/String;

.field final mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

.field private mEapType:I

.field private mHasEverConnected:Z

.field private mIsCarrierWifi:Z

.field private mIsOobPseudonymEnabled:Z

.field private mL2ConnectingDuration:J

.field private mL3ConnectingDuration:J

.field private mPasspointRoamingType:I

.field private mPhase2Method:I

.field private mRole:I

.field mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

.field private mScreenOn:Z

.field private mTofuConnectionState:I

.field private mTrigger:I

.field private mUid:I

.field private mWifiState:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAuthType(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mAuthType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCarrierId(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mCarrierId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmConfigBssid(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigBssid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConfigSsid(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigSsid:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEapType(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mEapType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasEverConnected(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mHasEverConnected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsCarrierWifi(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsCarrierWifi:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsOobPseudonymEnabled(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsOobPseudonymEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmL2ConnectingDuration(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mL2ConnectingDuration:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmL3ConnectingDuration(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mL3ConnectingDuration:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmPasspointRoamingType(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mPasspointRoamingType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPhase2Method(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mPhase2Method:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRole(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRole:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTofuConnectionState(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mTofuConnectionState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTrigger(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mTrigger:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUid(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmAuthType(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mAuthType:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCarrierId(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mCarrierId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmConfigBssid(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigBssid:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEapType(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mEapType:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasEverConnected(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mHasEverConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsOobPseudonymEnabled(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsOobPseudonymEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmL2ConnectingDuration(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mL2ConnectingDuration:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmL3ConnectingDuration(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mL3ConnectingDuration:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPasspointRoamingType(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mPasspointRoamingType:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPhase2Method(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mPhase2Method:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRole(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRole:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScreenOn(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mScreenOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTrigger(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mTrigger:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUid(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mUid:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiState(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mWifiState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateFromWifiConfiguration(Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->updateFromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 4

    .line 1346
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1347
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    .line 1348
    new-instance v1, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;-><init>(Lcom/android/server/wifi/WifiMetrics;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    .line 1349
    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->routerFingerprint:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    .line 1350
    const-string p1, "<NULL>"

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigSsid:Ljava/lang/String;

    .line 1351
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigBssid:Ljava/lang/String;

    const/4 p1, 0x0

    .line 1352
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mWifiState:I

    .line 1353
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mScreenOn:Z

    .line 1354
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsCarrierWifi:Z

    .line 1355
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsOobPseudonymEnabled:Z

    return-void
.end method

.method private updateFromWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 1599
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    if-eqz p1, :cond_c9

    .line 1602
    :try_start_9
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    iget-boolean v2, p1, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    iput-boolean v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->hidden:Z

    .line 1607
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->dtimInterval:I

    if-lez v1, :cond_25

    .line 1608
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->dtimInterval:I

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->dtim:I

    goto :goto_25

    :catchall_22
    move-exception p0

    goto/16 :goto_cb

    .line 1611
    :cond_25
    :goto_25
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-eq v1, v2, :cond_2d

    .line 1612
    iput-boolean v3, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsCarrierWifi:Z

    .line 1615
    :cond_2d
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigSsid:Ljava/lang/String;

    const/4 v1, 0x0

    .line 1618
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_42

    .line 1619
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    iput v3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    goto :goto_58

    .line 1621
    :cond_42
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isEnterprise()Z

    move-result v1
    :try_end_46
    .catchall {:try_start_9 .. :try_end_46} :catchall_22

    .line 1625
    iget-object v3, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    if-eqz v1, :cond_51

    .line 1622
    :try_start_4a
    invoke-static {v3}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    goto :goto_58

    .line 1625
    :cond_51
    invoke-static {v3}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    const/4 v3, 0x2

    iput v3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    .line 1628
    :goto_58
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v3

    iput-boolean v3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->passpoint:Z

    .line 1629
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    iget-boolean v3, p1, Landroid/net/wifi/WifiConfiguration;->isHomeProviderNetwork:Z

    iput-boolean v3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->isPasspointHomeProvider:Z

    .line 1633
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v1

    if-eqz v1, :cond_7d

    .line 1635
    iget-object v3, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v3, p0, v1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$mupdateMetricsFromScanResult(Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;Landroid/net/wifi/ScanResult;)V

    .line 1637
    :cond_7d
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v1

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    if-ne v1, v2, :cond_c3

    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v1, :cond_c3

    .line 1640
    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getEapMethod()I

    move-result v1

    .line 1641
    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v2}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->this$0:Lcom/android/server/wifi/WifiMetrics;

    .line 1642
    invoke-static {v3, v1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$mgetEapMethodProto(Lcom/android/server/wifi/WifiMetrics;I)I

    move-result v1

    iput v1, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->eapMethod:I

    .line 1643
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getPhase2Method()I

    move-result v1

    .line 1644
    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v2}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v2

    .line 1645
    invoke-static {v1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$smgetAuthPhase2MethodProto(I)I

    move-result v1

    iput v1, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authPhase2Method:I

    .line 1646
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v1}, Landroid/net/wifi/WifiEnterpriseConfig;->getOcsp()I

    move-result v1

    .line 1647
    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-static {v2}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->-$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->this$0:Lcom/android/server/wifi/WifiMetrics;

    .line 1648
    invoke-static {v3, v1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$mgetOcspTypeProto(Lcom/android/server/wifi/WifiMetrics;I)I

    move-result v1

    iput v1, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->ocspType:I

    .line 1650
    :cond_c3
    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->convertTofuConnectionStateToProto(Landroid/net/wifi/WifiConfiguration;)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mTofuConnectionState:I

    .line 1652
    :cond_c9
    monitor-exit v0

    return-void

    :goto_cb
    monitor-exit v0
    :try_end_cc
    .catchall {:try_start_4a .. :try_end_cc} :catchall_22

    throw p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 18

    move-object/from16 v0, p0

    .line 1359
    const-string v1, ", uid="

    const-string v2, ", isOobPseudonymEnabled="

    const-string v3, ", isCarrierWifi="

    const-string v4, ", isFirstConnectionAfterBoot="

    const-string v5, ", isOsuProvisioned="

    const-string v6, ", numConsecutiveConnectionFailure="

    const-string v7, ", numBssidInBlocklist="

    const-string v8, "UnrecognizedNominator("

    const-string v9, ", useAggressiveMac="

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "startTime="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1361
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    .line 1362
    iget-object v12, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v12}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v12

    monitor-enter v12

    .line 1363
    :try_start_26
    iget-object v13, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget-wide v13, v13, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeMillis:J

    invoke-virtual {v11, v13, v14}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1364
    iget-object v13, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget-wide v13, v13, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->startTimeMillis:J

    const-wide/16 v15, 0x0

    cmp-long v13, v13, v15

    if-nez v13, :cond_40

    .line 1365
    const-string v11, "            <null>"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_47

    :catchall_3d
    move-exception v0

    goto/16 :goto_348

    .line 1367
    :cond_40
    invoke-static {v11}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1369
    :goto_47
    const-string v11, ", SSID="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1370
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigSsid:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1371
    const-string v11, ", BSSID="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1372
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConfigBssid:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1373
    const-string v11, ", durationMillis="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1374
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v11, v11, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->durationTakenToConnectMillis:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1375
    const-string v11, ", roamType="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1376
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v11, v11, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->roamType:I

    const/4 v14, 0x3

    const/4 v15, 0x2

    const/4 v13, 0x1

    if-eq v11, v13, :cond_9d

    if-eq v11, v15, :cond_97

    if-eq v11, v14, :cond_91

    const/4 v14, 0x4

    if-eq v11, v14, :cond_8b

    const/4 v14, 0x5

    if-eq v11, v14, :cond_85

    .line 1393
    const-string v11, "ROAM_UNKNOWN"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a2

    .line 1390
    :cond_85
    const-string v11, "ROAM_UNRELATED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a2

    .line 1387
    :cond_8b
    const-string v11, "ROAM_USER_SELECTED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a2

    .line 1384
    :cond_91
    const-string v11, "ROAM_ENTERPRISE"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a2

    .line 1381
    :cond_97
    const-string v11, "ROAM_DBDC"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a2

    .line 1378
    :cond_9d
    const-string v11, "ROAM_NONE"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1395
    :goto_a2
    const-string v11, ", connectionResult="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1396
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v11, v11, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionResult:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1397
    const-string v11, ", level2FailureCode="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1398
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v11, v11, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureCode:I

    packed-switch v11, :pswitch_data_34a

    .line 1439
    const-string v11, "UNKNOWN"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1436
    :pswitch_c0
    const-string v11, "FAILURE_NO_RESPONSE"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1433
    :pswitch_c6
    const-string v11, "FAILURE_NETWORK_NOT_FOUND"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1430
    :pswitch_cc
    const-string v11, "ASSOCIATION_TIMED_OUT"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1427
    :pswitch_d2
    const-string v11, "DHCP"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1424
    :pswitch_d8
    const-string v11, "ROAM_TIMEOUT"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1421
    :pswitch_de
    const-string v11, "REDUNDANT_CONNECTION_ATTEMPT"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1418
    :pswitch_e4
    const-string v11, "NEW_CONNECTION_ATTEMPT"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1415
    :pswitch_ea
    const-string v11, "NETWORK_DISCONNECTION"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1412
    :pswitch_f0
    const-string v11, "CONNECT_NETWORK_FAILED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1409
    :pswitch_f6
    const-string v11, "SSID_TEMP_DISABLED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1406
    :pswitch_fc
    const-string v11, "AUTHENTICATION_FAILURE"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1403
    :pswitch_102
    const-string v11, "ASSOCIATION_REJECTION"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_10d

    .line 1400
    :pswitch_108
    const-string v11, "NONE"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1442
    :goto_10d
    const-string v11, ", connectivityLevelFailureCode="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1443
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v11, v11, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectivityLevelFailureCode:I

    if-eq v11, v13, :cond_138

    if-eq v11, v15, :cond_132

    const/4 v14, 0x3

    if-eq v11, v14, :cond_12c

    const/4 v14, 0x4

    if-eq v11, v14, :cond_126

    .line 1457
    const-string v11, "UNKNOWN"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13d

    .line 1454
    :cond_126
    const-string v11, "UNWANTED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13d

    .line 1451
    :cond_12c
    const-string v11, "NO_INTERNET"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13d

    .line 1448
    :cond_132
    const-string v11, "DHCP"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13d

    .line 1445
    :cond_138
    const-string v11, "NONE"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1460
    :goto_13d
    const-string v11, ", signalStrength="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1461
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v11, v11, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->signalStrength:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1462
    const-string v11, ", wifiState="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1463
    iget v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mWifiState:I

    if-eq v11, v13, :cond_169

    if-eq v11, v15, :cond_163

    const/4 v14, 0x3

    if-eq v11, v14, :cond_15d

    .line 1474
    const-string v11, "WIFI_UNKNOWN"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_16e

    .line 1471
    :cond_15d
    const-string v11, "WIFI_ASSOCIATED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_16e

    .line 1468
    :cond_163
    const-string v11, "WIFI_DISCONNECTED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_16e

    .line 1465
    :cond_169
    const-string v11, "WIFI_DISABLED"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1477
    :goto_16e
    const-string v11, ", screenOn="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1478
    iget-boolean v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mScreenOn:Z

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1479
    const-string v11, ", mRouterFingerprint="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1480
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mRouterFingerPrint:Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;

    invoke-virtual {v11}, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1481
    const-string v11, ", useRandomizedMac="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1482
    iget-object v11, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget-boolean v11, v11, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useRandomizedMac:Z

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1483
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget-boolean v9, v9, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->useAggressiveMac:Z

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1484
    const-string v9, ", connectionNominator="

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1485
    iget-object v9, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v9, v9, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionNominator:I

    packed-switch v9, :pswitch_data_368

    .line 1517
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v8, v8, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->connectionNominator:I

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1514
    :pswitch_1ca
    const-string v8, "NOMINATOR_OPEN_NETWORK_AVAILABLE"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1511
    :pswitch_1d0
    const-string v8, "NOMINATOR_SAVED_USER_CONNECT_CHOICE"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1508
    :pswitch_1d6
    const-string v8, "NOMINATOR_SPECIFIER"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1505
    :pswitch_1dc
    const-string v8, "NOMINATOR_EXTERNAL_SCORED"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1502
    :pswitch_1e2
    const-string v8, "NOMINATOR_CARRIER"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1499
    :pswitch_1e8
    const-string v8, "NOMINATOR_PASSPOINT"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1496
    :pswitch_1ee
    const-string v8, "NOMINATOR_SUGGESTION"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1493
    :pswitch_1f4
    const-string v8, "NOMINATOR_SAVED"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1490
    :pswitch_1fa
    const-string v8, "NOMINATOR_MANUAL"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_205

    .line 1487
    :pswitch_200
    const-string v8, "NOMINATOR_UNKNOWN"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1520
    :goto_205
    const-string v8, ", networkSelectorExperimentId="

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1521
    iget-object v8, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v8, v8, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkSelectorExperimentId:I

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1522
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v7, v7, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numBssidInBlocklist:I

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1523
    const-string v7, ", level2FailureReason="

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1524
    iget-object v7, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v7, v7, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->level2FailureReason:I

    if-eq v7, v13, :cond_258

    if-eq v7, v15, :cond_252

    const/4 v14, 0x3

    if-eq v7, v14, :cond_24c

    const/4 v14, 0x4

    if-eq v7, v14, :cond_246

    const/4 v8, 0x6

    if-eq v7, v8, :cond_240

    .line 1541
    const-string v7, "FAILURE_REASON_UNKNOWN"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25d

    .line 1538
    :cond_240
    const-string v7, "DISCONNECTION_NON_LOCAL"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25d

    .line 1535
    :cond_246
    const-string v7, "AUTH_FAILURE_EAP_FAILURE"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25d

    .line 1532
    :cond_24c
    const-string v7, "AUTH_FAILURE_WRONG_PSWD"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25d

    .line 1529
    :cond_252
    const-string v7, "AUTH_FAILURE_TIMEOUT"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25d

    .line 1526
    :cond_258
    const-string v7, "AUTH_FAILURE_NONE"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1544
    :goto_25d
    const-string v7, ", networkType="

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1545
    iget-object v7, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v7, v7, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkType:I

    packed-switch v7, :pswitch_data_380

    goto :goto_299

    .line 1568
    :pswitch_26a
    const-string v7, "TYPE_WAPI"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_299

    .line 1565
    :pswitch_270
    const-string v7, "TYPE_OPEN"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_299

    .line 1562
    :pswitch_276
    const-string v7, "TYPE_OWE"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_299

    .line 1559
    :pswitch_27c
    const-string v7, "TYPE_EAP"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_299

    .line 1556
    :pswitch_282
    const-string v7, "TYPE_PASSPOINT"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_299

    .line 1553
    :pswitch_288
    const-string v7, "TYPE_WPA3"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_299

    .line 1550
    :pswitch_28e
    const-string v7, "TYPE_WPA2"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_299

    .line 1547
    :pswitch_294
    const-string v7, "TYPE_UNKNOWN"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1571
    :goto_299
    const-string v7, ", networkCreator="

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1572
    iget-object v7, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v7, v7, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->networkCreator:I

    if-eqz v7, :cond_2b5

    if-eq v7, v13, :cond_2af

    if-eq v7, v15, :cond_2a9

    goto :goto_2ba

    .line 1580
    :cond_2a9
    const-string v7, "CREATOR_CARRIER"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2ba

    .line 1577
    :cond_2af
    const-string v7, "CREATOR_USER"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2ba

    .line 1574
    :cond_2b5
    const-string v7, "CREATOR_UNKNOWN"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1583
    :goto_2ba
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v6, v6, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->numConsecutiveConnectionFailure:I

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1585
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget-boolean v5, v5, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isOsuProvisioned:Z

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1586
    const-string v5, " interfaceName="

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget-object v5, v5, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceName:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1587
    const-string v5, " interfaceRole="

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget v5, v5, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->interfaceRole:I

    .line 1588
    invoke-static {v5}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$smclientRoleEnumToString(I)Ljava/lang/String;

    move-result-object v5

    .line 1587
    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1589
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mConnectionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;

    iget-boolean v4, v4, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$ConnectionEvent;->isFirstConnectionAfterBoot:Z

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1591
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsCarrierWifi:Z

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1592
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mIsOobPseudonymEnabled:Z

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1593
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Lcom/android/server/wifi/WifiMetrics$ConnectionEvent;->mUid:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1594
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    monitor-exit v12

    return-object v0

    .line 1595
    :goto_348
    monitor-exit v12
    :try_end_349
    .catchall {:try_start_26 .. :try_end_349} :catchall_3d

    throw v0

    :pswitch_data_34a
    .packed-switch 0x1
        :pswitch_108
        :pswitch_102
        :pswitch_fc
        :pswitch_f6
        :pswitch_f0
        :pswitch_ea
        :pswitch_e4
        :pswitch_de
        :pswitch_d8
        :pswitch_d2
        :pswitch_cc
        :pswitch_c6
        :pswitch_c0
    .end packed-switch

    :pswitch_data_368
    .packed-switch 0x0
        :pswitch_200
        :pswitch_1fa
        :pswitch_1f4
        :pswitch_1ee
        :pswitch_1e8
        :pswitch_1e2
        :pswitch_1dc
        :pswitch_1d6
        :pswitch_1d0
        :pswitch_1ca
    .end packed-switch

    :pswitch_data_380
    .packed-switch 0x0
        :pswitch_294
        :pswitch_28e
        :pswitch_288
        :pswitch_282
        :pswitch_27c
        :pswitch_276
        :pswitch_270
        :pswitch_26a
    .end packed-switch
.end method
