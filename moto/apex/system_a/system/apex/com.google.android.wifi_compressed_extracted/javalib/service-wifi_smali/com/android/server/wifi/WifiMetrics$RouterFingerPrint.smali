.class Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

.field public mChannelWidth:I

.field private mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

.field private mIs11AzSupported:Z

.field private mIs11McSupported:Z

.field private mIs11bSupported:Z

.field private mIsBroadcastTwtSupported:Z

.field private mIsEcpsPriorityAccessSupported:Z

.field private mIsFilsSupported:Z

.field private mIsFrameworkInitiatedRoaming:Z

.field private mIsIncorrectlyConfiguredAsHidden:Z

.field private mIsIndividualTwtSupported:Z

.field private mIsMboSupported:Z

.field private mIsOceSupported:Z

.field private mIsPasnSupported:Z

.field private mIsRangingFrameProtectionRequired:Z

.field private mIsRestrictedTwtSupported:Z

.field private mIsSecureHeLtfSupported:Z

.field private mIsTwtRequired:Z

.field private final mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

.field private mSecurityMode:I

.field private mWifiStandard:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method static bridge synthetic -$$Nest$fgetmApType6GHz(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHsRelease(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIs11AzSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11AzSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIs11McSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11McSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIs11bSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11bSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsBroadcastTwtSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsBroadcastTwtSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsEcpsPriorityAccessSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsEcpsPriorityAccessSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsFilsSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFilsSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsFrameworkInitiatedRoaming(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFrameworkInitiatedRoaming:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsIncorrectlyConfiguredAsHidden(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIncorrectlyConfiguredAsHidden:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsIndividualTwtSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIndividualTwtSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsMboSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsMboSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsOceSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsOceSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPasnSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsPasnSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsRangingFrameProtectionRequired(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRangingFrameProtectionRequired:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsRestrictedTwtSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRestrictedTwtSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsSecureHeLtfSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsSecureHeLtfSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsTwtRequired(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsTwtRequired:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRouterFingerPrintProto(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSecurityMode(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mSecurityMode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiStandard(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mWifiStandard:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmApType6GHz(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHsRelease(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIs11AzSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11AzSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIs11McSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11McSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIs11bSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11bSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsBroadcastTwtSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsBroadcastTwtSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsEcpsPriorityAccessSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsEcpsPriorityAccessSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsFilsSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFilsSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsFrameworkInitiatedRoaming(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFrameworkInitiatedRoaming:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsIncorrectlyConfiguredAsHidden(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIncorrectlyConfiguredAsHidden:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsIndividualTwtSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIndividualTwtSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsMboSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsMboSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsOceSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsOceSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsPasnSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsPasnSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsRangingFrameProtectionRequired(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRangingFrameProtectionRequired:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsRestrictedTwtSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRestrictedTwtSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsSecureHeLtfSupported(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsSecureHeLtfSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsTwtRequired(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsTwtRequired:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSecurityMode(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mSecurityMode:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiStandard(Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mWifiStandard:I

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 3

    .line 842
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 843
    new-instance p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    invoke-direct {p1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    const/4 p1, 0x0

    .line 846
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFrameworkInitiatedRoaming:Z

    .line 847
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mSecurityMode:I

    .line 849
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIncorrectlyConfiguredAsHidden:Z

    .line 850
    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mWifiStandard:I

    .line 851
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11bSupported:Z

    .line 852
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsMboSupported:Z

    .line 853
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsOceSupported:Z

    .line 854
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFilsSupported:Z

    .line 855
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIndividualTwtSupported:Z

    .line 856
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsBroadcastTwtSupported:Z

    .line 857
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRestrictedTwtSupported:Z

    .line 858
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsTwtRequired:Z

    .line 859
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11AzSupported:Z

    .line 860
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11McSupported:Z

    .line 861
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsEcpsPriorityAccessSupported:Z

    .line 862
    sget-object v0, Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;->Unknown:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    .line 863
    sget-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_UNKNOWN:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    const/4 v0, -0x1

    .line 864
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mChannelWidth:I

    .line 865
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsPasnSupported:Z

    .line 866
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsSecureHeLtfSupported:Z

    .line 867
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRangingFrameProtectionRequired:Z

    return-void
.end method


# virtual methods
.method public setMaxSupportedLinkSpeedMbps(II)V
    .registers 4

    .line 919
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 920
    :try_start_7
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iput p1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedTxLinkSpeedMbps:I

    .line 921
    iput p2, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedRxLinkSpeedMbps:I

    .line 922
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public setPmkCache(Z)V
    .registers 3

    .line 912
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 913
    :try_start_7
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iput-boolean p1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->pmkCacheEnabled:Z

    .line 914
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 38

    move-object/from16 v0, p0

    .line 870
    const-string v1, ""

    const-string v2, ""

    const-string v3, ""

    const-string v4, ", mChannelWidth"

    const-string v5, ", mHsRelease="

    const-string v6, ", mIsEcpsPriorityAccessSupported="

    const-string v7, ", mApType6Ghz="

    const-string v8, ", mIs11azSupported="

    const-string v9, ", mIs11mcSupported="

    const-string v10, ", mIsTwtRequired="

    const-string v11, ", mIsRestrictedTwtSupported="

    const-string v12, ", mIsBroadcastTwtSupported="

    const-string v13, ", mIsIndividualTwtSupported="

    const-string v14, ", mIsFilsSupported="

    const-string v15, ", mIsOceSupported="

    move-object/from16 v16, v1

    const-string v1, ", mIsMboSupported="

    move-object/from16 v17, v2

    const-string v2, ", mIs11bSupported="

    move-object/from16 v18, v3

    const-string v3, ", mWifiStandard="

    move-object/from16 v19, v4

    const-string v4, ", mIsIncorrectlyConfiguredAsHidden="

    move-object/from16 v20, v5

    const-string v5, ", mIsFrameworkInitiatedRoaming="

    move-object/from16 v21, v6

    const-string v6, ", mMaxSupportedRxLinkSpeedMbps="

    move-object/from16 v22, v7

    const-string v7, ", mMaxSupportedTxLinkSpeedMbps="

    move-object/from16 v23, v8

    const-string v8, ", mPmkCache="

    move-object/from16 v24, v9

    const-string v9, ", mOcspType="

    move-object/from16 v25, v10

    const-string v10, ", mAuthPhase2Method="

    move-object/from16 v26, v11

    const-string v11, ", mEapMethod="

    move-object/from16 v27, v12

    const-string v12, ", mSupportsIpv6="

    move-object/from16 v28, v13

    const-string v13, ", mRouterTechnology="

    move-object/from16 v29, v14

    const-string v14, ", mHidden="

    move-object/from16 v30, v15

    const-string v15, ", mAuthentication="

    move-object/from16 v31, v1

    const-string v1, ", mDtim="

    move-object/from16 v32, v2

    const-string v2, ", mChannelInfo="

    move-object/from16 v33, v3

    const-string v3, "mConnectionEvent.roamType="

    move-object/from16 v34, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v35, v5

    .line 871
    iget-object v5, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v5}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5

    move-object/from16 v36, v6

    .line 872
    :try_start_7a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v3, v3, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->roamType:I

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 873
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->channelInfo:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 874
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->dtim:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 875
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authentication:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 876
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget-boolean v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->hidden:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 877
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->routerTechnology:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 878
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget-boolean v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->supportsIpv6:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 879
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->eapMethod:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 880
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->authPhase2Method:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->ocspType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 882
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget-boolean v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->pmkCacheEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 883
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedTxLinkSpeedMbps:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 885
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v36

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mRouterFingerPrintProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$RouterFingerPrint;->maxSupportedRxLinkSpeedMbps:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 887
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v35

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFrameworkInitiatedRoaming:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 888
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v34

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIncorrectlyConfiguredAsHidden:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 889
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v33

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mWifiStandard:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 890
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v32

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11bSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 891
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v31

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsMboSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 892
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v30

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsOceSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 893
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v29

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsFilsSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 894
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v28

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsIndividualTwtSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 895
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v27

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsBroadcastTwtSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 896
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v26

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRestrictedTwtSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 897
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v25

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsTwtRequired:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 898
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v24

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11McSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 899
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v23

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIs11AzSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 900
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v22

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 901
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v21

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsEcpsPriorityAccessSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 902
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v20

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mHsRelease:Lcom/android/server/wifi/hotspot2/NetworkDetail$HSRelease;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 903
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v19

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mChannelWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 904
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v18

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsPasnSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 905
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v17

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsSecureHeLtfSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 906
    new-instance v1, Ljava/lang/StringBuilder;

    move-object/from16 v2, v16

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, v0, Lcom/android/server/wifi/WifiMetrics$RouterFingerPrint;->mIsRangingFrameProtectionRequired:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 907
    monitor-exit v5
    :try_end_2f0
    .catchall {:try_start_7a .. :try_end_2f0} :catchall_2f5

    .line 908
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catchall_2f5
    move-exception v0

    .line 907
    :try_start_2f6
    monitor-exit v5
    :try_end_2f7
    .catchall {:try_start_2f6 .. :try_end_2f7} :catchall_2f5

    throw v0
.end method
