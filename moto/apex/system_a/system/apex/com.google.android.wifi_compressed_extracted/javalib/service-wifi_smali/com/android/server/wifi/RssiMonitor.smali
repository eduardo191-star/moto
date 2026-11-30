.class public Lcom/android/server/wifi/RssiMonitor;
.super Ljava/lang/Object;
.source "RssiMonitor.java"


# instance fields
.field private mAppThresholds:[I

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private mEnableClientRssiMonitor:Z

.field private final mInterfaceName:Ljava/lang/String;

.field private final mRssiEventHandler:Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;

.field private mRssiRanges:[B

.field private final mUpdateCapabilityRunnable:Ljava/lang/Runnable;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInfo:Landroid/net/wifi/WifiInfo;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method static bridge synthetic -$$Nest$fgetmEnableClientRssiMonitor(Lcom/android/server/wifi/RssiMonitor;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/RssiMonitor;->mEnableClientRssiMonitor:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/RssiMonitor;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/RssiMonitor;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/RssiMonitor;)Lcom/android/server/wifi/WifiGlobals;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/RssiMonitor;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleRssiBreachRestartRssiMonitor(Lcom/android/server/wifi/RssiMonitor;B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->handleRssiBreachRestartRssiMonitor(B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogd(Lcom/android/server/wifi/RssiMonitor;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessClientRssiThresholdBreached(Lcom/android/server/wifi/RssiMonitor;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->processClientRssiThresholdBreached(I)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiThreadRunner;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/WifiNative;Ljava/lang/String;Ljava/lang/Runnable;Lcom/android/server/wifi/DeviceConfigFacade;)V
    .registers 10

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/android/server/wifi/RssiMonitor;->mVerboseLoggingEnabled:Z

    .line 44
    iput-boolean v0, p0, Lcom/android/server/wifi/RssiMonitor;->mEnableClientRssiMonitor:Z

    .line 45
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mAppThresholds:[I

    .line 46
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiRanges:[B

    .line 91
    new-instance v0, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;-><init>(Lcom/android/server/wifi/RssiMonitor;)V

    iput-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiEventHandler:Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;

    .line 51
    iput-object p1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 52
    iput-object p2, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 53
    iput-object p3, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiInfo:Landroid/net/wifi/WifiInfo;

    .line 54
    iput-object p4, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 55
    iput-object p5, p0, Lcom/android/server/wifi/RssiMonitor;->mInterfaceName:Ljava/lang/String;

    .line 56
    iput-object p6, p0, Lcom/android/server/wifi/RssiMonitor;->mUpdateCapabilityRunnable:Ljava/lang/Runnable;

    .line 57
    iput-object p7, p0, Lcom/android/server/wifi/RssiMonitor;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    return-void
.end method

.method private disableClientRssiMonitorAndUpdateThresholds(I)V
    .registers 3

    const/4 v0, 0x0

    .line 213
    iput-boolean v0, p0, Lcom/android/server/wifi/RssiMonitor;->mEnableClientRssiMonitor:Z

    .line 214
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->updateRssiRangesAndStartMonitor(I)V

    return-void
.end method

.method private enableClientRssiMonitorAndUpdateThresholds(I)V
    .registers 3

    const/4 v0, 0x1

    .line 208
    iput-boolean v0, p0, Lcom/android/server/wifi/RssiMonitor;->mEnableClientRssiMonitor:Z

    .line 209
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->updateRssiRangesAndStartMonitor(I)V

    return-void
.end method

.method private getTag()Ljava/lang/String;
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RssiMonitor["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor;->mInterfaceName:Ljava/lang/String;

    if-nez p0, :cond_d

    const-string p0, "unknown"

    :cond_d
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleRssiBreachRestartRssiMonitor(B)V
    .registers 7

    const/16 v0, 0x7f

    if-eq p1, v0, :cond_53

    const/16 v0, -0x80

    if-ne p1, v0, :cond_9

    goto :goto_53

    :cond_9
    const/4 v0, 0x1

    move v1, v0

    .line 106
    :goto_b
    iget-object v2, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiRanges:[B

    array-length v3, v2

    if-ge v1, v3, :cond_52

    .line 107
    aget-byte v3, v2, v1

    if-ge p1, v3, :cond_4f

    sub-int/2addr v1, v0

    .line 111
    aget-byte v0, v2, v1

    .line 115
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v1, p1}, Landroid/net/wifi/WifiInfo;->setRssi(I)V

    .line 116
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mUpdateCapabilityRunnable:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 117
    invoke-direct {p0, v3, v0}, Lcom/android/server/wifi/RssiMonitor;->startRssiMonitoringOffload(BB)I

    move-result v1

    .line 118
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Re-program RSSI thresholds : ["

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "], curRssi="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ret="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->logd(Ljava/lang/String;)V

    return-void

    :cond_4f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_52
    return-void

    .line 103
    :cond_53
    :goto_53
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Process RSSI thresholds: Invalid rssi "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3

    .line 61
    iget-boolean v0, p0, Lcom/android/server/wifi/RssiMonitor;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 62
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->getTag()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    return-void
.end method

.method private mergeAppFrameworkThresholds([I)[I
    .registers 3

    .line 267
    iget-boolean v0, p0, Lcom/android/server/wifi/RssiMonitor;->mEnableClientRssiMonitor:Z

    if-eqz v0, :cond_16

    .line 268
    array-length v0, p1

    add-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    .line 270
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 271
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->getClientRssiMonitorThresholdDbm()I

    move-result p0

    aput p0, p1, v0

    :cond_16
    return-object p1
.end method

.method private processClientRssiThresholdBreached(I)V
    .registers 5

    .line 94
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiShortIntervalMillis()I

    move-result v0

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Client mode RSSI monitor threshold breach event. RSSI polling interval changed to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ms, disable client mode RSSI monitor"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/RssiMonitor;->logd(Ljava/lang/String;)V

    .line 97
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalMillis(I)V

    .line 98
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->disableClientRssiMonitorAndUpdateThresholds(I)V

    return-void
.end method

.method private setAutoPollRssiInterval()V
    .registers 3

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalOverridden(Z)V

    .line 300
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiShortIntervalMillis()I

    move-result v0

    .line 301
    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalMillis(I)V

    return-void
.end method

.method private setFixedPollRssiInterval(I)V
    .registers 4

    .line 305
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalOverridden(Z)V

    .line 306
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalMillis(I)V

    .line 307
    iget-boolean p1, p0, Lcom/android/server/wifi/RssiMonitor;->mEnableClientRssiMonitor:Z

    if-eqz p1, :cond_18

    .line 308
    iget-object p1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->disableClientRssiMonitorAndUpdateThresholds(I)V

    :cond_18
    return-void
.end method

.method private setLongPollRssiInterval()V
    .registers 4

    .line 180
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiLongIntervalMillis()I

    move-result v0

    .line 181
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v1

    if-ne v1, v0, :cond_f

    return-void

    .line 184
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RSSI polling interval changed to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ms, enable client mode RSSI monitor"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/RssiMonitor;->logd(Ljava/lang/String;)V

    .line 186
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalMillis(I)V

    .line 187
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/RssiMonitor;->enableClientRssiMonitorAndUpdateThresholds(I)V

    return-void
.end method

.method private startRssiMonitoringOffload(BB)I
    .registers 5

    .line 126
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mInterfaceName:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiEventHandler:Lcom/android/server/wifi/RssiMonitor$RssiEventHandler;

    invoke-virtual {v0, v1, p1, p2, p0}, Lcom/android/server/wifi/WifiNative;->startRssiMonitoring(Ljava/lang/String;BBLcom/android/server/wifi/WifiNative$WifiRssiEventHandler;)I

    move-result p0

    return p0
.end method

.method private stopRssiMonitoringOffload()I
    .registers 2

    .line 130
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object p0, p0, Lcom/android/server/wifi/RssiMonitor;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiNative;->stopRssiMonitoring(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private updateRssiRangesAndStartMonitor(I)V
    .registers 8

    .line 239
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mAppThresholds:[I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/RssiMonitor;->mergeAppFrameworkThresholds([I)[I

    move-result-object v0

    .line 240
    array-length v1, v0

    const/4 v2, 0x0

    if-nez v1, :cond_12

    .line 241
    new-array p1, v2, [B

    iput-object p1, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiRanges:[B

    .line 242
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->stopRssiMonitoringOffload()I

    return-void

    .line 245
    :cond_12
    array-length v1, v0

    add-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    .line 246
    array-length v1, v0

    add-int/lit8 v1, v1, -0x2

    const/16 v3, -0x80

    aput v3, v0, v1

    .line 247
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    const/16 v4, 0x7f

    aput v4, v0, v1

    .line 248
    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    .line 249
    array-length v1, v0

    new-array v1, v1, [B

    .line 250
    :goto_2d
    array-length v5, v0

    if-ge v2, v5, :cond_61

    .line 251
    aget v5, v0, v2

    if-gt v5, v4, :cond_3c

    if-lt v5, v3, :cond_3c

    int-to-byte v5, v5

    .line 253
    aput-byte v5, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 255
    :cond_3c
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->getTag()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal value "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " for RSSI thresholds: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 255
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->stopRssiMonitoringOffload()I

    return-void

    .line 261
    :cond_61
    iput-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiRanges:[B

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Updated RSSI thresholds="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiRanges:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/RssiMonitor;->logd(Ljava/lang/String;)V

    int-to-byte p1, p1

    .line 263
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->handleRssiBreachRestartRssiMonitor(B)V

    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 152
    iput-boolean p1, p0, Lcom/android/server/wifi/RssiMonitor;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public overridePollRssiInterval(I)V
    .registers 3

    .line 289
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isPollRssiIntervalOverridden()Z

    move-result v0

    if-eqz v0, :cond_e

    if-nez p1, :cond_e

    .line 290
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->setAutoPollRssiInterval()V

    return-void

    :cond_e
    if-lez p1, :cond_13

    .line 294
    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->setFixedPollRssiInterval(I)V

    :cond_13
    return-void
.end method

.method public reset()V
    .registers 3

    const/4 v0, 0x0

    .line 137
    iput-boolean v0, p0, Lcom/android/server/wifi/RssiMonitor;->mEnableClientRssiMonitor:Z

    .line 138
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mAppThresholds:[I

    .line 139
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mRssiRanges:[B

    .line 140
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isPollRssiIntervalOverridden()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 141
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiShortIntervalMillis()I

    move-result v0

    .line 142
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalMillis(I)V

    .line 144
    :cond_1e
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->stopRssiMonitoringOffload()I

    return-void
.end method

.method public setShortPollRssiInterval()V
    .registers 4

    .line 194
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isPollRssiIntervalOverridden()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_17

    .line 197
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiShortIntervalMillis()I

    move-result v0

    .line 198
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v1

    if-ne v1, v0, :cond_18

    :goto_17
    return-void

    .line 201
    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RSSI polling interval changed to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ms, disable client mode RSSI monitor"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/RssiMonitor;->logd(Ljava/lang/String;)V

    .line 203
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiGlobals;->setPollRssiIntervalMillis(I)V

    .line 204
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/RssiMonitor;->disableClientRssiMonitorAndUpdateThresholds(I)V

    return-void
.end method

.method public updateAppThresholdsAndStartMonitor([I)V
    .registers 4

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received app signal strength thresholds: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/RssiMonitor;->logd(Ljava/lang/String;)V

    .line 223
    iput-object p1, p0, Lcom/android/server/wifi/RssiMonitor;->mAppThresholds:[I

    .line 224
    iget-object p1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/RssiMonitor;->updateRssiRangesAndStartMonitor(I)V

    return-void
.end method

.method public updatePollRssiInterval(I)V
    .registers 6

    .line 162
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isAdjustPollRssiIntervalEnabled()Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 163
    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isAdjustPollRssiIntervalEnabled()Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 164
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isPollRssiIntervalOverridden()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_3c

    .line 167
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    .line 168
    iget-object v1, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->getClientRssiMonitorThresholdDbm()I

    move-result v1

    .line 169
    iget-object v2, p0, Lcom/android/server/wifi/RssiMonitor;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->getClientRssiMonitorHysteresisDb()I

    move-result v2

    const/4 v3, 0x3

    if-ne p1, v3, :cond_35

    add-int/2addr v2, v1

    if-lt v0, v2, :cond_35

    .line 172
    invoke-direct {p0}, Lcom/android/server/wifi/RssiMonitor;->setLongPollRssiInterval()V

    return-void

    :cond_35
    if-ne p1, v3, :cond_39

    if-ge v0, v1, :cond_3c

    .line 175
    :cond_39
    invoke-virtual {p0}, Lcom/android/server/wifi/RssiMonitor;->setShortPollRssiInterval()V

    :cond_3c
    :goto_3c
    return-void
.end method
