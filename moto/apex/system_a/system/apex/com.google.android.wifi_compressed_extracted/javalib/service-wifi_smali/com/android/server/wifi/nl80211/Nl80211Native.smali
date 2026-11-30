.class public Lcom/android/server/wifi/nl80211/Nl80211Native;
.super Ljava/lang/Object;
.source "Nl80211Native.java"


# static fields
.field static final ENODEV_RESTART_THRESHOLD:I = 0x3

.field private static final PNO_SCAN_DEFAULT_FREQS_2G:[I

.field private static final PNO_SCAN_DEFAULT_FREQS_5G:[I


# instance fields
.field private final mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

.field private final mApInterfaceInfos:Landroid/util/ArrayMap;

.field private mAssociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private final mBandToWiphyIndex:Landroid/util/SparseIntArray;

.field private mChannelSwitchCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private final mClientInterfaceInfos:Landroid/util/ArrayMap;

.field private mConnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mCountryCode:Ljava/lang/String;

.field private final mCountryCodeChangedListeners:Landroid/util/ArrayMap;

.field private mDisassociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mDisconnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mIsInitialized:Z

.field private final mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

.field private mNewScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private final mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

.field private final mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

.field private mRegChangedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mRoamCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mScanAbortedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mSchedScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mSchedScanStoppedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mStationAddedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mStationRemovedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

.field private mUseNl80211Override:Z

.field private final mUseWificond:Z

.field private volatile mVerboseLoggingEnabled:Z

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;


# direct methods
.method public static synthetic $r8$lambda$7p6mACtZTKzpo0kG__D1ToeTPnI(Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;Ljava/lang/String;)V
    .registers 2

    .line 2010
    invoke-interface {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;->onCountryCodeChanged(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0xa

    .line 104
    new-array v0, v0, [I

    fill-array-data v0, :array_14

    sput-object v0, Lcom/android/server/wifi/nl80211/Nl80211Native;->PNO_SCAN_DEFAULT_FREQS_2G:[I

    const/16 v0, 0x8

    .line 106
    new-array v0, v0, [I

    fill-array-data v0, :array_2c

    sput-object v0, Lcom/android/server/wifi/nl80211/Nl80211Native;->PNO_SCAN_DEFAULT_FREQS_5G:[I

    return-void

    nop

    :array_14
    .array-data 4
        0x96c
        0x971
        0x976
        0x97b
        0x980
        0x985
        0x98f
        0x994
        0x999
        0x99e
    .end array-data

    :array_2c
    .array-data 4
        0x143c
        0x1450
        0x1464
        0x1478
        0x1671
        0x1685
        0x1699
        0x16ad
    .end array-data
.end method

.method public constructor <init>(Lcom/android/server/wifi/nl80211/Nl80211Proxy;Lcom/android/server/wifi/nl80211/Nl80211Utils;Lcom/android/server/wifi/util/NetdWrapper;Landroid/net/wifi/nl80211/WifiNl80211Manager;Lcom/android/server/wifi/WifiInjector;Z)V
    .registers 8

    .line 685
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    .line 166
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    .line 167
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    .line 169
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    .line 170
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCode:Ljava/lang/String;

    .line 171
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCodeChangedListeners:Landroid/util/ArrayMap;

    .line 175
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNewScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 199
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mScanAbortedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 225
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mSchedScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 244
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mSchedScanStoppedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 300
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mAssociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 311
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mConnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 322
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRoamCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 344
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mDisassociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 356
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mDisconnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 368
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mStationAddedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 401
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mStationRemovedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 435
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mChannelSwitchCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    .line 686
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    .line 687
    iput-object p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    .line 688
    iput-object p3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    .line 689
    iput-object p4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    .line 690
    iput-object p5, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 691
    iput-boolean p6, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mUseWificond:Z

    .line 692
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "useWificond: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Nl80211Native"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    new-instance p1, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native;)V

    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRegChangedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    return-void
.end method

.method private eraseBandToWiphyIndexMapping(I)V
    .registers 4

    .line 1868
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v0

    :goto_6
    if-ltz v0, :cond_14

    .line 1870
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->removeAt(I)V

    .line 1871
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v0

    goto :goto_6

    :cond_14
    return-void
.end method

.method private generatePnoScanPlans(Lcom/android/server/wifi/nl80211/PnoSettings;Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;)Ljava/util/List;
    .registers 7

    .line 1600
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/PnoSettings;->getIntervalMillis()J

    move-result-wide v0

    .line 1601
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/PnoSettings;->getScanIntervalMultiplier()I

    move-result p0

    int-to-long v2, p0

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int p0, v0

    const/4 v0, 0x2

    .line 1604
    iget v1, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxNumScanPlans:I

    if-gt v0, v1, :cond_40

    iget v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxScanPlanIntervalSeconds:I

    if-gt p0, v0, :cond_40

    .line 1606
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/PnoSettings;->getScanIterations()I

    move-result v0

    iget p2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxScanPlanIterations:I

    if-le v0, p2, :cond_20

    goto :goto_40

    .line 1610
    :cond_20
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 1611
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;

    .line 1612
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/PnoSettings;->getIntervalMillis()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/PnoSettings;->getScanIterations()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;-><init>(II)V

    .line 1611
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1613
    new-instance p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;-><init>(II)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2

    .line 1607
    :cond_40
    :goto_40
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method protected static getScanFlagForScanType(ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;)I
    .registers 4

    .line 1295
    const-string v0, "Nl80211Native"

    if-eqz p0, :cond_2a

    const/4 v1, 0x1

    if-eq p0, v1, :cond_23

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1c

    .line 1311
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Received invalid scan type "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_31

    .line 1307
    :cond_1c
    iget-boolean p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsHighAccuracyOneShotScan:Z

    if-eqz p1, :cond_31

    const/16 p0, 0x400

    return p0

    .line 1302
    :cond_23
    iget-boolean p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsLowPowerOneShotScan:Z

    if-eqz p1, :cond_31

    const/16 p0, 0x200

    return p0

    .line 1297
    :cond_2a
    iget-boolean p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsLowSpanOneShotScan:Z

    if-eqz p1, :cond_31

    const/16 p0, 0x100

    return p0

    .line 1314
    :cond_31
    :goto_31
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring unsupported scan type "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private handleIfaceTeardown(Ljava/lang/String;)V
    .registers 5

    .line 852
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_34

    .line 854
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 855
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 858
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    .line 859
    invoke-direct {p0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->eraseBandToWiphyIndexMapping(I)V

    .line 862
    :cond_29
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_34

    .line 863
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->unregisterCountryCodeCallbacks()V

    :cond_34
    :goto_34
    return-void
.end method

.method private notifyCountryCodeChangedListeners(Ljava/lang/String;)V
    .registers 5

    .line 2007
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCodeChangedListeners:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2008
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;

    .line 2009
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    .line 2010
    new-instance v2, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_a

    :cond_2b
    return-void
.end method

.method private registerCallbacksForApIface()V
    .registers 4

    .line 1111
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x13

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mStationAddedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1113
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x14

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mStationRemovedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1115
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x58

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mChannelSwitchCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    return-void
.end method

.method private registerCallbacksForClientIface()V
    .registers 4

    .line 997
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x22

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNewScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 999
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x23

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mScanAbortedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1001
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x4d

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mSchedScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1003
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x4e

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mSchedScanStoppedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1007
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x26

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mAssociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1009
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x28

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mDisassociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1011
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x2e

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mConnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1013
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x30

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mDisconnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1015
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x2f

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRoamCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    return-void
.end method

.method private registerCountryCodeCallbacks()V
    .registers 4

    .line 1044
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x24

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRegChangedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1045
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x71

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRegChangedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->registerBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    return-void
.end method

.method private trimScanSsids(Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;Ljava/util/List;)Ljava/util/List;
    .registers 10

    .line 1321
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1322
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1323
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1324
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 1325
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    iget v4, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxNumScanSsids:I

    if-lt v3, v4, :cond_2b

    .line 1326
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 1327
    :cond_2b
    array-length v3, v2

    const/16 v4, 0x20

    if-le v3, v4, :cond_34

    .line 1328
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 1330
    :cond_34
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 1334
    :cond_38
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x0

    move v2, p2

    :goto_3e
    const-string v3, "Nl80211Native"

    if-ge v2, p1, :cond_60

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, [B

    .line 1335
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Skipped too-long ssid: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3e

    .line 1337
    :cond_60
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_64
    if-ge p2, p1, :cond_84

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p2, p2, 0x1

    check-cast v0, [B

    .line 1338
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Max scan ssids exceeded, skipping ssid: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1339
    invoke-static {v0}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1338
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_64

    :cond_84
    return-object p0
.end method

.method private unregisterCallbacksForApIface()V
    .registers 4

    .line 1120
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x13

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mStationAddedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1122
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x14

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mStationRemovedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1124
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x58

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mChannelSwitchCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    return-void
.end method

.method private unregisterCallbacksForClientIface()V
    .registers 4

    .line 1021
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x22

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNewScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1023
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x23

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mScanAbortedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1025
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x4d

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mSchedScanResultsCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1027
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x4e

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mSchedScanStoppedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1031
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x26

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mAssociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1033
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x28

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mDisassociateCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1035
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x2e

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mConnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1037
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x30

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mDisconnectCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1039
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x2f

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRoamCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    return-void
.end method

.method private unregisterCountryCodeCallbacks()V
    .registers 4

    .line 1050
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x24

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRegChangedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    .line 1051
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v1, 0x71

    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mRegChangedCallback:Lcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->unregisterBroadcastCallback(SLcom/android/server/wifi/nl80211/Nl80211BroadcastMonitor$Nl80211BroadcastCallback;)Z

    return-void
.end method

.method private updateBandToWiphyIndexMapping(ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;)V
    .registers 9

    .line 1830
    iget-object v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band2g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 1831
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    const/4 v2, 0x1

    .line 1832
    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v1

    const/4 v3, 0x0

    if-ltz v1, :cond_14

    move v1, v2

    goto :goto_15

    :cond_14
    move v1, v3

    .line 1833
    :goto_15
    const-string v4, "Nl80211Native"

    if-nez v0, :cond_31

    if-nez v1, :cond_31

    .line 1834
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v2, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 1835
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Added 2.4 GHz support at wiphy index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1839
    :cond_31
    iget-object v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band5g:Ljava/util/List;

    .line 1840
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->bandDfs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_46

    goto :goto_48

    :cond_46
    move v0, v3

    goto :goto_49

    :cond_48
    :goto_48
    move v0, v2

    .line 1841
    :goto_49
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_54

    move v1, v2

    goto :goto_55

    :cond_54
    move v1, v3

    :goto_55
    if-eqz v0, :cond_75

    if-nez v1, :cond_75

    .line 1843
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v5, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 1844
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 1845
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Added 5 GHz support at wiphy index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1849
    :cond_75
    iget-object v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band6g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 1850
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    const/16 v5, 0x8

    .line 1851
    invoke-virtual {v1, v5}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_89

    move v1, v2

    goto :goto_8a

    :cond_89
    move v1, v3

    :goto_8a
    if-nez v0, :cond_a4

    if-nez v1, :cond_a4

    .line 1853
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v5, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 1854
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Added 6 GHz support at wiphy index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1858
    :cond_a4
    iget-object p2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object p2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band60g:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    .line 1859
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    const/16 v1, 0x10

    .line 1860
    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_b7

    goto :goto_b8

    :cond_b7
    move v2, v3

    :goto_b8
    if-nez p2, :cond_d2

    if-nez v2, :cond_d2

    .line 1862
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v1, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 1863
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Added 60 GHz support at wiphy index: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d2
    return-void
.end method

.method private updateIfaceInfoAfterRegChanged()V
    .registers 7

    .line 2064
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->clearWiphyInfoCaches()V

    .line 2067
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 2068
    new-instance v1, Landroid/util/ArraySet;

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "Nl80211Native"

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 2069
    iget-object v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyInfo(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    move-result-object v4

    if-nez v4, :cond_45

    .line 2071
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Could not get WiphyInfo for index "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    .line 2075
    :cond_45
    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2076
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->updateBandToWiphyIndexMapping(ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;)V

    goto :goto_19

    .line 2080
    :cond_50
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_aa

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;

    .line 2081
    iget-object v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    iget-object v5, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_8b

    .line 2083
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Iface "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifName:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " in mClientInterfaceInfos is not in mActiveIfaceToWiphyIndex!"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a

    .line 2088
    :cond_8b
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    if-nez v4, :cond_a7

    .line 2090
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Did not get new wiphy info for iface "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifName:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a

    .line 2093
    :cond_a7
    iput-object v4, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    goto :goto_5a

    :cond_aa
    return-void
.end method

.method private useWificond()Z
    .registers 2

    .line 779
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mUseWificond:Z

    if-eqz v0, :cond_a

    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mUseNl80211Override:Z

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static wificondScansToNl80211NativeScans(Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 1373
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1374
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/nl80211/NativeScanResult;

    .line 1375
    new-instance v2, Lcom/android/server/wifi/nl80211/NativeScanResult;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/nl80211/NativeScanResult;-><init>(Landroid/net/wifi/nl80211/NativeScanResult;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1e
    return-object v0
.end method


# virtual methods
.method public abortScan(Ljava/lang/String;)V
    .registers 5

    .line 1669
    const-string v0, "Cannot abort scan when iface isn\'t scanning: "

    const-string v1, "Cannot abort scan for untracked iface: "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1670
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->abortScan(Ljava/lang/String;)V

    return-void

    .line 1674
    :cond_10
    monitor-enter p0

    if-nez p1, :cond_1e

    .line 1676
    :try_start_13
    const-string p1, "Nl80211Native"

    const-string v0, "ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1677
    monitor-exit p0

    return-void

    :catchall_1c
    move-exception p1

    goto :goto_51

    .line 1679
    :cond_1e
    iget-boolean v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v2, :cond_24

    monitor-exit p0

    return-void

    .line 1681
    :cond_24
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;

    if-nez v2, :cond_39

    .line 1683
    const-string v0, "Nl80211Native"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1684
    monitor-exit p0

    return-void

    .line 1687
    :cond_39
    iget-boolean v1, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->scanning:Z

    if-nez v1, :cond_48

    .line 1688
    const-string v1, "Nl80211Native"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1689
    monitor-exit p0

    return-void

    .line 1692
    :cond_48
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v0, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifIndex:I

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->abortScan(I)V

    .line 1693
    monitor-exit p0

    return-void

    :goto_51
    monitor-exit p0
    :try_end_52
    .catchall {:try_start_13 .. :try_end_52} :catchall_1c

    throw p1
.end method

.method public enableVerboseLogging(Z)V
    .registers 3

    .line 822
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 823
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {v0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->enableVerboseLogging(Z)V

    .line 826
    :cond_b
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public declared-synchronized getApInterfaceInfos()Ljava/util/Map;
    .registers 3

    monitor-enter p0

    .line 2208
    :try_start_1
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public getChannelsMhzForBand(I)[I
    .registers 7

    .line 1891
    const-string v0, "getChannelsMhzForBand: Unsupported band: "

    const-string v1, "getChannelsMhzForBand: Could not get wiphy info for index "

    const-string v2, "getChannelsMhzForBand: Wiphy index not recorded for band "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 1892
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->getChannelsMhzForBand(I)[I

    move-result-object p0

    return-object p0

    .line 1895
    :cond_13
    monitor-enter p0

    .line 1896
    :try_start_14
    iget-boolean v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    const/4 v4, 0x0

    if-nez v3, :cond_20

    new-array p1, v4, [I

    monitor-exit p0

    return-object p1

    :catchall_1d
    move-exception p1

    goto/16 :goto_bb

    .line 1898
    :cond_20
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v3

    if-gez v3, :cond_3d

    .line 1899
    const-string v0, "Nl80211Native"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1900
    new-array p1, v4, [I

    monitor-exit p0

    return-object p1

    .line 1902
    :cond_3d
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mBandToWiphyIndex:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    .line 1904
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyInfo(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    move-result-object v3

    if-nez v3, :cond_60

    .line 1906
    const-string p1, "Nl80211Native"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1908
    new-array p1, v4, [I

    monitor-exit p0

    return-object p1

    :cond_60
    const/4 v1, 0x1

    if-eq p1, v1, :cond_9a

    const/4 v1, 0x2

    if-eq p1, v1, :cond_95

    const/4 v1, 0x4

    if-eq p1, v1, :cond_90

    const/16 v1, 0x8

    if-eq p1, v1, :cond_8b

    const/16 v1, 0x10

    if-eq p1, v1, :cond_86

    .line 1929
    const-string v1, "Nl80211Native"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1930
    new-array p1, v4, [I

    monitor-exit p0

    return-object p1

    .line 1926
    :cond_86
    iget-object p1, v3, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band60g:Ljava/util/List;

    goto :goto_9e

    .line 1923
    :cond_8b
    iget-object p1, v3, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band6g:Ljava/util/List;

    goto :goto_9e

    .line 1920
    :cond_90
    iget-object p1, v3, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->bandDfs:Ljava/util/List;

    goto :goto_9e

    .line 1917
    :cond_95
    iget-object p1, v3, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band5g:Ljava/util/List;

    goto :goto_9e

    .line 1914
    :cond_9a
    iget-object p1, v3, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band2g:Ljava/util/List;

    .line 1934
    :goto_9e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1935
    :goto_a4
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_b9

    .line 1936
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aput v1, v0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_a4

    .line 1938
    :cond_b9
    monitor-exit p0

    return-object v0

    .line 1939
    :goto_bb
    monitor-exit p0
    :try_end_bc
    .catchall {:try_start_14 .. :try_end_bc} :catchall_1d

    throw p1
.end method

.method public declared-synchronized getClientInterfaceInfos()Ljava/util/Map;
    .registers 3

    monitor-enter p0

    .line 2200
    :try_start_1
    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-object v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public getDeviceWiphyCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;
    .registers 8

    .line 1773
    const-string v0, "getDeviceWiphyCapabilities: Failed to get wiphy info for index "

    const-string v1, "Using wiphy index "

    const-string v2, "Failed to get wiphy index for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1c

    .line 1774
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    .line 1775
    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->getDeviceWiphyCapabilities(Ljava/lang/String;)Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object p0

    if-nez p0, :cond_16

    return-object v4

    .line 1777
    :cond_16
    new-instance p1, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;-><init>(Landroid/net/wifi/nl80211/DeviceWiphyCapabilities;)V

    return-object p1

    .line 1780
    :cond_1c
    monitor-enter p0

    if-nez p1, :cond_2b

    .line 1782
    :try_start_1f
    const-string p1, "Nl80211Native"

    const-string v0, "ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1783
    monitor-exit p0

    return-object v4

    :catchall_28
    move-exception p1

    goto/16 :goto_d3

    .line 1786
    :cond_2b
    iget-boolean v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v3, :cond_38

    .line 1787
    const-string p1, "Nl80211Native"

    const-string v0, "Service is not initialized"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1788
    monitor-exit p0

    return-object v4

    .line 1791
    :cond_38
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyIndex(Ljava/lang/String;)I

    move-result v3

    const/4 v5, -0x1

    if-ne v3, v5, :cond_4c

    .line 1793
    const-string v0, "Nl80211Native"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1794
    monitor-exit p0

    return-object v4

    .line 1797
    :cond_4c
    const-string v2, "Nl80211Native"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1798
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {p1, v3}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyInfo(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    move-result-object p1

    if-nez p1, :cond_80

    .line 1800
    const-string p1, "Nl80211Native"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1802
    monitor-exit p0

    return-object v4

    .line 1805
    :cond_80
    new-instance v0, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    invoke-direct {v0}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;-><init>()V

    .line 1806
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-boolean v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211nSupported:Z

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setWifiStandardSupport(IZ)V

    .line 1808
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-boolean v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211acSupported:Z

    const/4 v3, 0x5

    invoke-virtual {v0, v3, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setWifiStandardSupport(IZ)V

    .line 1810
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-boolean v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211axSupported:Z

    const/4 v4, 0x6

    invoke-virtual {v0, v4, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setWifiStandardSupport(IZ)V

    .line 1812
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-boolean v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211beSupported:Z

    const/16 v4, 0x8

    invoke-virtual {v0, v4, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setWifiStandardSupport(IZ)V

    .line 1814
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-boolean v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is160MhzSupported:Z

    const/4 v4, 0x3

    invoke-virtual {v0, v4, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setChannelWidthSupported(IZ)V

    .line 1816
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-boolean v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80p80MhzSupported:Z

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setChannelWidthSupported(IZ)V

    .line 1818
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-boolean v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is320MhzSupported:Z

    invoke-virtual {v0, v3, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setChannelWidthSupported(IZ)V

    .line 1820
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setMaxNumberTxSpatialStreams(I)V

    .line 1821
    iget-object v1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setMaxNumberRxSpatialStreams(I)V

    .line 1822
    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->driverCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;

    iget p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;->maxNumAkmSuites:I

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->setMaxNumberAkms(I)V

    .line 1823
    monitor-exit p0

    return-object v0

    .line 1824
    :goto_d3
    monitor-exit p0
    :try_end_d4
    .catchall {:try_start_1f .. :try_end_d4} :catchall_28

    throw p1
.end method

.method public declared-synchronized getInterfaceNames()Ljava/util/List;
    .registers 4

    monitor-enter p0

    .line 840
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_2d

    const/4 v1, 0x0

    if-nez v0, :cond_8

    monitor-exit p0

    return-object v1

    .line 841
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getInterfaces()Ljava/util/List;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_8 .. :try_end_e} :catchall_2d

    if-nez v0, :cond_12

    .line 842
    monitor-exit p0

    return-object v1

    .line 844
    :cond_12
    :try_start_12
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 845
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    .line 846
    iget-object v2, v2, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2c
    .catchall {:try_start_12 .. :try_end_2c} :catchall_2d

    goto :goto_1b

    :catchall_2d
    move-exception v0

    goto :goto_31

    .line 848
    :cond_2f
    monitor-exit p0

    return-object v1

    :goto_31
    :try_start_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_2d

    throw v0
.end method

.method public declared-synchronized getInterfaces()Ljava/util/List;
    .registers 2

    monitor-enter p0

    .line 2191
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getInterfaces()Ljava/util/List;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public getMaxSsidsPerScan(Ljava/lang/String;)I
    .registers 7

    .line 1949
    const-string v0, "Failed to get wiphy info for index "

    const-string v1, "Failed to get wiphy index for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 1950
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->getMaxSsidsPerScan(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 1953
    :cond_11
    monitor-enter p0

    const/4 v2, 0x0

    if-nez p1, :cond_20

    .line 1955
    :try_start_15
    const-string p1, "Nl80211Native"

    const-string v0, "ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1956
    monitor-exit p0

    return v2

    :catchall_1e
    move-exception p1

    goto :goto_5b

    .line 1958
    :cond_20
    iget-boolean v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v3, :cond_26

    monitor-exit p0

    return v2

    .line 1960
    :cond_26
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v3, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyIndex(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_3a

    .line 1962
    const-string v0, "Nl80211Native"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1963
    monitor-exit p0

    return v2

    .line 1966
    :cond_3a
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {p1, v3}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyInfo(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    move-result-object p1

    if-nez p1, :cond_55

    .line 1968
    const-string p1, "Nl80211Native"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1969
    monitor-exit p0

    return v2

    .line 1972
    :cond_55
    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->scanCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    iget p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxNumScanSsids:I

    monitor-exit p0

    return p1

    .line 1973
    :goto_5b
    monitor-exit p0
    :try_end_5c
    .catchall {:try_start_15 .. :try_end_5c} :catchall_1e

    throw p1
.end method

.method public getScanResults(Ljava/lang/String;I)Ljava/util/List;
    .registers 4

    .line 1409
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1410
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    .line 1411
    invoke-virtual {p0, p1, p2}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->getScanResults(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    .line 1410
    invoke-static {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->wificondScansToNl80211NativeScans(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 1414
    :cond_11
    monitor-enter p0

    if-nez p1, :cond_24

    .line 1416
    :try_start_14
    const-string p1, "Nl80211Native"

    const-string p2, "ifaceName cannot be null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1417
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    monitor-exit p0

    return-object p1

    :catchall_22
    move-exception p1

    goto :goto_37

    .line 1419
    :cond_24
    iget-boolean p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez p2, :cond_2f

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    monitor-exit p0

    return-object p1

    .line 1422
    :cond_2f
    iget-object p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getScanResults(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 1423
    :goto_37
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_14 .. :try_end_38} :catchall_22

    throw p1
.end method

.method public declared-synchronized initialize()Z
    .registers 4

    const-string v0, "Initialization status: "

    monitor-enter p0

    .line 763
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_2e

    if-eqz v1, :cond_a

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 764
    :cond_a
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->initialize()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    .line 765
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->initialize()V

    .line 767
    const-string v1, "Nl80211Native"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z
    :try_end_2c
    .catchall {:try_start_a .. :try_end_2c} :catchall_2e

    monitor-exit p0

    return v0

    :catchall_2e
    move-exception v0

    :try_start_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw v0
.end method

.method public notifyCountryCodeChanged(Ljava/lang/String;)V
    .registers 5

    .line 2046
    const-string v0, "notifyCountryCodeChanged called with "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 2047
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->notifyCountryCodeChanged(Ljava/lang/String;)V

    return-void

    .line 2051
    :cond_e
    monitor-enter p0

    .line 2052
    :try_start_f
    iget-boolean v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v1, :cond_17

    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    goto :goto_2d

    .line 2054
    :cond_17
    const-string v1, "Nl80211Native"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2055
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->updateIfaceInfoAfterRegChanged()V

    .line 2056
    monitor-exit p0

    return-void

    :goto_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_f .. :try_end_2e} :catchall_15

    throw p1
.end method

.method public registerApCallback(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;)Z
    .registers 7

    .line 2120
    const-string v0, "No active interface found for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 2121
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->registerApCallback(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;)Z

    move-result p0

    return p0

    .line 2124
    :cond_f
    monitor-enter p0

    const/4 v1, 0x0

    if-nez p1, :cond_1e

    .line 2126
    :try_start_13
    const-string p1, "Nl80211Native"

    const-string p2, "ifaceName cannot be null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2127
    monitor-exit p0

    return v1

    :catchall_1c
    move-exception p1

    goto :goto_50

    :cond_1e
    if-nez p2, :cond_29

    .line 2130
    const-string p1, "Nl80211Native"

    const-string p2, "executor cannot be null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2131
    monitor-exit p0

    return v1

    :cond_29
    if-nez p3, :cond_34

    .line 2134
    const-string p1, "Nl80211Native"

    const-string p2, "callback cannot be null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2135
    monitor-exit p0

    return v1

    .line 2138
    :cond_34
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;

    if-nez v2, :cond_49

    .line 2140
    const-string p2, "Nl80211Native"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2141
    monitor-exit p0

    return v1

    .line 2144
    :cond_49
    iput-object p3, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;->callback:Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;

    .line 2145
    iput-object p2, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;->executor:Ljava/util/concurrent/Executor;

    const/4 p1, 0x1

    .line 2146
    monitor-exit p0

    return p1

    .line 2147
    :goto_50
    monitor-exit p0
    :try_end_51
    .catchall {:try_start_13 .. :try_end_51} :catchall_1c

    throw p1
.end method

.method public registerCountryCodeChangedListener(Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;)Z
    .registers 4

    .line 1986
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1987
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1, p2}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->registerCountryCodeChangedListener(Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$CountryCodeChangedListener;)Z

    move-result p0

    return p0

    .line 1990
    :cond_d
    monitor-enter p0

    const/4 v0, 0x0

    if-nez p1, :cond_1c

    .line 1992
    :try_start_11
    const-string p1, "Nl80211Native"

    const-string p2, "executor cannot be null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1993
    monitor-exit p0

    return v0

    :catchall_1a
    move-exception p1

    goto :goto_2f

    :cond_1c
    if-nez p2, :cond_27

    .line 1996
    const-string p1, "Nl80211Native"

    const-string p2, "listener cannot be null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1997
    monitor-exit p0

    return v0

    .line 2000
    :cond_27
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCodeChangedListeners:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 2001
    monitor-exit p0

    return p1

    .line 2002
    :goto_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_11 .. :try_end_30} :catchall_1a

    throw p1
.end method

.method public sendMgmtFrame(Ljava/lang/String;[BILjava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;)V
    .registers 7

    .line 2174
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 2175
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual/range {p0 .. p5}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->sendMgmtFrame(Ljava/lang/String;[BILjava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;)V

    return-void

    .line 2180
    :cond_c
    const-string p0, "Nl80211Native"

    const-string p1, "sendMgmtFrame was called even though we don\'t expect any users!"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2181
    invoke-static {}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline5;->m()V

    return-void
.end method

.method public declared-synchronized setUseNl80211Override(Z)V
    .registers 2

    monitor-enter p0

    .line 787
    :try_start_1
    iput-boolean p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mUseNl80211Override:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 788
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method public setWificondOnServiceDeadCallback(Ljava/lang/Runnable;)V
    .registers 3

    .line 810
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 811
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->setOnServiceDeadCallback(Ljava/lang/Runnable;)V

    return-void

    .line 815
    :cond_c
    const-string p0, "Nl80211Native"

    const-string p1, "setWificondOnServiceDeadCallback ignored when mUseWificond is false."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setupInterfaceForClientMode(Ljava/lang/String;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;)Z
    .registers 16

    move-object v7, p4

    .line 881
    const-string v8, "Failed to set interface "

    const-string v0, "Failed to get wiphy info for "

    const-string v1, "Notifying country code for client iface setup: "

    const-string v3, "Failed to get interface info for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v4

    if-eqz v4, :cond_16

    .line 882
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->setupInterfaceForClientMode(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$ScanEventCallback;Landroid/net/wifi/nl80211/WifiNl80211Manager$ScanEventCallback;)Z

    move-result v0

    return v0

    .line 889
    :cond_16
    monitor-enter p0

    const/4 v4, 0x0

    if-nez p1, :cond_26

    .line 891
    :try_start_1a
    const-string v0, "Nl80211Native"

    const-string v1, "ifaceName cannot be null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    monitor-exit p0

    return v4

    :catchall_23
    move-exception v0

    goto/16 :goto_fd

    :cond_26
    if-nez p2, :cond_31

    .line 895
    const-string v0, "Nl80211Native"

    const-string v1, "executor cannot be null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    monitor-exit p0

    return v4

    :cond_31
    if-nez p3, :cond_3c

    .line 899
    const-string v0, "Nl80211Native"

    const-string v1, "scanCallback cannot be null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 900
    monitor-exit p0

    return v4

    :cond_3c
    if-nez v7, :cond_47

    .line 903
    const-string v0, "Nl80211Native"

    const-string v1, "pnoScanCallback cannot be null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 904
    monitor-exit p0

    return v4

    .line 906
    :cond_47
    iget-boolean v9, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v9, :cond_4d

    monitor-exit p0

    return v4

    .line 908
    :cond_4d
    iget-object v9, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v9, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getInterfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    move-result-object v9

    if-nez v9, :cond_60

    .line 910
    const-string v0, "Nl80211Native"

    invoke-virtual {v3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 911
    monitor-exit p0

    return v4

    .line 914
    :cond_60
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v10, v9, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-virtual {v3, v10}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getCountryCode(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_80

    .line 915
    iget-object v10, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_80

    .line 916
    const-string v10, "Nl80211Native"

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 917
    iput-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCode:Ljava/lang/String;

    .line 918
    invoke-direct {p0, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->notifyCountryCodeChangedListeners(Ljava/lang/String;)V

    .line 921
    :cond_80
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v3, v9, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyInfo(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    move-result-object v1

    if-nez v1, :cond_9f

    .line 923
    const-string v1, "Nl80211Native"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v9, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    monitor-exit p0

    return v4

    .line 927
    :cond_9f
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 928
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerCallbacksForClientIface()V

    .line 930
    :cond_aa
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    move-object v4, v1

    new-instance v1, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;

    iget v3, v9, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->ifIndex:I

    move-object v2, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;-><init>(Ljava/lang/String;ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;Lcom/android/server/wifi/nl80211/Nl80211Native$ScanEventCallback;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c5

    .line 935
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerCountryCodeCallbacks()V

    .line 937
    :cond_c5
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_dd

    .line 938
    iget v0, v9, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-direct {p0, v0, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->updateBandToWiphyIndexMapping(ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;)V

    .line 939
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    iget v1, v9, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_dd
    .catchall {:try_start_1a .. :try_end_dd} :catchall_23

    .line 943
    :cond_dd
    :try_start_dd
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->setInterfaceUp(Ljava/lang/String;)V
    :try_end_e2
    .catch Ljava/lang/Exception; {:try_start_dd .. :try_end_e2} :catch_e3
    .catchall {:try_start_dd .. :try_end_e2} :catchall_23

    goto :goto_fa

    :catch_e3
    move-exception v0

    .line 945
    :try_start_e4
    const-string v1, "Nl80211Native"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " up"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 948
    :goto_fa
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 949
    :goto_fd
    monitor-exit p0
    :try_end_fe
    .catchall {:try_start_e4 .. :try_end_fe} :catchall_23

    throw v0
.end method

.method public setupInterfaceForSoftApMode(Ljava/lang/String;)Z
    .registers 8

    .line 1062
    const-string v0, "Failed to get wiphy info for "

    const-string v1, "Notifying country code for AP iface setup: "

    const-string v2, "Failed to get interface info for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 1063
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->setupInterfaceForSoftApMode(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 1066
    :cond_13
    monitor-enter p0

    const/4 v3, 0x0

    if-nez p1, :cond_23

    .line 1068
    :try_start_17
    const-string p1, "Nl80211Native"

    const-string v0, "ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1069
    monitor-exit p0

    return v3

    :catchall_20
    move-exception p1

    goto/16 :goto_b8

    .line 1071
    :cond_23
    iget-boolean v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v4, :cond_29

    monitor-exit p0

    return v3

    .line 1073
    :cond_29
    iget-object v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getInterfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    move-result-object v4

    if-nez v4, :cond_3c

    .line 1075
    const-string v0, "Nl80211Native"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1076
    monitor-exit p0

    return v3

    .line 1079
    :cond_3c
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v5, v4, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-virtual {v2, v5}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getCountryCode(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5c

    .line 1080
    iget-object v5, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5c

    .line 1081
    const-string v5, "Nl80211Native"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1082
    iput-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCode:Ljava/lang/String;

    .line 1083
    invoke-direct {p0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Native;->notifyCountryCodeChangedListeners(Ljava/lang/String;)V

    .line 1086
    :cond_5c
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v2, v4, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getWiphyInfo(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    move-result-object v1

    if-nez v1, :cond_7b

    .line 1088
    const-string p1, "Nl80211Native"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v4, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    monitor-exit p0

    return v3

    .line 1092
    :cond_7b
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_86

    .line 1093
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerCallbacksForApIface()V

    .line 1095
    :cond_86
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    new-instance v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;

    iget v3, v4, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->ifIndex:I

    invoke-direct {v2, p1, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1098
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 1099
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->registerCountryCodeCallbacks()V

    .line 1101
    :cond_9d
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b5

    .line 1102
    iget v0, v4, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->updateBandToWiphyIndexMapping(ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;)V

    .line 1103
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mActiveIfaceToWiphyIndex:Landroid/util/ArrayMap;

    iget v1, v4, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b5
    const/4 p1, 0x1

    .line 1106
    monitor-exit p0

    return p1

    .line 1107
    :goto_b8
    monitor-exit p0
    :try_end_b9
    .catchall {:try_start_17 .. :try_end_b9} :catchall_20

    throw p1
.end method

.method public signalPoll(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;
    .registers 8

    .line 1712
    const-string v0, "signalPoll: "

    const-string v1, "signalPoll: Failed to get station info for "

    const-string v2, "signalPoll: no active interface found for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_38

    .line 1713
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    .line 1714
    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->signalPoll(Ljava/lang/String;)Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;

    move-result-object p0

    if-nez p0, :cond_16

    return-object v4

    .line 1718
    :cond_16
    new-instance p1, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    invoke-direct {p1}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;-><init>()V

    iget v0, p0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->currentRssiDbm:I

    .line 1719
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setCurrentRssiDbm(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p1

    iget v0, p0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->txBitrateMbps:I

    .line 1720
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setTxBitrateMbps(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p1

    iget v0, p0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->rxBitrateMbps:I

    .line 1721
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setRxBitrateMbps(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p1

    iget p0, p0, Landroid/net/wifi/nl80211/WifiNl80211Manager$SignalPollResult;->associationFrequencyMHz:I

    .line 1722
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setAssociationFrequencyMHz(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p0

    .line 1723
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->build()Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;

    move-result-object p0

    return-object p0

    .line 1726
    :cond_38
    monitor-enter p0

    if-nez p1, :cond_47

    .line 1728
    :try_start_3b
    const-string p1, "Nl80211Native"

    const-string v0, "signalPoll: ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1729
    monitor-exit p0

    return-object v4

    :catchall_44
    move-exception p1

    goto/16 :goto_c3

    .line 1731
    :cond_47
    iget-boolean v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v3, :cond_4d

    monitor-exit p0

    return-object v4

    .line 1733
    :cond_4d
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;

    if-nez v3, :cond_62

    .line 1735
    const-string v0, "Nl80211Native"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1736
    monitor-exit p0

    return-object v4

    .line 1739
    :cond_62
    iget-boolean v2, v3, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->associated:Z

    if-eqz v2, :cond_ab

    iget-object v2, v3, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->associatedBssid:[B

    if-eqz v2, :cond_ab

    iget v5, v3, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->associatedFreqMhz:I

    if-nez v5, :cond_6f

    goto :goto_ab

    .line 1745
    :cond_6f
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v5, v3, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifIndex:I

    invoke-virtual {v0, v5, v2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getStationInfo(I[B)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;

    move-result-object v0

    if-nez v0, :cond_84

    .line 1748
    const-string v0, "Nl80211Native"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    monitor-exit p0

    return-object v4

    .line 1752
    :cond_84
    new-instance p1, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    invoke-direct {p1}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;-><init>()V

    iget v1, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->signalDbm:I

    .line 1753
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setCurrentRssiDbm(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p1

    iget v1, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->txBitrate100Kbps:I

    div-int/lit8 v1, v1, 0xa

    .line 1754
    invoke-virtual {p1, v1}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setTxBitrateMbps(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p1

    iget v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;->rxBitrate100Kbps:I

    div-int/lit8 v0, v0, 0xa

    .line 1755
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setRxBitrateMbps(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p1

    iget v0, v3, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->associatedFreqMhz:I

    .line 1756
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->setAssociationFrequencyMHz(I)Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;

    move-result-object p1

    .line 1757
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult$Builder;->build()Lcom/android/server/wifi/nl80211/Nl80211Native$SignalPollResult;

    move-result-object p1

    monitor-exit p0

    return-object p1

    .line 1741
    :cond_ab
    :goto_ab
    const-string v1, "Nl80211Native"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not associated"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1742
    monitor-exit p0

    return-object v4

    .line 1758
    :goto_c3
    monitor-exit p0
    :try_end_c4
    .catchall {:try_start_3b .. :try_end_c4} :catchall_44

    throw p1
.end method

.method public startPnoScan(Ljava/lang/String;Lcom/android/server/wifi/nl80211/PnoSettings;Ljava/util/concurrent/Executor;Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;)Z
    .registers 27

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 1451
    const-string v5, "No active interface found for "

    invoke-direct {v1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v6

    if-eqz v6, :cond_1d

    .line 1452
    iget-object v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    .line 1453
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoSettings;->toWificondPnoSettings()Landroid/net/wifi/nl80211/PnoSettings;

    move-result-object v2

    .line 1452
    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->startPnoScan(Ljava/lang/String;Landroid/net/wifi/nl80211/PnoSettings;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$PnoScanRequestCallback;)Z

    move-result v0

    return v0

    .line 1456
    :cond_1d
    monitor-enter p0

    const/4 v6, 0x0

    if-nez v0, :cond_2d

    .line 1458
    :try_start_21
    const-string v0, "Nl80211Native"

    const-string v2, "ifaceName cannot be null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1459
    monitor-exit p0

    return v6

    :catchall_2a
    move-exception v0

    goto/16 :goto_26d

    :cond_2d
    if-nez v2, :cond_38

    .line 1462
    const-string v0, "Nl80211Native"

    const-string v2, "pnoSettings cannot be null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1463
    monitor-exit p0

    return v6

    :cond_38
    if-nez v3, :cond_43

    .line 1466
    const-string v0, "Nl80211Native"

    const-string v2, "executor cannot be null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1467
    monitor-exit p0

    return v6

    :cond_43
    if-nez v4, :cond_4e

    .line 1470
    const-string v0, "Nl80211Native"

    const-string v2, "callback cannot be null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1471
    monitor-exit p0

    return v6

    .line 1473
    :cond_4e
    iget-boolean v7, v1, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v7, :cond_54

    monitor-exit p0

    return v6

    .line 1475
    :cond_54
    iget-object v7, v1, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;

    if-nez v7, :cond_69

    .line 1477
    const-string v2, "Nl80211Native"

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1478
    monitor-exit p0

    return v6

    .line 1481
    :cond_69
    iget-boolean v0, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->pnoScanStarted:Z

    if-eqz v0, :cond_74

    .line 1482
    const-string v0, "Nl80211Native"

    const-string v5, "Pno scan already started"

    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1485
    :cond_74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1486
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1487
    new-instance v8, Landroid/util/ArraySet;

    invoke-direct {v8}, Landroid/util/ArraySet;-><init>()V

    .line 1490
    new-instance v9, Landroid/util/ArraySet;

    invoke-direct {v9}, Landroid/util/ArraySet;-><init>()V

    .line 1491
    iget-object v10, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band2g:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1492
    iget-object v10, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band5g:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1493
    iget-object v10, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->bandDfs:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1494
    iget-object v10, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band6g:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1495
    iget-object v10, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->bandInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    iget-object v10, v10, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band60g:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1498
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoSettings;->getPnoNetworks()Ljava/util/List;

    move-result-object v10

    .line 1499
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v12, v6

    :goto_be
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_15f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/server/wifi/nl80211/PnoNetwork;

    .line 1501
    invoke-virtual {v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->isHidden()Z

    move-result v14

    if-eqz v14, :cond_102

    .line 1502
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v14

    iget-object v15, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v15, v15, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->scanCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    iget v15, v15, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxNumSchedScanSsids:I

    if-ge v14, v15, :cond_e4

    .line 1504
    invoke-virtual {v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->getSsid()[B

    move-result-object v14

    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_102

    .line 1506
    :cond_e4
    const-string v14, "Nl80211Native"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Max scheduled scan SSIDs exceeded, skipping: "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1507
    invoke-virtual {v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->getSsid()[B

    move-result-object v6

    invoke-static {v6}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1506
    invoke-static {v14, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1512
    :cond_102
    :goto_102
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    iget-object v14, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v14, v14, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->scanCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    iget v14, v14, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;->maxMatchSets:I

    if-ge v6, v14, :cond_116

    .line 1513
    invoke-virtual {v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->getSsid()[B

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_134

    .line 1515
    :cond_116
    const-string v6, "Nl80211Native"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Max PNO match SSIDs exceeded, skipping: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1516
    invoke-virtual {v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->getSsid()[B

    move-result-object v15

    invoke-static {v15}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 1515
    invoke-static {v6, v14}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1520
    :goto_134
    invoke-virtual {v13}, Lcom/android/server/wifi/nl80211/PnoNetwork;->getFrequenciesMhz()[I

    move-result-object v6

    .line 1521
    array-length v13, v6

    if-nez v13, :cond_140

    add-int/lit8 v12, v12, 0x1

    :cond_13d
    const/4 v6, 0x0

    goto/16 :goto_be

    .line 1525
    :cond_140
    array-length v13, v6

    const/4 v14, 0x0

    :goto_142
    if-ge v14, v13, :cond_13d

    aget v15, v6, v14

    move-object/from16 v18, v0

    .line 1526
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_153

    goto :goto_15a

    .line 1527
    :cond_153
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_15a
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, v18

    goto :goto_142

    :cond_15f
    move-object/from16 v18, v0

    .line 1532
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a9

    mul-int/lit8 v12, v12, 0x64

    .line 1534
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1e

    if-le v12, v0, :cond_1a9

    .line 1535
    sget-object v0, Lcom/android/server/wifi/nl80211/Nl80211Native;->PNO_SCAN_DEFAULT_FREQS_2G:[I

    array-length v6, v0

    const/4 v10, 0x0

    :goto_175
    if-ge v10, v6, :cond_18d

    aget v11, v0, v10

    .line 1536
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v9, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_18a

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_18a
    add-int/lit8 v10, v10, 0x1

    goto :goto_175

    .line 1539
    :cond_18d
    sget-object v0, Lcom/android/server/wifi/nl80211/Nl80211Native;->PNO_SCAN_DEFAULT_FREQS_5G:[I

    array-length v6, v0

    const/4 v10, 0x0

    :goto_191
    if-ge v10, v6, :cond_1a9

    aget v11, v0, v10

    .line 1540
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v9, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a6

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1a6
    add-int/lit8 v10, v10, 0x1

    goto :goto_191

    .line 1544
    :cond_1a9
    iget-object v0, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object v6, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->wiphyFeatures:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;

    .line 1545
    iget-boolean v9, v6, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsRandomMacSchedScan:Z

    if-eqz v9, :cond_1b7

    iget-boolean v9, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->associated:Z

    if-nez v9, :cond_1b7

    const/4 v15, 0x1

    goto :goto_1b8

    :cond_1b7
    const/4 v15, 0x0

    .line 1547
    :goto_1b8
    iget-boolean v9, v6, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsLowPowerOneShotScan:Z

    .line 1548
    iget-boolean v6, v6, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsExtSchedScanRelativeRssi:Z

    .line 1550
    iget-object v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->scanCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    .line 1551
    invoke-direct {v1, v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->generatePnoScanPlans(Lcom/android/server/wifi/nl80211/PnoSettings;Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;)Ljava/util/List;

    move-result-object v0

    .line 1553
    iget-object v11, v1, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    move/from16 v16, v9

    iget v9, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifIndex:I

    move-object v13, v11

    .line 1556
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoSettings;->getIntervalMillis()J

    move-result-wide v11

    move-object v14, v13

    .line 1557
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoSettings;->getMin2gRssiDbm()I

    move-result v13

    .line 1558
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/PnoSettings;->getMin5gRssiDbm()I

    move-result v2

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v19, v5

    move/from16 v17, v6

    move-object/from16 v20, v10

    move-object v10, v0

    move-object v0, v8

    move-object v8, v14

    move v14, v2

    const/4 v2, 0x1

    .line 1553
    invoke-virtual/range {v8 .. v20}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->startPnoScan(ILjava/util/List;JIIZZZLjava/util/List;Ljava/util/List;Ljava/util/List;)I

    move-result v5

    if-eqz v5, :cond_248

    const/4 v0, -0x8

    if-ne v5, v0, :cond_223

    .line 1568
    iget v0, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    add-int/2addr v0, v2

    iput v0, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    .line 1569
    const-string v0, "Nl80211Native"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Pno scan failed with error ENODEV. Counter: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1571
    iget v0, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    const/4 v2, 0x3

    if-le v0, v2, :cond_226

    .line 1572
    const-string v0, "Nl80211Native"

    const-string v2, "ENODEV threshold reached, restarting subsystem"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1573
    iget-object v0, v1, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    goto :goto_226

    :cond_223
    const/4 v0, 0x0

    .line 1577
    iput v0, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    .line 1580
    :cond_226
    :goto_226
    const-string v0, "Nl80211Native"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PNO scan failed with reason: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1581
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda2;

    invoke-direct {v0, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;)V

    invoke-interface {v3, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1582
    monitor-exit p0

    const/16 v21, 0x0

    return v21

    .line 1585
    :cond_248
    const-string v5, "Nl80211Native"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "PNO scan started successfully for frequencies: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1586
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda3;

    invoke-direct {v0, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Native$PnoScanRequestCallback;)V

    invoke-interface {v3, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1587
    iput v0, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    .line 1588
    iput-boolean v2, v7, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->pnoScanStarted:Z

    .line 1589
    monitor-exit p0

    return v2

    .line 1590
    :goto_26d
    monitor-exit p0
    :try_end_26e
    .catchall {:try_start_21 .. :try_end_26e} :catchall_2a

    throw v0
.end method

.method public startScan(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Landroid/os/Bundle;)I
    .registers 16

    .line 1222
    const-string v0, "Scan failed with error ENODEV. Counter: "

    const-string v1, "startScan: scan already in progress for "

    const-string v2, "startScan: no active interface found for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 1223
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual/range {p0 .. p5}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->startScan2(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Landroid/os/Bundle;)I

    move-result p0

    return p0

    .line 1227
    :cond_13
    monitor-enter p0

    const/4 v3, -0x1

    if-nez p1, :cond_24

    .line 1229
    :try_start_17
    const-string p1, "Nl80211Native"

    const-string p2, "ifaceName cannot be null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1230
    monitor-exit p0

    return v3

    :catchall_20
    move-exception v0

    move-object p1, v0

    goto/16 :goto_ea

    .line 1232
    :cond_24
    iget-boolean v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v4, :cond_2a

    monitor-exit p0

    return v3

    .line 1234
    :cond_2a
    iget-object v4, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v4, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;

    if-nez v9, :cond_40

    .line 1236
    const-string p2, "Nl80211Native"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1237
    monitor-exit p0

    return v3

    .line 1240
    :cond_40
    iget-boolean v2, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->scanning:Z

    if-eqz v2, :cond_4d

    .line 1241
    const-string v2, "Nl80211Native"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1244
    :cond_4d
    iget-object p1, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->wiphyFeatures:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;

    iget-boolean p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;->supportsRandomMacOneShotScan:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_5d

    iget-boolean p1, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->associated:Z

    if-nez p1, :cond_5d

    move p1, v1

    goto :goto_5e

    :cond_5d
    move p1, v2

    :goto_5e
    if-eqz p5, :cond_6e

    .line 1251
    const-string v3, "android.net.wifi.nl80211.SCANNING_PARAM_ENABLE_6GHZ_RNR"

    invoke-virtual {p5, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 1252
    const-string v4, "android.net.wifi.nl80211.extra.SCANNING_PARAM_VENDOR_IES"

    invoke-virtual {p5, v4}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object p5

    :goto_6c
    move-object v8, p5

    goto :goto_71

    :cond_6e
    const/4 p5, 0x0

    move v3, v2

    goto :goto_6c

    :goto_71
    if-ltz p2, :cond_e6

    const/4 p5, 0x2

    if-le p2, p5, :cond_78

    goto/16 :goto_e6

    .line 1259
    :cond_78
    iget-object p5, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object p5, p5, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->wiphyFeatures:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;

    invoke-static {p2, p5}, Lcom/android/server/wifi/nl80211/Nl80211Native;->getScanFlagForScanType(ILcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;)I

    move-result p2

    if-eqz p1, :cond_84

    or-int/lit8 p2, p2, 0x8

    :cond_84
    if-eqz v3, :cond_88

    or-int/lit16 p2, p2, 0x4000

    :cond_88
    move v5, p2

    .line 1264
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_97

    .line 1266
    new-array p1, v2, [B

    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :goto_95
    move-object v7, p1

    goto :goto_a0

    .line 1268
    :cond_97
    iget-object p1, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->wiphyInfo:Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    iget-object p1, p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;->scanCapabilities:Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    .line 1269
    invoke-direct {p0, p1, p4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->trimScanSsids(Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    goto :goto_95

    .line 1272
    :goto_a0
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v4, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifIndex:I

    move-object v6, p3

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->triggerScan(IILjava/util/Set;Ljava/util/List;[B)I

    move-result p1

    const/4 p2, -0x8

    if-ne p1, p2, :cond_dc

    .line 1276
    iget p2, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    add-int/2addr p2, v1

    iput p2, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    .line 1277
    const-string p2, "Nl80211Native"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p4, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1278
    iget p2, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    const/4 p3, 0x3

    if-le p2, p3, :cond_da

    .line 1279
    const-string p2, "Nl80211Native"

    const-string p3, "ENODEV threshold reached, restarting subsystem"

    invoke-static {p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1280
    iget-object p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p2

    const/4 p3, 0x4

    invoke-virtual {p2, p3}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    .line 1282
    :cond_da
    monitor-exit p0

    return p1

    :cond_dc
    if-nez p1, :cond_df

    goto :goto_e0

    :cond_df
    move v1, v2

    .line 1285
    :goto_e0
    iput-boolean v1, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->scanning:Z

    .line 1286
    iput v2, v9, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->enodevCounter:I

    .line 1287
    monitor-exit p0

    return p1

    :cond_e6
    :goto_e6
    const/16 p1, -0x9

    .line 1257
    monitor-exit p0

    return p1

    .line 1288
    :goto_ea
    monitor-exit p0
    :try_end_eb
    .catchall {:try_start_17 .. :try_end_eb} :catchall_20

    throw p1
.end method

.method public startScanPreU(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Landroid/os/Bundle;)Z
    .registers 7

    .line 1357
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1358
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual/range {p0 .. p5}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->startScan(Ljava/lang/String;ILjava/util/Set;Ljava/util/List;Landroid/os/Bundle;)Z

    move-result p0

    return p0

    .line 1362
    :cond_d
    const-string p0, "Nl80211Native"

    const-string p1, "startScanPreU should not be called when using the Nl80211Proxy implementation."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1364
    invoke-static {}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline5;->m()V

    const/4 p0, 0x0

    return p0
.end method

.method public stopPnoScan(Ljava/lang/String;)Z
    .registers 5

    .line 1630
    const-string v0, "No active interface found for "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 1631
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->stopPnoScan(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 1634
    :cond_f
    monitor-enter p0

    const/4 v1, 0x0

    if-nez p1, :cond_1e

    .line 1636
    :try_start_13
    const-string p1, "Nl80211Native"

    const-string v0, "ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1637
    monitor-exit p0

    return v1

    :catchall_1c
    move-exception p1

    goto :goto_50

    .line 1639
    :cond_1e
    iget-boolean v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v2, :cond_24

    monitor-exit p0

    return v1

    .line 1641
    :cond_24
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;

    if-nez v2, :cond_39

    .line 1643
    const-string v2, "Nl80211Native"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1644
    monitor-exit p0

    return v1

    .line 1647
    :cond_39
    iget-boolean p1, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->pnoScanStarted:Z

    if-nez p1, :cond_44

    .line 1648
    const-string p1, "Nl80211Native"

    const-string v0, "No pno scan started"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1650
    :cond_44
    iput-boolean v1, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->pnoScanStarted:Z

    .line 1652
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNl80211Utils:Lcom/android/server/wifi/nl80211/Nl80211Utils;

    iget v0, v2, Lcom/android/server/wifi/nl80211/Nl80211Native$ClientInterfaceInfo;->ifIndex:I

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->stopPnoScan(I)Z

    move-result p1

    monitor-exit p0

    return p1

    .line 1653
    :goto_50
    monitor-exit p0
    :try_end_51
    .catchall {:try_start_13 .. :try_end_51} :catchall_1c

    throw p1
.end method

.method public tearDownClientInterface(Ljava/lang/String;)Z
    .registers 6

    .line 961
    const-string v0, "Failed to set interface "

    const-string v1, "tearDownClientInterface called for untracked iface "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 962
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->tearDownClientInterface(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 965
    :cond_11
    monitor-enter p0

    const/4 v2, 0x0

    if-nez p1, :cond_20

    .line 967
    :try_start_15
    const-string p1, "Nl80211Native"

    const-string v0, "ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 968
    monitor-exit p0

    return v2

    :catchall_1e
    move-exception p1

    goto :goto_70

    .line 970
    :cond_20
    iget-boolean v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v3, :cond_26

    monitor-exit p0

    return v2

    .line 972
    :cond_26
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d

    .line 973
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_3b

    .line 974
    const-string v0, "Nl80211Native"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    :cond_3b
    monitor-exit p0

    return v2

    .line 978
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 979
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 980
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->unregisterCallbacksForClientIface()V

    .line 983
    :cond_4d
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->handleIfaceTeardown(Ljava/lang/String;)V
    :try_end_50
    .catchall {:try_start_15 .. :try_end_50} :catchall_1e

    .line 986
    :try_start_50
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/util/NetdWrapper;->setInterfaceDown(Ljava/lang/String;)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_55} :catch_56
    .catchall {:try_start_50 .. :try_end_55} :catchall_1e

    goto :goto_6d

    :catch_56
    move-exception v1

    .line 988
    :try_start_57
    const-string v2, "Nl80211Native"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " down"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 991
    :goto_6d
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 992
    :goto_70
    monitor-exit p0
    :try_end_71
    .catchall {:try_start_57 .. :try_end_71} :catchall_1e

    throw p1
.end method

.method public tearDownInterfaces()Z
    .registers 6

    .line 1177
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1178
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->tearDownInterfaces()Z

    move-result p0

    return p0

    .line 1181
    :cond_d
    monitor-enter p0

    .line 1182
    :try_start_e
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    const/4 v1, 0x0

    if-nez v0, :cond_17

    monitor-exit p0

    return v1

    :catchall_15
    move-exception v0

    goto :goto_55

    .line 1184
    :cond_17
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mClientInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v1

    :goto_27
    if-ge v3, v2, :cond_35

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/String;

    .line 1185
    invoke-virtual {p0, v4}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownClientInterface(Ljava/lang/String;)Z

    goto :goto_27

    .line 1187
    :cond_35
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_44
    if-ge v1, v2, :cond_52

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Ljava/lang/String;

    .line 1188
    invoke-virtual {p0, v3}, Lcom/android/server/wifi/nl80211/Nl80211Native;->tearDownSoftApInterface(Ljava/lang/String;)Z

    goto :goto_44

    :cond_52
    const/4 v0, 0x1

    .line 1190
    monitor-exit p0

    return v0

    .line 1191
    :goto_55
    monitor-exit p0
    :try_end_56
    .catchall {:try_start_e .. :try_end_56} :catchall_15

    throw v0
.end method

.method public tearDownSoftApInterface(Ljava/lang/String;)Z
    .registers 6

    .line 1137
    const-string v0, "Failed to set interface "

    const-string v1, "tearDownSoftApInterface called for untracked iface "

    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 1138
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->tearDownSoftApInterface(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 1141
    :cond_11
    monitor-enter p0

    const/4 v2, 0x0

    if-nez p1, :cond_20

    .line 1143
    :try_start_15
    const-string p1, "Nl80211Native"

    const-string v0, "ifaceName cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    monitor-exit p0

    return v2

    :catchall_1e
    move-exception p1

    goto :goto_70

    .line 1146
    :cond_20
    iget-boolean v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mIsInitialized:Z

    if-nez v3, :cond_26

    monitor-exit p0

    return v2

    .line 1148
    :cond_26
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d

    .line 1149
    iget-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_3b

    .line 1150
    const-string v0, "Nl80211Native"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    :cond_3b
    monitor-exit p0

    return v2

    .line 1154
    :cond_3d
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1155
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mApInterfaceInfos:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 1156
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->unregisterCallbacksForApIface()V

    .line 1159
    :cond_4d
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Native;->handleIfaceTeardown(Ljava/lang/String;)V
    :try_end_50
    .catchall {:try_start_15 .. :try_end_50} :catchall_1e

    .line 1162
    :try_start_50
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mNetdWrapper:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/util/NetdWrapper;->setInterfaceDown(Ljava/lang/String;)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_55} :catch_56
    .catchall {:try_start_50 .. :try_end_55} :catchall_1e

    goto :goto_6d

    :catch_56
    move-exception v1

    .line 1164
    :try_start_57
    const-string v2, "Nl80211Native"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " down"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1167
    :goto_6d
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 1168
    :goto_70
    monitor-exit p0
    :try_end_71
    .catchall {:try_start_57 .. :try_end_71} :catchall_1e

    throw p1
.end method

.method public unregisterCountryCodeChangedListener(Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;)V
    .registers 3

    .line 2021
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Native;->useWificond()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 2022
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mWificondManager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    invoke-virtual {p0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->unregisterCountryCodeChangedListener(Landroid/net/wifi/nl80211/WifiNl80211Manager$CountryCodeChangedListener;)V

    return-void

    .line 2026
    :cond_c
    monitor-enter p0

    if-nez p1, :cond_1a

    .line 2028
    :try_start_f
    const-string p1, "Nl80211Native"

    const-string v0, "listener cannot be null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2029
    monitor-exit p0

    return-void

    :catchall_18
    move-exception p1

    goto :goto_21

    .line 2032
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Native;->mCountryCodeChangedListeners:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2033
    monitor-exit p0

    return-void

    :goto_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_f .. :try_end_22} :catchall_18

    throw p1
.end method
