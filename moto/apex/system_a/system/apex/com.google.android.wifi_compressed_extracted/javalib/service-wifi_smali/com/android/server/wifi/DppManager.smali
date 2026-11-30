.class public Lcom/android/server/wifi/DppManager;
.super Ljava/lang/Object;
.source "DppManager.java"


# instance fields
.field private mClientIfaceName:Ljava/lang/String;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mDppEventCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

.field private final mDppMetrics:Lcom/android/server/wifi/DppMetrics;

.field private mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

.field public mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

.field private final mHandler:Landroid/os/Handler;

.field private final mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

.field private mVerboseLoggingEnabled:Z

.field mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$sVnnX8TpuCDTkLsF62U6GjKMO3c(Lcom/android/server/wifi/DppManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClientIfaceName(Lcom/android/server/wifi/DppManager;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDppRequestInfo(Lcom/android/server/wifi/DppManager;)Lcom/android/server/wifi/DppManager$DppRequestInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/DppManager;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcleanupDppResources(Lcom/android/server/wifi/DppManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->cleanupDppResources()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogd(Lcom/android/server/wifi/DppManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monConnectionStatusResultSent(Lcom/android/server/wifi/DppManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->onConnectionStatusResultSent(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDppConfiguratorKeyUpdate(Lcom/android/server/wifi/DppManager;[B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->onDppConfiguratorKeyUpdate([B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monFailure(Lcom/android/server/wifi/DppManager;ILjava/lang/String;Ljava/lang/String;[I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/DppManager;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProgress(Lcom/android/server/wifi/DppManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->onProgress(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSuccess(Lcom/android/server/wifi/DppManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->onSuccess(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monSuccessConfigReceived(Lcom/android/server/wifi/DppManager;Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/DppManager;->onSuccessConfigReceived(Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiInjector;Landroid/os/Handler;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiConfigManager;Landroid/content/Context;Lcom/android/server/wifi/DppMetrics;Lcom/android/server/wifi/ScanRequestProxy;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V
    .registers 10

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    .line 71
    iput-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    .line 85
    new-instance v0, Lcom/android/server/wifi/DppManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/DppManager$1;-><init>(Lcom/android/server/wifi/DppManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppEventCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    .line 134
    iput-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 135
    iput-object p2, p0, Lcom/android/server/wifi/DppManager;->mHandler:Landroid/os/Handler;

    .line 136
    iput-object p3, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 137
    iput-object p4, p0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 138
    invoke-virtual {p3, v0}, Lcom/android/server/wifi/WifiNative;->registerDppEventCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V

    .line 139
    iput-object p5, p0, Lcom/android/server/wifi/DppManager;->mContext:Landroid/content/Context;

    .line 140
    new-instance p1, Lcom/android/server/wifi/Clock;

    invoke-direct {p1}, Lcom/android/server/wifi/Clock;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 141
    iput-object p6, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    .line 142
    iput-object p7, p0, Lcom/android/server/wifi/DppManager;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    .line 143
    iput-object p8, p0, Lcom/android/server/wifi/DppManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 146
    new-instance p1, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    new-instance p3, Lcom/android/server/wifi/DppManager$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/android/server/wifi/DppManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/DppManager;)V

    const-string p4, "DppManager Request Timeout"

    invoke-direct {p1, p5, p2, p4, p3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    return-void
.end method

.method private cleanupDppResources()V
    .registers 5

    .line 600
    const-string v0, "DPP clean up resources"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 601
    invoke-virtual {p0}, Lcom/android/server/wifi/DppManager;->isSessionInProgress()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 605
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-boolean v0, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    if-eqz v0, :cond_18

    .line 606
    const-string v0, "Generate Self Configuration in progress. Skip cleanup"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    return-void

    .line 611
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    .line 614
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v1, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    const-string v2, "DppManager"

    if-nez v1, :cond_47

    .line 615
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    iget v0, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    invoke-virtual {v1, v3, v0}, Lcom/android/server/wifi/WifiNative;->removeDppUri(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_5b

    .line 616
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to remove DPP URI ID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v1, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5b

    :cond_47
    const/4 v3, 0x1

    if-ne v1, v3, :cond_5b

    .line 619
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v3, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    iget v0, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->bootstrapId:I

    invoke-virtual {v1, v3, v0}, Lcom/android/server/wifi/WifiNative;->stopDppResponder(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_5b

    .line 620
    const-string v0, "Failed to stop DPP Responder"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 624
    :cond_5b
    :goto_5b
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object v1, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->binder:Landroid/os/IBinder;

    iget-object v0, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    const/4 v0, 0x0

    .line 626
    iput-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    return-void
.end method

.method private convertEasyConnectCryptographyCurveToHidlDppCurve(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_10

    const/4 p0, 0x2

    if-eq p1, p0, :cond_10

    const/4 p0, 0x3

    if-eq p1, p0, :cond_10

    const/4 p0, 0x4

    if-eq p1, p0, :cond_10

    const/4 p0, 0x5

    if-eq p1, p0, :cond_10

    const/4 p0, 0x0

    :cond_10
    return p0
.end method

.method private static encodeStringToUtf8Hex(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 153
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_44

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x22

    if-ne v2, v3, :cond_44

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_44

    .line 155
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 158
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 159
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 160
    :goto_2f
    array-length v2, p0

    if-ge v0, v2, :cond_40

    .line 161
    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 163
    :cond_40
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_44
    return-object p0
.end method

.method private generateSelfDppConfiguration(I)V
    .registers 6

    .line 193
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 194
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithoutMasking(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    .line 196
    const-string v0, "DppManager"

    if-eqz p1, :cond_40

    const/16 v1, 0xd

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 197
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isDppConfigurator()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_20

    goto :goto_40

    .line 202
    :cond_20
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    .line 204
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 205
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppPrivateEcKey()[B

    move-result-object p1

    .line 204
    invoke-virtual {v1, v2, v3, p1}, Lcom/android/server/wifi/WifiNative;->generateSelfDppConfiguration(Ljava/lang/String;Ljava/lang/String;[B)Z

    move-result p1

    if-nez p1, :cond_3f

    .line 206
    const-string p1, "generateSelfDppConfiguration failed!!"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    :cond_3f
    return-void

    .line 198
    :cond_40
    :goto_40
    const-string p0, "Not eligible for generateSelfDppConfiguration yet."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private getFailureStatusCodeOnEnrolleeInCompatibleWithNetwork()I
    .registers 4

    .line 970
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object v1, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->packageName:Ljava/lang/String;

    if-eqz v1, :cond_19

    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const/16 v2, 0x1f

    iget v0, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    .line 971
    invoke-virtual {p0, v1, v2, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1c

    :cond_19
    const/16 p0, -0xe

    return p0

    :cond_1c
    :goto_1c
    const/4 p0, -0x3

    return p0
.end method

.method private isEnrolleeCompatibleWithNetwork(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 13

    const/4 v0, 0x1

    if-eqz p1, :cond_cf

    if-nez p2, :cond_7

    goto/16 :goto_cf

    .line 907
    :cond_7
    invoke-static {p2}, Landroid/net/wifi/WifiManager;->parseDppChannelList(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object p2

    .line 909
    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result v1

    const-string v2, "DppManager"

    if-nez v1, :cond_19

    .line 910
    const-string p0, "No channels found after parsing channel list string"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 914
    :cond_19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 917
    :goto_20
    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_82

    .line 919
    invoke-virtual {p2, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    .line 920
    invoke-virtual {p2, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    .line 921
    invoke-static {v5}, Lcom/android/server/wifi/util/ApConfigUtil;->getBandFromOperatingClass(I)I

    move-result v7

    if-gez v7, :cond_4d

    .line 923
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Band corresponding to the operating class: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " not found in the table"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7f

    :cond_4d
    move v5, v3

    .line 928
    :goto_4e
    array-length v8, v6

    if-ge v5, v8, :cond_7f

    .line 929
    aget v8, v6, v5

    invoke-static {v8, v7}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result v8

    if-gez v8, :cond_75

    .line 931
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Invalid frequency after converting channel: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v9, v6, v5

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " band: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7c

    .line 935
    :cond_75
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_7c
    add-int/lit8 v5, v5, 0x1

    goto :goto_4e

    :cond_7f
    :goto_7f
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 939
    :cond_82
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_8e

    .line 940
    const-string p0, "frequency list is empty"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 947
    :cond_8e
    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mScanRequestProxy:Lcom/android/server/wifi/ScanRequestProxy;

    invoke-virtual {p2}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResults()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v4, v3

    :goto_99
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_bf

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    .line 948
    iget-object v6, v5, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {p1, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_ae

    goto :goto_99

    .line 952
    :cond_ae
    iget v4, v5, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_bd

    move p1, v0

    move v4, p1

    goto :goto_c0

    :cond_bd
    move v4, v0

    goto :goto_99

    :cond_bf
    move p1, v3

    :goto_c0
    xor-int/2addr p1, v0

    and-int/2addr p1, v4

    if-eqz p1, :cond_cf

    .line 959
    const-string p1, "Optionally update the error code to ENROLLEE_FAILED_TO_SCAN_NETWORK_CHANNEL as enrollee didn\'t scannetwork\'s operating channel"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 962
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/DppMetrics;->updateDppR2EnrolleeResponderIncompatibleConfiguration()V

    return v3

    :cond_cf
    :goto_cf
    return v0
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 148
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->timeoutDppRequest()V

    return-void
.end method

.method private linkToDeath(Lcom/android/server/wifi/DppManager$DppRequestInfo;)Z
    .registers 5

    .line 1092
    new-instance v0, Lcom/android/server/wifi/DppManager$2;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/DppManager$2;-><init>(Lcom/android/server/wifi/DppManager;Lcom/android/server/wifi/DppManager$DppRequestInfo;)V

    iput-object v0, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    const/4 p0, 0x0

    .line 1120
    :try_start_8
    iget-object v1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->binder:Landroid/os/IBinder;

    invoke-interface {v1, v0, p0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_d} :catch_f

    const/4 p0, 0x1

    return p0

    :catch_f
    move-exception v0

    .line 1122
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error on linkToDeath - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DppManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1123
    iput-object v0, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    return p0
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3

    .line 1085
    iget-boolean p0, p0, Lcom/android/server/wifi/DppManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_a

    .line 1086
    const-string p0, "DppManager"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method

.method private onConnectionStatusResultSent(I)V
    .registers 4

    .line 875
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    if-nez v0, :cond_c

    .line 876
    const-string p0, "DppManager"

    const-string p1, "onConnectionStatusResultSent event without a request information object"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 880
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onConnectionStatusResultSent: result code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 881
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->cleanupDppResources()V

    return-void
.end method

.method private onDppConfiguratorKeyUpdate([B)V
    .registers 6

    .line 850
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    const-string v1, "DppManager"

    if-nez v0, :cond_c

    .line 851
    const-string p0, "onDppConfiguratorKeyUpdate event without a request information object"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 856
    :cond_c
    iget-object v2, p0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v0, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->networkId:I

    .line 857
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithoutMasking(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_50

    if-eqz p1, :cond_50

    .line 859
    array-length v2, p1

    if-lez v2, :cond_50

    const/16 v2, 0xd

    .line 860
    invoke-virtual {v0, v2}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 861
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Updating network access keys for DPP networkId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v3, v3, Lcom/android/server/wifi/DppManager$DppRequestInfo;->networkId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration;->setDppConfigurator([B)V

    .line 865
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p0, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    .line 866
    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p0

    .line 868
    invoke-virtual {p0}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result p0

    if-nez p0, :cond_50

    .line 869
    const-string p0, "Failed to update DPP configurator key."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_50
    return-void
.end method

.method private onFailure(I)V
    .registers 3

    const/4 v0, 0x0

    .line 846
    invoke-direct {p0, p1, v0, v0, v0}, Lcom/android/server/wifi/DppManager;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V

    return-void
.end method

.method private onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    .registers 12

    .line 984
    const-string v0, "DppManager"

    const-string v1, "OnFailure: "

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    if-nez v3, :cond_f

    .line 985
    const-string p1, "onFailure event without a request information object"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 989
    :cond_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 991
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    .line 992
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    iget-object v5, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-wide v5, v5, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    sub-long/2addr v3, v5

    long-to-int v3, v3

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/DppMetrics;->updateDppOperationTime(I)V

    const/4 v1, -0x7

    packed-switch p1, :pswitch_data_7c

    :pswitch_33
    goto :goto_5e

    .line 1054
    :pswitch_34
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_5e

    const/16 v1, -0xd

    goto :goto_5e

    :pswitch_3d
    const/16 v1, -0xb

    goto :goto_5e

    .line 1034
    :pswitch_40
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/DppManager;->isEnrolleeCompatibleWithNetwork(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_49

    const/16 v1, -0xa

    goto :goto_5e

    .line 1039
    :cond_49
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->getFailureStatusCodeOnEnrolleeInCompatibleWithNetwork()I

    move-result v1

    goto :goto_5e

    :pswitch_4e
    const/16 v1, -0xc

    goto :goto_5e

    :pswitch_51
    const/4 v1, -0x8

    goto :goto_5e

    :pswitch_53
    const/4 v1, -0x6

    goto :goto_5e

    :pswitch_55
    const/4 v1, -0x5

    goto :goto_5e

    :pswitch_57
    const/4 v1, -0x4

    goto :goto_5e

    :pswitch_59
    const/4 v1, -0x3

    goto :goto_5e

    :pswitch_5b
    const/4 v1, -0x2

    goto :goto_5e

    :pswitch_5d
    const/4 v1, -0x1

    .line 1069
    :cond_5e
    :goto_5e
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    if-nez p4, :cond_67

    .line 1071
    new-array p4, v2, [I

    .line 1073
    :cond_67
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    invoke-interface {p1, v1, p2, p3, p4}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_6e
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_6e} :catch_6f

    goto :goto_74

    .line 1076
    :catch_6f
    const-string p1, "Callback failure"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1080
    :goto_74
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iput-boolean v2, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    .line 1081
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->cleanupDppResources()V

    return-void

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_5d
        :pswitch_5b
        :pswitch_59
        :pswitch_57
        :pswitch_55
        :pswitch_53
        :pswitch_33
        :pswitch_51
        :pswitch_4e
        :pswitch_40
        :pswitch_3d
        :pswitch_34
    .end packed-switch
.end method

.method private onProgress(I)V
    .registers 6

    .line 801
    const-string v0, "DppManager"

    const-string v1, "onProgress: unknown code "

    const-string v2, "onProgress: "

    :try_start_6
    iget-object v3, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    if-nez v3, :cond_10

    .line 802
    const-string p0, "onProgress event without a request information object"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 806
    :cond_10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    if-eqz p1, :cond_40

    const/4 v2, 0x1

    if-eq p1, v2, :cond_41

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3a

    const/4 v2, 0x3

    if-eq p1, v2, :cond_41

    .line 834
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 823
    :cond_3a
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/DppMetrics;->updateDppR2CapableEnrolleeResponderDevices()V

    goto :goto_41

    :cond_40
    const/4 v2, 0x0

    .line 838
    :cond_41
    :goto_41
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p0, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    invoke-interface {p0, v2}, Landroid/net/wifi/IDppCallback;->onProgress(I)V
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_48} :catch_49

    return-void

    .line 841
    :catch_49
    const-string p0, "Callback failure"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onSuccess(I)V
    .registers 9

    .line 754
    const-string v0, "DppManager"

    const-string v1, "onSuccess: unknown code "

    const-string v2, "onSuccess: "

    :try_start_6
    iget-object v3, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    if-nez v3, :cond_10

    .line 755
    const-string p1, "onSuccess event without a request information object"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 759
    :cond_10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 760
    iget-object v2, p0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    .line 761
    iget-object v4, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    iget-object v5, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-wide v5, v5, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    sub-long/2addr v2, v5

    long-to-int v2, v2

    invoke-virtual {v4, v2}, Lcom/android/server/wifi/DppMetrics;->updateDppOperationTime(I)V

    const/4 v2, 0x0

    if-eqz p1, :cond_4f

    const/4 v3, 0x1

    if-eq p1, v3, :cond_4d

    .line 781
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iput-boolean v2, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    .line 784
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->cleanupDppResources()V

    return-void

    :cond_4d
    move v2, v3

    goto :goto_5b

    .line 768
    :cond_4f
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {p1}, Lcom/android/server/wifi/DppMetrics;->updateDppR1CapableEnrolleeResponderDevices()V

    .line 772
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->networkId:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->generateSelfDppConfiguration(I)V

    .line 788
    :goto_5b
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/DppMetrics;->updateDppConfiguratorSuccess(I)V

    .line 789
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    invoke-interface {p1, v2}, Landroid/net/wifi/IDppCallback;->onSuccess(I)V
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_67} :catch_68

    goto :goto_6d

    .line 792
    :catch_68
    const-string p1, "Callback failure"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 796
    :goto_6d
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->cleanupDppResources()V

    return-void
.end method

.method private onSuccessConfigReceived(Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 12

    .line 675
    const-string v0, "DppManager"

    const-string v1, "onSuccessConfigReceived: connection status requested: "

    :try_start_4
    iget-object v2, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    if-nez v2, :cond_e

    .line 676
    const-string p1, "onSuccessConfigReceived event without a request information object"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 679
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 680
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-boolean v2, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    const/4 v3, 0x0

    const/4 v4, -0x4

    const/4 v5, 0x0

    if-eqz v2, :cond_9a

    .line 681
    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget v1, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->networkId:I

    .line 682
    invoke-virtual {p2, v1}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithoutMasking(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    const/16 v1, 0xd

    .line 684
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v2

    if-eqz v2, :cond_95

    if-eqz p2, :cond_95

    .line 685
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isDppConfigurator()Z

    move-result v2

    if-eqz v2, :cond_95

    iget-object v2, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v6, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 686
    invoke-static {v2, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_95

    .line 687
    invoke-virtual {p2, v1}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_95

    .line 688
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_95

    .line 689
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_95

    .line 690
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_95

    .line 691
    const-string v1, "Updating DPP Connection keys for self"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppConnector()[B

    move-result-object v1

    .line 694
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppCSignKey()[B

    move-result-object v2

    .line 695
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getDppNetAccessKey()[B

    move-result-object p1

    .line 692
    invoke-virtual {p2, v1, v2, p1}, Landroid/net/wifi/WifiConfiguration;->setDppConnectionKeys([B[B[B)V

    .line 697
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v1, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    .line 698
    invoke-virtual {p1, p2, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p1

    .line 700
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result p1

    if-nez p1, :cond_95

    .line 701
    const-string p1, "DPP configuration generated, but failed to update network"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    new-array p2, v3, [I

    invoke-interface {p1, v4, v5, v5, p2}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V

    .line 709
    :cond_95
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iput-boolean v3, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    goto :goto_f3

    .line 711
    :cond_9a
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 712
    iget-object v6, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    iget-object v7, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-wide v7, v7, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    sub-long/2addr v1, v7

    long-to-int v1, v1

    invoke-virtual {v6, v1}, Lcom/android/server/wifi/DppMetrics;->updateDppOperationTime(I)V

    .line 714
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    iget-object v2, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v2, v2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    .line 715
    invoke-virtual {v1, p1, v2}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    move-result-object p1

    .line 717
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->isSuccess()Z

    move-result v1

    if-eqz v1, :cond_da

    .line 718
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/DppMetrics;->updateDppEnrolleeSuccess()V

    .line 719
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v1, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_cc

    .line 720
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/DppMetrics;->updateDppEnrolleeResponderSuccess()V

    .line 722
    :cond_cc
    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iput-boolean p2, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->connStatusRequested:Z

    .line 723
    iget-object p2, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    .line 724
    invoke-virtual {p1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result p1

    .line 723
    invoke-interface {p2, p1}, Landroid/net/wifi/IDppCallback;->onSuccessConfigReceived(I)V

    goto :goto_f3

    .line 726
    :cond_da
    const-string p1, "DPP configuration received, but failed to update network"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {p1, v4}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    .line 729
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    new-array p2, v3, [I

    invoke-interface {p1, v4, v5, v5, p2}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_ed
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_ed} :catch_ee

    goto :goto_f3

    .line 734
    :catch_ee
    const-string p1, "Callback failure"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 741
    :goto_f3
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-boolean p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->connStatusRequested:Z

    if-nez p1, :cond_fd

    .line 742
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->cleanupDppResources()V

    goto :goto_115

    .line 744
    :cond_fd
    const-string p1, "Wait 16 seconds for enrollee to send connection status"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    .line 747
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e80

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    :goto_115
    return-void
.end method

.method private timeoutDppRequest()V
    .registers 4

    .line 169
    const-string v0, "DPP timeout"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    const-string v1, "DppManager"

    if-nez v0, :cond_11

    .line 172
    const-string p0, "DPP timeout with no request info"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 177
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNative;->stopDppInitiator(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 178
    const-string v0, "Failed to stop DPP Initiator"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    const/4 v0, 0x5

    .line 182
    invoke-direct {p0, v0}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 669
    iput-boolean p1, p0, Lcom/android/server/wifi/DppManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public isSessionInProgress()Z
    .registers 1

    .line 633
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public startDppAsConfiguratorInitiator(ILjava/lang/String;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILandroid/net/wifi/IDppCallback;)V
    .registers 35

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move-object/from16 v7, p8

    .line 230
    const-string v8, " Package: "

    const-string v9, "Ongoing request - UID: "

    iget-object v10, v0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v10}, Lcom/android/server/wifi/DppMetrics;->updateDppConfiguratorInitiatorRequests()V

    .line 231
    invoke-virtual {v0}, Lcom/android/server/wifi/DppManager;->isSessionInProgress()Z

    move-result v10

    const-string v11, "DppManager"

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz v10, :cond_5f

    .line 233
    :try_start_23
    const-string v3, "DPP request already in progress"

    invoke-static {v11, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v4, v4, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object v4, v4, Lcom/android/server/wifi/DppManager$DppRequestInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", New request - UID: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v0, v0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    const/4 v1, -0x5

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    .line 241
    new-array v0, v12, [I

    invoke-interface {v7, v1, v13, v13, v0}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_5e
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_5e} :catch_1c9

    return-void

    .line 249
    :cond_5f
    iput-object v3, v0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    const/4 v8, -0x7

    if-nez v3, :cond_74

    .line 252
    :try_start_64
    const-string v1, "Wi-Fi client interface does not exist"

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    iget-object v0, v0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v0, v8}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    .line 256
    new-array v0, v12, [I

    invoke-interface {v7, v8, v13, v13, v0}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_73
    .catch Landroid/os/RemoteException; {:try_start_64 .. :try_end_73} :catch_1c9

    return-void

    .line 264
    :cond_74
    iget-object v3, v0, Lcom/android/server/wifi/DppManager;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 265
    invoke-virtual {v3, v5}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithoutMasking(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    const/16 v9, -0x9

    if-nez v3, :cond_8e

    .line 269
    :try_start_7e
    const-string v1, "Selected network is null"

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v0, v0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v0, v9}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    .line 273
    new-array v0, v12, [I

    invoke-interface {v7, v9, v13, v13, v0}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_8d
    .catch Landroid/os/RemoteException; {:try_start_7e .. :try_end_8d} :catch_1c9

    return-void

    :cond_8e
    const/4 v10, 0x2

    .line 288
    invoke-virtual {v3, v10}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v14

    const/4 v15, 0x1

    if-eqz v14, :cond_ad

    .line 289
    iget-object v9, v3, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    const-string v10, "[0-9A-Fa-f]{64}"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    .line 294
    iget-object v10, v3, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    if-eqz v9, :cond_a5

    move-object v9, v10

    move-object v10, v13

    goto :goto_a6

    :cond_a5
    move-object v9, v13

    :goto_a6
    move-object/from16 v22, v9

    move/from16 v24, v12

    move-object/from16 v25, v13

    goto :goto_e7

    :cond_ad
    const/4 v14, 0x4

    .line 297
    invoke-virtual {v3, v14}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v14

    if-eqz v14, :cond_be

    .line 299
    iget-object v9, v3, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    move/from16 v24, v10

    move-object/from16 v22, v13

    move-object/from16 v25, v22

    move-object v10, v9

    goto :goto_e7

    :cond_be
    const/16 v10, 0xd

    .line 301
    invoke-virtual {v3, v10}, Landroid/net/wifi/WifiConfiguration;->isSecurityType(I)Z

    move-result v10

    if-eqz v10, :cond_1ba

    .line 303
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->isDppConfigurator()Z

    move-result v10

    if-eqz v10, :cond_d1

    .line 304
    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration;->getDppPrivateEcKey()[B

    move-result-object v9

    goto :goto_df

    :cond_d1
    if-eq v6, v15, :cond_de

    .line 308
    :try_start_d3
    const-string v0, "Device is not configured previously to configurethe peer enrollee devices to this network"

    invoke-static {v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    new-array v0, v12, [I

    invoke-interface {v7, v9, v13, v13, v0}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_dd
    .catch Landroid/os/RemoteException; {:try_start_d3 .. :try_end_dd} :catch_1c9

    return-void

    :cond_de
    move-object v9, v13

    :goto_df
    const/4 v10, 0x3

    move-object/from16 v25, v9

    move/from16 v24, v10

    move-object v10, v13

    move-object/from16 v22, v10

    .line 336
    :goto_e7
    new-instance v9, Lcom/android/server/wifi/DppManager$DppRequestInfo;

    invoke-direct {v9, v13}, Lcom/android/server/wifi/DppManager$DppRequestInfo;-><init>(Lcom/android/server/wifi/DppManager-IA;)V

    iput-object v9, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    .line 337
    iput v1, v9, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    .line 338
    iput-object v2, v9, Lcom/android/server/wifi/DppManager$DppRequestInfo;->packageName:Ljava/lang/String;

    move-object/from16 v1, p4

    .line 339
    iput-object v1, v9, Lcom/android/server/wifi/DppManager$DppRequestInfo;->binder:Landroid/os/IBinder;

    .line 340
    iput-object v7, v9, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    .line 341
    iput v12, v9, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    .line 342
    iput v5, v9, Lcom/android/server/wifi/DppManager$DppRequestInfo;->networkId:I

    .line 344
    invoke-direct {v0, v9}, Lcom/android/server/wifi/DppManager;->linkToDeath(Lcom/android/server/wifi/DppManager$DppRequestInfo;)Z

    move-result v1

    if-nez v1, :cond_106

    .line 346
    invoke-direct {v0, v8}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 350
    :cond_106
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Interface "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Initializing URI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 352
    iget-object v1, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object v2, v0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    .line 353
    iget-object v1, v0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object v2, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-wide v7, v2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    const-wide/32 v16, 0x9c40

    add-long v7, v7, v16

    invoke-virtual {v1, v7, v8}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    .line 356
    iget-object v1, v0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, v0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    invoke-virtual {v1, v2, v4}, Lcom/android/server/wifi/WifiNative;->addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_14c

    .line 359
    const-string v1, "DPP add URI failure"

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    invoke-direct {v0, v12}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 365
    :cond_14c
    iget-object v2, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iput v1, v2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    .line 368
    const-string v1, "Authenticating"

    invoke-direct {v0, v1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 371
    iget-object v1, v0, Lcom/android/server/wifi/DppManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getSsidTranslator()Lcom/android/server/wifi/SsidTranslator;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/SsidTranslator;->getOriginalSsid(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    if-eqz v1, :cond_16c

    .line 373
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/DppManager;->encodeStringToUtf8Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_169
    move-object/from16 v20, v1

    goto :goto_173

    .line 375
    :cond_16c
    iget-object v1, v3, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/server/wifi/DppManager;->encodeStringToUtf8Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_169

    :goto_173
    if-eqz v10, :cond_17b

    .line 380
    iget-object v1, v3, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/server/wifi/DppManager;->encodeStringToUtf8Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :cond_17b
    move-object/from16 v21, v13

    .line 383
    iget-object v1, v0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v2, v0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    iget-object v3, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v3, v3, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    if-ne v6, v15, :cond_18a

    move/from16 v23, v15

    goto :goto_18c

    :cond_18a
    move/from16 v23, v12

    :goto_18c
    const/16 v19, 0x0

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move/from16 v18, v3

    invoke-virtual/range {v16 .. v25}, Lcom/android/server/wifi/WifiNative;->startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z

    move-result v1

    if-nez v1, :cond_1a4

    .line 388
    const-string v1, "DPP Start Configurator Initiator failure"

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x6

    .line 391
    invoke-direct {v0, v1}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 395
    :cond_1a4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Success: Started DPP Initiator with peer ID "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v2, v2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    return-void

    .line 324
    :cond_1ba
    :try_start_1ba
    const-string v1, "Key management must be either PSK or SAE"

    invoke-static {v11, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    iget-object v0, v0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v0, v9}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    .line 327
    new-array v0, v12, [I

    invoke-interface {v7, v9, v13, v13, v0}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_1c9
    .catch Landroid/os/RemoteException; {:try_start_1ba .. :try_end_1c9} :catch_1c9

    :catch_1c9
    return-void
.end method

.method public startDppAsEnrolleeInitiator(ILjava/lang/String;Landroid/os/IBinder;Ljava/lang/String;Landroid/net/wifi/IDppCallback;)V
    .registers 13

    .line 411
    const-string v0, "Ongoing request UID: "

    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/DppMetrics;->updateDppEnrolleeInitiatorRequests()V

    .line 412
    invoke-virtual {p0}, Lcom/android/server/wifi/DppManager;->isSessionInProgress()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "DppManager"

    if-eqz v1, :cond_3d

    .line 414
    :try_start_11
    const-string p2, "DPP request already in progress"

    invoke-static {v4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p3, p3, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", new UID: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    const/4 p1, -0x5

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    .line 421
    new-array p0, v3, [I

    invoke-interface {p5, p1, v2, v2, p0}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_3c} :catch_3c

    :catch_3c
    return-void

    .line 429
    :cond_3d
    new-instance v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;

    invoke-direct {v0, v2}, Lcom/android/server/wifi/DppManager$DppRequestInfo;-><init>(Lcom/android/server/wifi/DppManager-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    .line 430
    iput p1, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    .line 431
    iput-object p3, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->binder:Landroid/os/IBinder;

    .line 432
    iput-object p5, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    .line 433
    iput v3, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    .line 435
    invoke-direct {p0, v0}, Lcom/android/server/wifi/DppManager;->linkToDeath(Lcom/android/server/wifi/DppManager$DppRequestInfo;)Z

    move-result p1

    const/4 p3, 0x6

    if-nez p1, :cond_57

    .line 437
    invoke-direct {p0, p3}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 441
    :cond_57
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p5, p0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p5}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    .line 442
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object p5, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-wide v0, p5, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    const-wide/32 v5, 0x9c40

    add-long/2addr v0, v5

    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    .line 444
    iput-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    .line 445
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Interface "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": Initializing URI: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 448
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Lcom/android/server/wifi/WifiNative;->addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_9e

    .line 451
    const-string p1, "DPP add URI failure"

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    invoke-direct {p0, v3}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 455
    :cond_9e
    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iput p1, p2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    .line 458
    const-string p1, "Authenticating"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 460
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    iget-object p4, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p4, p4, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    invoke-virtual {p1, p2, p4, v3}, Lcom/android/server/wifi/WifiNative;->startDppEnrolleeInitiator(Ljava/lang/String;II)Z

    move-result p1

    if-nez p1, :cond_be

    .line 462
    const-string p1, "DPP Start Enrollee Initiator failure"

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    invoke-direct {p0, p3}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 469
    :cond_be
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Success: Started DPP Initiator with peer ID "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p2, p2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->peerId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public startDppAsEnrolleeResponder(ILjava/lang/String;Landroid/os/IBinder;Ljava/lang/String;ILandroid/net/wifi/IDppCallback;)V
    .registers 13

    .line 489
    const-string v0, "Ongoing request UID: "

    iget-object v1, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/DppMetrics;->updateDppEnrolleeResponderRequests()V

    .line 490
    invoke-virtual {p0}, Lcom/android/server/wifi/DppManager;->isSessionInProgress()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "DppManager"

    if-eqz v1, :cond_3d

    .line 492
    :try_start_10
    const-string p2, "DPP request already in progress"

    invoke-static {v3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p3, p3, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", new UID: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppMetrics:Lcom/android/server/wifi/DppMetrics;

    const/4 p1, -0x5

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/DppMetrics;->updateDppFailure(I)V

    const/4 p0, 0x0

    .line 499
    new-array p0, p0, [I

    invoke-interface {p6, p1, v2, v2, p0}, Landroid/net/wifi/IDppCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_3c} :catch_3c

    :catch_3c
    return-void

    .line 507
    :cond_3d
    new-instance v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;

    invoke-direct {v0, v2}, Lcom/android/server/wifi/DppManager$DppRequestInfo;-><init>(Lcom/android/server/wifi/DppManager-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    .line 508
    iput p1, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    .line 509
    iput-object p3, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->binder:Landroid/os/IBinder;

    .line 510
    iput-object p6, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    const/4 p1, 0x1

    .line 511
    iput p1, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    .line 513
    invoke-direct {p0, v0}, Lcom/android/server/wifi/DppManager;->linkToDeath(Lcom/android/server/wifi/DppManager$DppRequestInfo;)Z

    move-result p1

    const/4 p3, 0x6

    if-nez p1, :cond_58

    .line 515
    invoke-direct {p0, p3}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 519
    :cond_58
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p6, p0, Lcom/android/server/wifi/DppManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p6}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    .line 520
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object p6, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-wide v0, p6, Lcom/android/server/wifi/DppManager$DppRequestInfo;->startTime:J

    const-wide/32 v4, 0x493e0

    add-long/2addr v0, v4

    invoke-virtual {p1, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    .line 522
    iput-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    .line 523
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Interface "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " Product Info: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " Curve: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 529
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p1

    if-eqz p1, :cond_a6

    .line 530
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    .line 532
    invoke-direct {p0, p5}, Lcom/android/server/wifi/DppManager;->convertEasyConnectCryptographyCurveToHidlDppCurve(I)I

    move-result p5

    .line 531
    invoke-virtual {p1, p2, p4, p5}, Lcom/android/server/wifi/WifiNative;->generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;

    move-result-object v2

    :cond_a6
    if-eqz v2, :cond_115

    .line 535
    iget p1, v2, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->bootstrapId:I

    if-ltz p1, :cond_115

    iget-object p1, v2, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->uri:Ljava/lang/String;

    .line 536
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_b5

    goto :goto_115

    .line 542
    :cond_b5
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p2, v2, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->bootstrapId:I

    iput p2, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->bootstrapId:I

    .line 543
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "BootstrapId:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p2, p2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->bootstrapId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " URI: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, v2, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->uri:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 545
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p2, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    iget p4, v2, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->listenChannel:I

    invoke-virtual {p1, p2, p4}, Lcom/android/server/wifi/WifiNative;->startDppEnrolleeResponder(Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_ef

    .line 546
    const-string p1, "DPP Start Enrollee Responder failure"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    invoke-direct {p0, p3}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 552
    :cond_ef
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Success: Started DPP Enrollee Responder on listen channel "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, v2, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->listenChannel:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    .line 556
    :try_start_102
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget-object p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->callback:Landroid/net/wifi/IDppCallback;

    iget-object p2, v2, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->uri:Ljava/lang/String;

    invoke-interface {p1, p2}, Landroid/net/wifi/IDppCallback;->onBootstrapUriGenerated(Ljava/lang/String;)V
    :try_end_10b
    .catch Landroid/os/RemoteException; {:try_start_102 .. :try_end_10b} :catch_10c

    return-void

    .line 558
    :catch_10c
    const-string p1, " onBootstrapUriGenerated Callback failure"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    invoke-direct {p0, p3}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void

    .line 537
    :cond_115
    :goto_115
    const-string p1, "DPP request to generate URI failed"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0xb

    .line 538
    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->onFailure(I)V

    return-void
.end method

.method public stopDppSession(I)V
    .registers 6

    .line 570
    invoke-virtual {p0}, Lcom/android/server/wifi/DppManager;->isSessionInProgress()Z

    move-result v0

    const-string v1, "UID "

    if-nez v0, :cond_1d

    .line 571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " called stop DPP session with no active DPP session"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    return-void

    .line 575
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v2, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    const-string v3, "DppManager"

    if-eq v2, p1, :cond_46

    .line 576
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " called stop DPP session but UID "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget p0, p0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " has started it"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 582
    :cond_46
    iget p1, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    if-nez p1, :cond_59

    .line 583
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v0, p0, Lcom/android/server/wifi/DppManager;->mClientIfaceName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNative;->stopDppInitiator(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_59

    .line 584
    const-string p1, "Failed to stop DPP Initiator"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    :cond_59
    iget-object p1, p0, Lcom/android/server/wifi/DppManager;->mDppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    .line 589
    iget-boolean p1, p1, Lcom/android/server/wifi/DppManager$DppRequestInfo;->connStatusRequested:Z

    if-eqz p1, :cond_68

    .line 590
    const-string p1, "skip DPP resource cleanup - waiting for send connection status result"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    return-void

    .line 594
    :cond_68
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager;->cleanupDppResources()V

    .line 596
    const-string p1, "Success: Stopped DPP Session"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/DppManager;->logd(Ljava/lang/String;)V

    return-void
.end method
