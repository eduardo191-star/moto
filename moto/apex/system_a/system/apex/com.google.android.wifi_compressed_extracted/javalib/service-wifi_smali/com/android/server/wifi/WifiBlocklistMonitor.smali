.class public Lcom/android/server/wifi/WifiBlocklistMonitor;
.super Ljava/lang/Object;
.source "WifiBlocklistMonitor.java"


# static fields
.field private static final ABNORMAL_DISCONNECT_RESET_TIME_MS:J

.field private static final FAILURE_COUNT_DISABLE_THRESHOLD:[I

.field public static final NUM_CONSECUTIVE_FAILURES_PER_NETWORK_EXP_BACKOFF:I = 0x5


# instance fields
.field private mAffiliatedBssidMap:Ljava/util/Map;

.field private mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

.field private final mBssidDisableReasons:Ljava/util/Map;

.field private mBssidStatusMap:Ljava/util/Map;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

.field private final mContext:Landroid/content/Context;

.field private final mDisableReasonInfo:Landroid/util/SparseArray;

.field private mDisabledSsids:Ljava/util/Set;

.field private mFailureCountDisableThresholdArrayInitialized:Z

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

.field private final mScoringParams:Lcom/android/server/wifi/ScoringParams;

.field private mSsidAllowlistMap:Ljava/util/Map;

.field private mSsidsAllowlistForNetworkSelection:Ljava/util/Set;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method public static synthetic $r8$lambda$5geQTbQ1FiOGG1ftiaguZvToeGs(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;Ljava/util/Map$Entry;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->lambda$clearBssidBlocklistForSsid$3(Ljava/lang/String;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$A51zgH8k6KojR8bmEGJlH3h6560(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Ljava/lang/String;
    .registers 1

    .line 939
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$AJa93l_Ksz98Vxz9bXgBHpd15rQ(Ljava/util/Set;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Z
    .registers 2

    .line 937
    iget-object p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$LtjA6MPCKZrGgCe9GBa8QxKIc1I(Ljava/util/Set;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Z
    .registers 3

    .line 801
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v0, :cond_e

    iget-object p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$VCrpNaqbTWxLypEfJdMlxiuOjy8(Ljava/io/PrintWriter;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)V
    .registers 2

    .line 306
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_CHoKAg_UyffsJpG9Q57P-NhjNg(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)I
    .registers 4

    .line 938
    iget-wide v0, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistEndTimeMs:J

    iget-wide p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistEndTimeMs:J

    sub-long/2addr v0, p0

    long-to-int p0, v0

    return p0
.end method

.method public static synthetic $r8$lambda$dvsP5WqKPE3wTqUe5wQK4_Prrx8(Ljava/lang/String;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Z
    .registers 3

    .line 840
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v0, :cond_e

    iget-object p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$nA8-aMYWmzkB1IF_QTiK83vkP2I(Lcom/android/server/wifi/WifiBlocklistMonitor;JLjava/util/stream/Stream$Builder;Ljava/util/Map$Entry;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiBlocklistMonitor;->lambda$updateAndGetBssidBlocklistInternal$9(JLjava/util/stream/Stream$Builder;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$o997uwjLx7ELkVUzg_HMhS3GW7o(Ljava/lang/String;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Z
    .registers 2

    .line 793
    iget-object p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$oDoTI-pJRq_6ISOv3poh7gj7DvA(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Ljava/lang/String;
    .registers 1

    .line 827
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$t08Ul4caQvzOegpeo9hlYv-AhI8(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Ljava/lang/Integer;
    .registers 1

    .line 841
    iget p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blockReason:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vlyI_DXzs3Qy2msHPn2jmhQc_xA(ILjava/util/Map$Entry;)Z
    .registers 2

    .line 439
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    iget p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blockReason:I

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$xxVEL8Bd6MxlYss-6LtmwG7syAw(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/List;)V
    .registers 4

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/WifiBlocklistMonitor;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSsidsAllowlistForNetworkSelection(Lcom/android/server/wifi/WifiBlocklistMonitor;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidsAllowlistForNetworkSelection:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/WifiBlocklistMonitor;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetFailureReasonString(Lcom/android/server/wifi/WifiBlocklistMonitor;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getFailureReasonString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0xf

    .line 120
    new-array v0, v0, [I

    sput-object v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->FAILURE_COUNT_DISABLE_THRESHOLD:[I

    const-wide/32 v0, 0xa4cb80

    .line 122
    sput-wide v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->ABNORMAL_DISCONNECT_RESET_TIME_MS:J

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiConnectivityHelper;Lcom/android/server/wifi/WifiLastResortWatchdog;Lcom/android/server/wifi/Clock;Lcom/android/wifi/x/android/util/LocalLog;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/ScoringParams;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiGlobals;)V
    .registers 14

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 121
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mFailureCountDisableThresholdArrayInitialized:Z

    .line 139
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->buildBssidDisableReasons()Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidDisableReasons:Ljava/util/Map;

    .line 144
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    .line 145
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisabledSsids:Ljava/util/Set;

    .line 148
    new-instance v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    const/16 v2, 0x3c

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;I)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    .line 152
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidAllowlistMap:Ljava/util/Map;

    .line 153
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidsAllowlistForNetworkSelection:Ljava/util/Set;

    .line 158
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mVerboseLoggingEnabled:Z

    .line 212
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mAffiliatedBssidMap:Ljava/util/Map;

    .line 261
    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 262
    iput-object p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    .line 263
    iput-object p3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    .line 264
    iput-object p4, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    .line 265
    iput-object p5, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 266
    iput-object p6, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 267
    iput-object p7, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    .line 268
    sget-object p1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->DISABLE_REASON_INFOS:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    .line 269
    iput-object p8, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 270
    iput-object p9, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 271
    iput-object p10, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 272
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->loadCustomConfigsForDisableReasonInfos()V

    return-void
.end method

.method private addToBlocklist(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;JII)V
    .registers 8

    .line 315
    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->setAsBlocked(JII)V

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiBlocklistMonitor addToBlocklist: bssid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ssid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", networkId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->networkId:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", durationMs="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", reason="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    invoke-direct {p0, p4}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getFailureReasonString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", rssi="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 316
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method private buildBssidDisableReasons()Ljava/util/Map;
    .registers 7

    .line 162
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const/4 v1, 0x0

    .line 163
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v4, "REASON_AP_UNABLE_TO_HANDLE_NEW_STA"

    invoke-direct {v3, p0, v4, v1, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    .line 165
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_NETWORK_VALIDATION_FAILURE"

    invoke-direct {v4, p0, v5, v2, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x2

    .line 167
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_WRONG_PASSWORD"

    invoke-direct {v4, p0, v5, v1, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x3

    .line 169
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_EAP_FAILURE"

    invoke-direct {v4, p0, v5, v2, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x4

    .line 171
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_ASSOCIATION_REJECTION"

    invoke-direct {v4, p0, v5, v2, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x5

    .line 173
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_ASSOCIATION_TIMEOUT"

    invoke-direct {v4, p0, v5, v2, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x6

    .line 175
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_AUTHENTICATION_FAILURE"

    invoke-direct {v4, p0, v5, v2, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x7

    .line 177
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_DHCP_FAILURE"

    invoke-direct {v4, p0, v5, v2, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0x8

    .line 179
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_ABNORMAL_DISCONNECT"

    invoke-direct {v4, p0, v5, v2, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0x9

    .line 181
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_FRAMEWORK_DISCONNECT_MBO_OCE"

    invoke-direct {v4, p0, v5, v1, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0xa

    .line 183
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_FRAMEWORK_DISCONNECT_FAST_RECONNECT"

    invoke-direct {v4, p0, v5, v1, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0xb

    .line 185
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_FRAMEWORK_DISCONNECT_CONNECTED_SCORE"

    invoke-direct {v4, p0, v5, v2, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0xc

    .line 189
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_NONLOCAL_DISCONNECT_CONNECTING"

    invoke-direct {v4, p0, v5, v2, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0xd

    .line 191
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v5, "REASON_FAILURE_NO_RESPONSE"

    invoke-direct {v4, p0, v5, v2, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v2, 0xe

    .line 193
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    const-string v4, "REASON_APP_DISALLOW"

    invoke-direct {v3, p0, v4, v1, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;ZZ)V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private calculateDisableEndTime(Landroid/net/wifi/WifiConfiguration;I)J
    .registers 7

    .line 1426
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getNetworkSelectionDisableTimeoutMillis(I)I

    move-result p2

    int-to-long v0, p2

    .line 1427
    iget-object p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object p1

    .line 1428
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRecentStats()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move-result-object p1

    const/16 p2, 0x9

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p1

    add-int/lit8 p1, p1, -0x5

    const/4 p2, 0x0

    :goto_1a
    if-ge p2, p1, :cond_33

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    .line 1432
    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getWifiConfigMaxDisableDurationMs()J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-lez v2, :cond_30

    .line 1433
    iget-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->getWifiConfigMaxDisableDurationMs()J

    move-result-wide v0

    goto :goto_33

    :cond_30
    add-int/lit8 p2, p2, 0x1

    goto :goto_1a

    .line 1437
    :cond_33
    :goto_33
    iget-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1438
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->getWifiConfigMaxDisableDurationMs()J

    move-result-wide v2

    .line 1437
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    add-long/2addr p1, v0

    return-wide p1
.end method

.method private getBaseBlockDurationForReason(I)I
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_21

    .line 547
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    const/16 v0, 0xb

    if-eq p1, v0, :cond_15

    .line 553
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f05000f

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0

    .line 547
    :cond_15
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f050010

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0

    .line 550
    :cond_21
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f050017

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method private getBlocklistDurationWithExponentialBackoff(II)J
    .registers 7

    int-to-long v0, p2

    .line 290
    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050013

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v2, 0x1

    if-lt p1, v2, :cond_1f

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    int-to-double v2, p1

    .line 294
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    int-to-double p1, p2

    mul-double/2addr v0, p1

    double-to-long v0, v0

    .line 296
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->getWifiConfigMaxDisableDurationMs()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private getFailureReasonString(I)Ljava/lang/String;
    .registers 3

    const/4 v0, -0x1

    if-ne p1, v0, :cond_6

    .line 444
    const-string p0, "INVALID_REASON"

    return-object p0

    .line 446
    :cond_6
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidDisableReasons:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    if-nez p0, :cond_17

    .line 448
    const-string p0, "REASON_UNKNOWN"

    return-object p0

    .line 450
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;->reasonString:Ljava/lang/String;

    return-object p0
.end method

.method private getFailureThresholdForReason(I)I
    .registers 6

    .line 454
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mFailureCountDisableThresholdArrayInitialized:Z

    if-eqz v0, :cond_9

    .line 455
    sget-object p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->FAILURE_COUNT_DISABLE_THRESHOLD:[I

    aget p0, p0, p1

    return p0

    .line 457
    :cond_9
    sget-object v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->FAILURE_COUNT_DISABLE_THRESHOLD:[I

    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 458
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f05000b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 460
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 461
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050014

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 463
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 464
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050018

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x2

    aput v1, v0, v3

    .line 466
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 467
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050012

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x3

    aput v1, v0, v3

    .line 469
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 470
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05000c

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x4

    aput v1, v0, v3

    .line 472
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 473
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05000d

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x5

    aput v1, v0, v3

    .line 475
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 476
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05000e

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x6

    aput v1, v0, v3

    .line 478
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 479
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050011

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v3, 0x7

    aput v1, v0, v3

    .line 481
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 482
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05000a

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/16 v3, 0x8

    aput v1, v0, v3

    .line 484
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 485
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050016

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/16 v3, 0xc

    aput v1, v0, v3

    .line 487
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 488
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f050015

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/16 v3, 0xd

    aput v1, v0, v3

    .line 490
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mFailureCountDisableThresholdArrayInitialized:Z

    .line 491
    aget p0, v0, p1

    return p0
.end method

.method private getNumBlockedBssidsForSsids(Ljava/util/Set;)I
    .registers 3

    .line 797
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 800
    :cond_8
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda5;-><init>(Ljava/util/Set;)V

    .line 801
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 802
    invoke-interface {p0}, Ljava/util/stream/Stream;->count()J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private getOrCreateBssidStatus(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;
    .registers 7

    .line 339
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    if-eqz v0, :cond_14

    .line 340
    iget-object v1, v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_14

    :cond_13
    return-object v0

    :cond_14
    :goto_14
    if-eqz v0, :cond_39

    .line 342
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getOrCreateBssidStatus: BSSID="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", SSID changed from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    .line 345
    :cond_39
    new-instance v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;Ljava/lang/String;I)V

    .line 346
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private handleBssidConnectionFailureInternal(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z
    .registers 15

    .line 496
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->incrementFailureCountForBssid(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    move-result-object v1

    .line 497
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getFailureThresholdForReason(I)I

    move-result v0

    .line 498
    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object v3, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v3, p1, p3}, Lcom/android/server/wifi/WifiScoreCard;->getBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x0

    if-gtz v2, :cond_1b

    .line 499
    iget-object v4, v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    aget v4, v4, p3

    if-lt v4, v0, :cond_1a

    goto :goto_1b

    :cond_1a
    return v3

    .line 502
    :cond_1b
    :goto_1b
    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->shouldWaitForWatchdogToTriggerFirst(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 503
    const-string p1, "Ignoring failure to wait for watchdog to trigger first."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    return v3

    .line 509
    :cond_27
    sget v0, Landroid/net/wifi/WifiConfiguration;->INVALID_RSSI:I

    if-ne p4, v0, :cond_39

    if-eqz p1, :cond_39

    .line 510
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    if-eqz v0, :cond_3b

    .line 511
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 513
    iget p4, v0, Landroid/net/wifi/ScanResult;->level:I

    :cond_39
    :goto_39
    move v5, p4

    goto :goto_46

    .line 516
    :cond_3b
    const-string v0, "mScanRequestProxy is null"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    .line 517
    const-string v3, "WifiBlocklistMonitor"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    .line 520
    :goto_46
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getBaseBlockDurationForReason(I)I

    move-result p4

    .line 521
    invoke-direct {p0, v2, p4}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getBlocklistDurationWithExponentialBackoff(II)J

    move-result-wide v2

    move-object v0, p0

    move v4, p3

    .line 523
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiBlocklistMonitor;->addToBlocklist(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;JII)V

    .line 524
    iget-object p0, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object p3, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p3, p1, v4}, Lcom/android/server/wifi/WifiScoreCard;->incrementBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)I

    .line 530
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getAffiliatedBssids(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_62
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_90

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 531
    iget-object p3, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget p4, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {v0, p1, p3, p4}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getOrCreateBssidStatus(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    move-result-object p3

    .line 533
    iget-object p4, p3, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    iget-object v6, v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    aget v6, v6, v4

    aput v6, p4, v4

    move-wide v6, v2

    move v8, v4

    move v9, v5

    move-object v5, p3

    move-object v4, v0

    .line 534
    invoke-direct/range {v4 .. v9}, Lcom/android/server/wifi/WifiBlocklistMonitor;->addToBlocklist(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;JII)V

    move v4, v8

    move v5, v9

    .line 535
    iget-object p3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    iget-object p4, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p3, p4, p1, v4}, Lcom/android/server/wifi/WifiScoreCard;->incrementBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)I

    goto :goto_62

    :cond_90
    const/4 p0, 0x1

    return p0
.end method

.method private incrementFailureCountForBssid(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;
    .registers 5

    .line 329
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget p2, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getOrCreateBssidStatus(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    move-result-object p0

    .line 330
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->incrementFailureCount(I)I

    return-object p0
.end method

.method private isConfigExemptFromBlocklist(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 5

    const/4 v0, 0x0

    .line 381
    :try_start_1
    iget-object v1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    .line 382
    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidsAllowlistForNetworkSelection:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->creatorUid:I

    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 383
    invoke-virtual {p0, v1, v2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isAdmin(ILjava/lang/String;)Z

    move-result p0
    :try_end_19
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_19} :catch_1e

    if-eqz p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v0

    .line 385
    :catch_1e
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to convert raw ssid="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to WifiSsid"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiBlocklistMonitor"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private isLowRssiSensitiveFailure(I)Z
    .registers 4

    .line 884
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidDisableReasons:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_e

    const/4 p0, 0x0

    return p0

    .line 885
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidDisableReasons:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;->isLowRssiSensitive:Z

    return p0
.end method

.method private isValidNetworkAndFailureReasonForBssidBlocking(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Z
    .registers 5

    if-eqz p1, :cond_1a

    if-eqz p2, :cond_1a

    .line 367
    const-string v0, "any"

    .line 368
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    if-ltz p3, :cond_1a

    const/16 v0, 0xf

    if-lt p3, v0, :cond_13

    goto :goto_1a

    .line 374
    :cond_13
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->isConfigExemptFromBlocklist(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 370
    :cond_1a
    :goto_1a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid input: BSSID="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", config="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", reasonCode="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiBlocklistMonitor"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$clearBssidBlocklistForSsid$3(Ljava/lang/String;Ljava/util/Map$Entry;)Z
    .registers 5

    .line 753
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    .line 754
    iget-object v0, p2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 757
    :cond_c
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 758
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    const-string p1, "clearBssidBlocklistForSsid"

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->logBssidUnblocked(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_1b
    return v1
.end method

.method private synthetic lambda$updateAndGetBssidBlocklistInternal$9(JLjava/util/stream/Stream$Builder;Ljava/util/Map$Entry;)Z
    .registers 7

    .line 896
    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    .line 897
    iget-boolean v0, p4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v0, :cond_1c

    .line 898
    iget-wide v0, p4, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistEndTimeMs:J

    cmp-long p1, v0, p1

    if-gez p1, :cond_19

    .line 899
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    const-string p1, "updateAndGetBssidBlocklistInternal"

    invoke-virtual {p0, p4, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->logBssidUnblocked(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    .line 903
    :cond_19
    invoke-interface {p3, p4}, Ljava/util/stream/Stream$Builder;->accept(Ljava/lang/Object;)V

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method private loadCustomConfigsForDisableReasonInfos()V
    .registers 6

    .line 1136
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1141
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05002b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1143
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f05002a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_ASSOCIATION_REJECTION "

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/4 v2, 0x1

    .line 1136
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1146
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1149
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05002f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1151
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f05002e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_AUTHENTICATION_FAILURE"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/4 v2, 0x2

    .line 1146
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1154
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1157
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050039

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1159
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050038

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_DHCP_FAILURE"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/4 v2, 0x3

    .line 1154
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1162
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1165
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05003b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1167
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f05003a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_NETWORK_NOT_FOUND"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/16 v2, 0xb

    .line 1162
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1170
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1173
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05003f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1175
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f05003e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_NO_INTERNET_TEMPORARY"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/4 v2, 0x4

    .line 1170
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1178
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1181
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050031

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1183
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050030

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_AUTHENTICATION_NO_CREDENTIALS"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/4 v2, 0x5

    .line 1178
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1186
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1189
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f05003d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1191
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f05003c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_NO_INTERNET_PERMANENT"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/4 v2, 0x6

    .line 1186
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1194
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1197
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050035

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1199
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050034

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_BY_WRONG_PASSWORD"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/16 v2, 0x8

    .line 1194
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1202
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1205
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050033

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1207
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f050032

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const-string v4, "NETWORK_SELECTION_DISABLED_AUTHENTICATION_NO_SUBSCRIPTION"

    invoke-direct {v1, v4, v2, v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/16 v2, 0x9

    .line 1202
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1210
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    new-instance v1, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1213
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050037

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 1215
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v3, 0x7f050036

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    const-string v3, "NETWORK_SELECTION_DISABLED_CONSECUTIVE_FAILURES"

    invoke-direct {v1, v3, v2, p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    const/16 p0, 0xc

    .line 1210
    invoke-virtual {v0, p0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 2

    .line 278
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private removeFromBlocklist(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 702
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    if-nez v0, :cond_b

    goto :goto_19

    .line 707
    :cond_b
    iget-boolean v1, v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v1, :cond_19

    .line 708
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    invoke-virtual {v1, v0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->logBssidUnblocked(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;Ljava/lang/String;)V

    .line 709
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    :goto_19
    return-void
.end method

.method private resetDhcpFailures(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 727
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v1, 0x7

    invoke-virtual {v0, p2, p1, v1}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 728
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    if-nez p0, :cond_11

    return-void

    .line 732
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    const/4 p1, 0x0

    aput p1, p0, v1

    return-void
.end method

.method private resetFailuresAfterConnection(Ljava/lang/String;Ljava/lang/String;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 624
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v1, v4}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 625
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v5, 0x2

    invoke-virtual {v3, v2, v1, v5}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 626
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v6, 0x3

    invoke-virtual {v3, v2, v1, v6}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 627
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v7, 0x4

    invoke-virtual {v3, v2, v1, v7}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 628
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v8, 0x5

    invoke-virtual {v3, v2, v1, v8}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 629
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v9, 0x6

    invoke-virtual {v3, v2, v1, v9}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 630
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/16 v10, 0xc

    invoke-virtual {v3, v2, v1, v10}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 632
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/16 v11, 0xd

    invoke-virtual {v3, v2, v1, v11}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 634
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v12

    .line 635
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v3, v2, v1, v12, v13}, Lcom/android/server/wifi/WifiScoreCard;->setBssidConnectionTimestampMs(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v14

    sub-long/2addr v12, v14

    .line 637
    sget-wide v14, Lcom/android/server/wifi/WifiBlocklistMonitor;->ABNORMAL_DISCONNECT_RESET_TIME_MS:J

    cmp-long v3, v12, v14

    move/from16 v16, v4

    const/16 v4, 0x8

    if-lez v3, :cond_5e

    .line 638
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v3, v2, v1, v4}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 639
    iget-object v3, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    move/from16 v17, v4

    const/16 v4, 0xb

    invoke-virtual {v3, v2, v1, v4}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_60

    :cond_5e
    move/from16 v17, v4

    .line 643
    :goto_60
    iget-object v0, v0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    if-nez v0, :cond_6b

    goto :goto_83

    .line 648
    :cond_6b
    iget-object v0, v0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    aput v16, v0, v16

    .line 649
    aput v16, v0, v5

    .line 650
    aput v16, v0, v6

    .line 651
    aput v16, v0, v7

    .line 652
    aput v16, v0, v8

    .line 653
    aput v16, v0, v9

    .line 654
    aput v16, v0, v10

    .line 655
    aput v16, v0, v11

    cmp-long v1, v12, v14

    if-lez v1, :cond_83

    .line 657
    aput v16, v0, v17

    :cond_83
    :goto_83
    return-void
.end method

.method private resetNetworkValidationFailures(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 687
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    const/4 v1, 0x1

    invoke-virtual {v0, p2, p1, v1}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V

    .line 688
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    if-nez p0, :cond_11

    return-void

    .line 692
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->failureCount:[I

    const/4 p1, 0x0

    aput p1, p0, v1

    return-void
.end method

.method private setNetworkSelectionEnabled(Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 1387
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    .line 1388
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionStatus()I

    move-result v1

    if-eqz v1, :cond_37

    .line 1390
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setNetworkSelectionEnabled: configKey="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " old networkStatus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1391
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkStatusString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " disableReason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1392
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReasonString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1390
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    :cond_37
    const/4 p0, 0x0

    .line 1394
    invoke-virtual {v0, p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionStatus(I)V

    const-wide/16 v1, -0x1

    .line 1396
    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setDisableTime(J)V

    .line 1398
    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setDisableEndTime(J)V

    .line 1400
    invoke-virtual {v0, p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionDisableReason(I)V

    .line 1403
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->clearDisableReasonCounter()V

    .line 1404
    iget p0, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_51

    const/4 p0, 0x2

    .line 1405
    iput p0, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    :cond_51
    return-void
.end method

.method private setNetworkSelectionPermanentlyDisabled(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 6

    .line 1446
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    const/4 v1, 0x2

    .line 1447
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionStatus(I)V

    const-wide/16 v1, -0x1

    .line 1449
    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setDisableTime(J)V

    .line 1451
    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionDisableReason(I)V

    .line 1452
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleWifiConfigurationDisabled(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1453
    iput v0, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 1454
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiMetrics;->incrementWificonfigurationBlocklistCount(I)V

    return-void
.end method

.method private setNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 6

    .line 1369
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    if-nez p2, :cond_a

    .line 1371
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setNetworkSelectionEnabled(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_18

    .line 1372
    :cond_a
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getNetworkSelectionDisableTimeoutMillis(I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_15

    .line 1374
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setNetworkSelectionTemporarilyDisabled(Landroid/net/wifi/WifiConfiguration;I)V

    goto :goto_18

    .line 1376
    :cond_15
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setNetworkSelectionPermanentlyDisabled(Landroid/net/wifi/WifiConfiguration;I)V

    .line 1378
    :goto_18
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "setNetworkSelectionStatus: configKey="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " networkStatus="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1379
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkStatusString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " disableReason="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1380
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReasonString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1378
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method private setNetworkSelectionTemporarilyDisabled(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 6

    .line 1414
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    const/4 v1, 0x1

    .line 1415
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionStatus(I)V

    .line 1418
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setDisableTime(J)V

    .line 1419
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->calculateDisableEndTime(Landroid/net/wifi/WifiConfiguration;I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setDisableEndTime(J)V

    .line 1420
    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->setNetworkSelectionDisableReason(I)V

    .line 1421
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleWifiConfigurationDisabled(Ljava/lang/String;)V

    .line 1422
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiMetrics;->incrementWificonfigurationBlocklistCount(I)V

    return-void
.end method

.method private shouldWaitForWatchdogToTriggerFirst(Ljava/lang/String;I)Z
    .registers 4

    const/4 v0, 0x4

    if-eq p2, v0, :cond_9

    const/4 v0, 0x6

    if-eq p2, v0, :cond_9

    const/4 v0, 0x7

    if-ne p2, v0, :cond_13

    .line 395
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->shouldIgnoreBssidUpdate(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method private updateAndGetBssidBlocklistInternal()Ljava/util/stream/Stream;
    .registers 6

    .line 893
    invoke-static {}, Ljava/util/stream/Stream;->builder()Ljava/util/stream/Stream$Builder;

    move-result-object v0

    .line 894
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    .line 895
    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0, v1, v2, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;JLjava/util/stream/Stream$Builder;)V

    invoke-interface {v3, v4}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 907
    invoke-interface {v0}, Ljava/util/stream/Stream$Builder;->build()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public blockBssidForDurationMs(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;JII)V
    .registers 16

    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-lez v1, :cond_53

    .line 410
    invoke-direct {p0, p1, p2, p5}, Lcom/android/server/wifi/WifiBlocklistMonitor;->isValidNetworkAndFailureReasonForBssidBlocking(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_53

    .line 417
    :cond_d
    iget-object v1, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget v2, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getOrCreateBssidStatus(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    move-result-object v1

    .line 418
    iget-boolean v2, v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v2, :cond_27

    iget-wide v2, v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blocklistEndTimeMs:J

    iget-object v5, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    .line 419
    invoke-virtual {v5}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v7

    sub-long/2addr v2, v7

    cmp-long v2, v2, p3

    if-lez v2, :cond_27

    goto :goto_52

    :cond_27
    move-object v0, p0

    move-wide v2, p3

    move v4, p5

    move v5, p6

    .line 423
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiBlocklistMonitor;->addToBlocklist(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;JII)V

    .line 428
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getAffiliatedBssids(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_36
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 429
    iget-object v2, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget v3, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getOrCreateBssidStatus(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    move-result-object v1

    move-object v0, p0

    move-wide v2, p3

    move v4, p5

    move v5, p6

    .line 430
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiBlocklistMonitor;->addToBlocklist(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;JII)V

    goto :goto_36

    :cond_52
    :goto_52
    return-void

    .line 412
    :cond_53
    :goto_53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid input: BSSID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", config="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", durationMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", blockReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v5, p6

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiBlocklistMonitor"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public clearBssidBlocklist()V
    .registers 6

    .line 775
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_49

    .line 776
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    .line 777
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    .line 778
    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    const-string v4, "clearBssidBlocklist"

    invoke-virtual {v3, v2, v4}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->logBssidUnblocked(Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;Ljava/lang/String;)V

    goto :goto_18

    .line 780
    :cond_2c
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 781
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WifiBlocklistMonitor clearBssidBlocklist: num BSSIDs cleared="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    .line 782
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 781
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    .line 784
    :cond_49
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisabledSsids:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public clearBssidBlocklistForReason(I)V
    .registers 3

    .line 439
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda6;-><init>(I)V

    invoke-interface {p0, v0}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public clearBssidBlocklistForSsid(Ljava/lang/String;)V
    .registers 5

    .line 751
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    .line 752
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 764
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    sub-int/2addr v0, v1

    if-lez v0, :cond_36

    .line 766
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WifiBlocklistMonitor clearBssidBlocklistForSsid: SSID="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", num BSSIDs cleared="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    :cond_36
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 303
    const-string v0, "Dump of WifiBlocklistMonitor"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 304
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 305
    const-string p1, "WifiBlocklistMonitor - Bssid blocklist begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 306
    iget-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p3, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda3;

    invoke-direct {p3, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda3;-><init>(Ljava/io/PrintWriter;)V

    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 307
    const-string p1, "WifiBlocklistMonitor - Bssid blocklist end ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 308
    const-string p1, "Dump of BSSID to Affiliated BSSID mapping"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 309
    iget-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mAffiliatedBssidMap:Ljava/util/Map;

    new-instance p3, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda4;

    invoke-direct {p3, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda4;-><init>(Ljava/io/PrintWriter;)V

    invoke-interface {p1, p3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 310
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 1128
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getAffiliatedBssids(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 231
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mAffiliatedBssidMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez p0, :cond_c

    .line 232
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_c
    return-object p0
.end method

.method public getBssidBlocklistForSsids(Ljava/util/Set;)Ljava/util/List;
    .registers 5

    .line 917
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 918
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 919
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    .line 920
    iget-boolean v2, v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v2, :cond_f

    if-eqz p1, :cond_2f

    iget-object v2, v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->ssid:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 921
    :cond_2f
    iget-object v1, v1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_35
    return-object v0
.end method

.method public getBssidBlocklistMonitorLoggerSize()I
    .registers 1

    .line 993
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->size()I

    move-result p0

    return p0
.end method

.method public getFailureReasonsForSsid(Ljava/lang/String;)Ljava/util/Set;
    .registers 3

    if-nez p1, :cond_5

    .line 837
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    .line 839
    :cond_5
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    .line 840
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda2;-><init>()V

    .line 841
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 842
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public getNetworkSelectionDisableThreshold(I)I
    .registers 3

    .line 1466
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    if-nez p0, :cond_1f

    .line 1468
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unrecognized network disable reason code for disable threshold: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiBlocklistMonitor"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    .line 1471
    :cond_1f
    iget p0, p0, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;->mDisableThreshold:I

    return p0
.end method

.method public getNetworkSelectionDisableTimeoutMillis(I)I
    .registers 3

    .line 1481
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    if-nez p0, :cond_1f

    .line 1483
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unrecognized network disable reason code for disable timeout: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiBlocklistMonitor"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    .line 1486
    :cond_1f
    iget p0, p0, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;->mDisableTimeoutMillis:I

    return p0
.end method

.method public getSsidsAllowlist()Ljava/util/List;
    .registers 2

    .line 362
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidsAllowlistForNetworkSelection:Ljava/util/Set;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public handleBssidConnectionFailure(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z
    .registers 11

    .line 564
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->isValidNetworkAndFailureReasonForBssidBlocking(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 567
    :cond_8
    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 568
    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidDisableReasons:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;

    if-nez v2, :cond_2c

    .line 570
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Bssid disable reason not found. ReasonCode="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiBlocklistMonitor"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 573
    :cond_2c
    iget-boolean v2, v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidDisableReason;->ignoreIfOnlyBssid:Z

    if-eqz v2, :cond_52

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisabledSsids:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_52

    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    .line 574
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->isBssidOnlyApOfSsid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_52

    .line 575
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring BSSID failure due to no other APs available. BSSID="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    return v1

    :cond_52
    const/16 v2, 0x8

    if-ne p3, v2, :cond_76

    .line 579
    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v2, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->getBssidConnectionTimestampMs(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v2

    .line 581
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mContext:Landroid/content/Context;

    .line 582
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f050009

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-long v2, v0

    cmp-long v0, v4, v2

    if-lez v0, :cond_76

    return v1

    .line 587
    :cond_76
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleBssidConnectionFailureInternal(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;II)Z

    move-result p0

    return p0
.end method

.method public handleBssidConnectionSuccess(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 604
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisabledSsids:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 605
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->resetFailuresAfterConnection(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getAffiliatedBssids(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 607
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->resetFailuresAfterConnection(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_10

    :cond_20
    return-void
.end method

.method public handleDhcpProvisioningSuccess(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 717
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->resetDhcpFailures(Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getAffiliatedBssids(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 719
    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->resetDhcpFailures(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    :cond_1b
    return-void
.end method

.method public handleNetworkRemoved(Ljava/lang/String;)V
    .registers 2

    .line 741
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->clearBssidBlocklistForSsid(Ljava/lang/String;)V

    .line 742
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->resetBssidBlocklistStreakForSsid(Ljava/lang/String;)V

    return-void
.end method

.method public handleNetworkValidationSuccess(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 666
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->resetNetworkValidationFailures(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    const-string v0, "Network validation success"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->removeFromBlocklist(Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getAffiliatedBssids(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 675
    invoke-direct {p0, v1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->resetNetworkValidationFailures(Ljava/lang/String;Ljava/lang/String;)V

    .line 676
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->removeFromBlocklist(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_10

    :cond_23
    return-void
.end method

.method public handleWifiConfigurationDisabled(Ljava/lang/String;)V
    .registers 2

    if-eqz p1, :cond_7

    .line 596
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisabledSsids:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public loadCarrierConfigsForDisableReasonInfos(Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;)V
    .registers 5

    if-nez p1, :cond_a

    .line 1231
    const-string p0, "WifiBlocklistMonitor"

    const-string p1, "Unexpected null CarrierSpecificEapFailureConfig"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1234
    :cond_a
    new-instance v0, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;

    iget v1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->threshold:I

    iget p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->durationMs:I

    const-string v2, "NETWORK_SELECTION_DISABLED_AUTHENTICATION_PRIVATE_EAP_ERROR"

    invoke-direct {v0, v2, v1, p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus$DisableReasonInfo;-><init>(Ljava/lang/String;II)V

    .line 1237
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mDisableReasonInfo:Landroid/util/SparseArray;

    const/16 p1, 0xa

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public removeAffiliatedBssids(Ljava/lang/String;)V
    .registers 2

    .line 241
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mAffiliatedBssidMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setAffiliatedBssids(Ljava/lang/String;Ljava/util/List;)V
    .registers 3

    .line 221
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mAffiliatedBssidMap:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setAllowlistSsids(Ljava/lang/String;Ljava/util/List;)V
    .registers 3

    .line 1494
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidAllowlistMap:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setScanRequestProxy(Lcom/android/server/wifi/ScanRequestProxy;)V
    .registers 2

    .line 251
    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    return-void
.end method

.method public setSsidsAllowlist(Ljava/util/List;)V
    .registers 3

    .line 355
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0, p1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidsAllowlistForNetworkSelection:Ljava/util/Set;

    return-void
.end method

.method public shouldEnableNetwork(Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 1291
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p1

    .line 1292
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->isNetworkTemporaryDisabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 1293
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableEndTime()J

    move-result-wide p0

    cmp-long p0, v2, p0

    if-ltz p0, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    return v1
.end method

.method public tryEnablingBlockedBssids(Ljava/util/List;)Ljava/util/List;
    .registers 12

    if-nez p1, :cond_5

    .line 852
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 854
    :cond_5
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 855
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_e
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_96

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ScanDetail;

    .line 856
    invoke-virtual {v1}, Lcom/android/server/wifi/ScanDetail;->getScanResult()Landroid/net/wifi/ScanResult;

    move-result-object v1

    if-nez v1, :cond_21

    goto :goto_e

    .line 860
    :cond_21
    iget-object v2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidStatusMap:Ljava/util/Map;

    iget-object v3, v1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    if-eqz v2, :cond_e

    .line 861
    iget-boolean v3, v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->isInBlocklist:Z

    if-eqz v3, :cond_e

    iget v3, v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->blockReason:I

    .line 862
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->isLowRssiSensitiveFailure(I)Z

    move-result v3

    if-nez v3, :cond_3a

    goto :goto_e

    .line 865
    :cond_3a
    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget v4, v1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/ScoringParams;->getSufficientRssi(I)I

    move-result v3

    .line 866
    iget-object v4, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mScoringParams:Lcom/android/server/wifi/ScoringParams;

    iget v5, v1, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/ScoringParams;->getGoodRssi(I)I

    move-result v4

    .line 867
    iget v1, v1, Landroid/net/wifi/ScanResult;->level:I

    iget v5, v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->lastRssi:I

    sub-int v6, v1, v5

    const/4 v7, 0x5

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-lt v6, v7, :cond_57

    move v6, v9

    goto :goto_58

    :cond_57
    move v6, v8

    :goto_58
    if-ge v5, v3, :cond_5e

    if-lt v1, v3, :cond_5e

    move v3, v9

    goto :goto_5f

    :cond_5e
    move v3, v8

    :goto_5f
    if-ge v5, v4, :cond_64

    if-lt v1, v4, :cond_64

    move v8, v9

    :cond_64
    if-eqz v6, :cond_e

    if-nez v3, :cond_6a

    if-eqz v8, :cond_e

    .line 873
    :cond_6a
    iget-object v1, v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    const-string v3, "rssi significantly improved"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->removeFromBlocklist(Ljava/lang/String;Ljava/lang/String;)V

    .line 874
    iget-object v1, v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->bssid:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getAffiliatedBssids(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 875
    invoke-direct {p0, v4, v3}, Lcom/android/server/wifi/WifiBlocklistMonitor;->removeFromBlocklist(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7b

    .line 877
    :cond_8b
    iget v1, v2, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;->networkId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_e

    .line 880
    :cond_96
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method public updateAndGetBssidBlocklist()Ljava/util/Set;
    .registers 2

    .line 826
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateAndGetBssidBlocklistInternal()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda11;-><init>()V

    .line 827
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 828
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method public updateAndGetBssidBlocklistForSsids(Ljava/util/Set;)Ljava/util/Set;
    .registers 5

    .line 813
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getNumBlockedBssidsForSsids(Ljava/util/Set;)I

    move-result v0

    .line 814
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateAndGetBssidBlocklist()Ljava/util/Set;

    move-result-object v1

    .line 815
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getNumBlockedBssidsForSsids(Ljava/util/Set;)I

    move-result v2

    if-eq v2, v0, :cond_11

    .line 816
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateFirmwareRoamingConfiguration(Ljava/util/Set;)V

    :cond_11
    return-object v1
.end method

.method public updateAndGetNumBlockedBssidsForSsid(Ljava/lang/String;)I
    .registers 3

    .line 792
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateAndGetBssidBlocklistInternal()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda13;-><init>(Ljava/lang/String;)V

    .line 793
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->count()J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method public updateFirmwareRoamingConfiguration(Ljava/util/Set;)V
    .registers 8

    .line 933
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiConnectivityHelper;->isFirmwareRoamingSupported()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 936
    :cond_9
    invoke-direct {p0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateAndGetBssidBlocklistInternal()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda7;-><init>(Ljava/util/Set;)V

    .line 937
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda8;-><init>()V

    .line 938
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda9;-><init>()V

    .line 939
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda10;-><init>()V

    .line 940
    invoke-static {v1}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 941
    iget-object v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiConnectivityHelper;->getMaxNumBlocklistBssid()I

    move-result v1

    .line 942
    const-string v2, "WifiBlocklistMonitor"

    if-gtz v1, :cond_53

    .line 943
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid max BSSID blocklist size:  "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 949
    :cond_53
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    if-le v3, v1, :cond_64

    .line 950
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v0, v4, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v3

    .line 955
    :cond_64
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 956
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6d
    :goto_6d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_87

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 957
    iget-object v5, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mSsidAllowlistMap:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_6d

    .line 959
    invoke-interface {v1, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_6d

    .line 962
    :cond_87
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 963
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 964
    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v3}, Lcom/android/server/wifi/WifiConnectivityHelper;->getMaxNumAllowlistSsid()I

    move-result v3

    if-gtz v3, :cond_aa

    .line 966
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid max SSID allowlist size:  "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_aa
    if-le v1, v3, :cond_d3

    .line 970
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {p1, v4, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {v5, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 971
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "Trim down SSID allowlist size from "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 972
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 971
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->localLog(Ljava/lang/String;)V

    move-object p1, v5

    .line 978
    :cond_d3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_dc

    .line 979
    const-string v1, "set firmware roaming configurations. bssidBlocklist=<EMPTY>"

    goto :goto_f0

    .line 981
    :cond_dc
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "set firmware roaming configurations. bssidBlocklist="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ", "

    invoke-static {v3, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 983
    :goto_f0
    iget-object v3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mConnectivityHelper:Lcom/android/server/wifi/WifiConnectivityHelper;

    invoke-virtual {v3, v0, p1}, Lcom/android/server/wifi/WifiConnectivityHelper;->setFirmwareRoamingConfiguration(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result p1

    if-nez p1, :cond_10b

    .line 984
    const-string p1, "Failed to "

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->log(Ljava/lang/String;)V

    return-void

    .line 987
    :cond_10b
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mBssidBlocklistMonitorLogger:Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;

    const-string p1, "Successfully "

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidBlocklistMonitorLogger;->log(Ljava/lang/String;)V

    return-void
.end method

.method public updateNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)Z
    .registers 10

    .line 1308
    const-string v0, "WifiBlocklistMonitor"

    const/4 v1, 0x0

    if-ltz p2, :cond_84

    const/16 v2, 0x10

    if-lt p2, v2, :cond_b

    goto/16 :goto_84

    .line 1312
    :cond_b
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz p2, :cond_80

    const/4 v4, 0x7

    if-eq p2, v4, :cond_1c

    .line 1316
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->isConfigExemptFromBlocklist(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v4

    if-eqz v4, :cond_1c

    return v1

    .line 1320
    :cond_1c
    invoke-virtual {v2, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->incrementDisableReasonCounter(I)V

    .line 1323
    invoke-virtual {v2, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result v4

    .line 1324
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getNetworkSelectionDisableThreshold(I)I

    move-result v5

    if-eq p2, v3, :cond_2f

    const/4 v6, 0x2

    if-eq p2, v6, :cond_2f

    const/4 v6, 0x3

    if-ne p2, v6, :cond_44

    .line 1331
    :cond_2f
    iget-object v6, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mWifiLastResortWatchdog:Lcom/android/server/wifi/WifiLastResortWatchdog;

    invoke-virtual {v6}, Lcom/android/server/wifi/WifiLastResortWatchdog;->shouldIgnoreSsidUpdate()Z

    move-result v6

    if-eqz v6, :cond_44

    const/4 v6, 0x5

    if-ge v4, v6, :cond_44

    .line 1334
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_43

    .line 1335
    const-string p0, "Ignore update network selection status since Watchdog trigger is activated"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_43
    return v1

    :cond_44
    if-ge v4, v5, :cond_80

    .line 1343
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7f

    .line 1344
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Disable counter for network "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for reason "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1346
    invoke-static {p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionDisableReasonString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1347
    invoke-virtual {v2, p2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getDisableReasonCounter(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " and threshold is "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1344
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7f
    return v3

    .line 1353
    :cond_80
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setNetworkSelectionStatus(Landroid/net/wifi/WifiConfiguration;I)V

    return v3

    .line 1309
    :cond_84
    :goto_84
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid Network disable reason "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
