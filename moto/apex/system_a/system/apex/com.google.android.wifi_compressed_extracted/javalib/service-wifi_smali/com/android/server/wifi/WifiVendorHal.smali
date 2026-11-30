.class public Lcom/android/server/wifi/WifiVendorHal;
.super Ljava/lang/Object;
.source "WifiVendorHal.java"


# static fields
.field private static sContext:Landroid/content/Context; = null

.field public static final sLock:Ljava/lang/Object;

.field private static final sNoApfCapabilities:Landroid/net/apf/ApfCapabilities;

.field private static final sNoLog:Lcom/android/server/wifi/WifiLog;

.field static final sRssiMonCmdId:I = 0x1d7f

.field private static final sSystemFeatureCapabilityTranslation:[Landroid/util/Pair;


# instance fields
.field private mCachedWifiChipInfos:Landroid/util/SparseArray;

.field private mDeathEventHandler:Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;

.field private mDriverDescription:Ljava/lang/String;

.field private mFirmwareDescription:Ljava/lang/String;

.field private final mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private final mHalDeviceManagerStatusCallbacks:Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;

.field private final mHalEventHandler:Landroid/os/Handler;

.field private mLastScanCmdId:I

.field mLinkLayerStatsDebug:Z

.field mLog:Lcom/android/server/wifi/WifiLog;

.field private mLogEventHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

.field private mRadioModeChangeEventHandler:Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

.field mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field mVerboseLog:Lcom/android/server/wifi/WifiLog;

.field private mWifiApIfaces:Ljava/util/HashMap;

.field private mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

.field private final mWifiChipEventCallback:Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private mWifiRssiEventHandler:Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;

.field private final mWifiStaIfaceEventCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

.field private mWifiStaIfaces:Ljava/util/HashMap;

.field private mWifiTwtEvents:Lcom/android/server/wifi/WifiNative$WifiTwtEvents;


# direct methods
.method public static synthetic $r8$lambda$FCeEq2o3BkfqaKg9VconT8m6xmw(Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;)Ljava/lang/String;
    .registers 1

    .line 1969
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;->name:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic $r8$lambda$c_mcabxAHTgKJ-sHQUnH8V0BfIY(Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;)Ljava/lang/String;
    .registers 1

    .line 1973
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;->name:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeathEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/HalDeviceManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalEventHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLogEventHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRadioModeChangeEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mRadioModeChangeEventHandler:Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiApIfaces(Lcom/android/server/wifi/WifiVendorHal;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiApIfaces:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiRssiEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiRssiEventHandler:Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiStaIfaces(Lcom/android/server/wifi/WifiVendorHal;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaces:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiTwtEvents:Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mareSameIfaceNames(Lcom/android/server/wifi/WifiVendorHal;Ljava/util/List;Ljava/util/List;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal;->areSameIfaceNames(Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mclearState(Lcom/android/server/wifi/WifiVendorHal;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVendorHal;->clearState()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 71
    new-instance v0, Lcom/android/server/wifi/FakeWifiLog;

    invoke-direct {v0}, Lcom/android/server/wifi/FakeWifiLog;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiVendorHal;->sNoLog:Lcom/android/server/wifi/WifiLog;

    .line 158
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    const/4 v0, 0x3

    .line 780
    new-array v1, v0, [Landroid/util/Pair;

    const/4 v2, 0x0

    .line 781
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "android.hardware.wifi"

    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    aput-object v3, v1, v2

    .line 782
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v3, "android.hardware.wifi.direct"

    invoke-static {v0, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v1, v3

    const/4 v0, 0x6

    .line 783
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v3, "android.hardware.wifi.aware"

    invoke-static {v0, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, v1, v3

    sput-object v1, Lcom/android/server/wifi/WifiVendorHal;->sSystemFeatureCapabilityTranslation:[Landroid/util/Pair;

    .line 1025
    new-instance v0, Landroid/net/apf/ApfCapabilities;

    invoke-direct {v0, v2, v2, v2}, Landroid/net/apf/ApfCapabilities;-><init>(III)V

    sput-object v0, Lcom/android/server/wifi/WifiVendorHal;->sNoApfCapabilities:Landroid/net/apf/ApfCapabilities;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/HalDeviceManager;Landroid/os/Handler;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 8

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sNoLog:Lcom/android/server/wifi/WifiLog;

    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    .line 82
    new-instance v0, Lcom/android/server/wifi/LogcatLog;

    const-string v1, "WifiVendorHal"

    invoke-direct {v0, v1}, Lcom/android/server/wifi/LogcatLog;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    .line 114
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaces:Ljava/util/HashMap;

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiApIfaces:Ljava/util/HashMap;

    .line 143
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mCachedWifiChipInfos:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 623
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    const/4 v1, 0x0

    .line 752
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mLinkLayerStatsDebug:Z

    .line 1103
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLogEventHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    .line 148
    sput-object p1, Lcom/android/server/wifi/WifiVendorHal;->sContext:Landroid/content/Context;

    .line 149
    iput-object p2, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 150
    iput-object p3, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalEventHandler:Landroid/os/Handler;

    .line 151
    iput-object p4, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 152
    iput-object p5, p0, Lcom/android/server/wifi/WifiVendorHal;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 153
    new-instance p1, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;-><init>(Lcom/android/server/wifi/WifiVendorHal;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManagerStatusCallbacks:Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;

    .line 154
    new-instance p1, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;-><init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/WifiVendorHal-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaceEventCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    .line 155
    new-instance p1, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;-><init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/WifiVendorHal-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChipEventCallback:Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;

    return-void
.end method

.method private areSameIfaceNames(Ljava/util/List;Ljava/util/List;)Z
    .registers 3

    .line 1968
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/wifi/WifiVendorHal$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiVendorHal$$ExternalSyntheticLambda0;-><init>()V

    .line 1969
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 1970
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1972
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiVendorHal$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lcom/android/server/wifi/WifiVendorHal$$ExternalSyntheticLambda1;-><init>()V

    .line 1973
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 1974
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 1975
    invoke-interface {p0, p1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method private cacheWifiChipInfo(Lcom/android/server/wifi/hal/WifiChip;)V
    .registers 4

    .line 865
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mCachedWifiChipInfos:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiChip;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 866
    :cond_d
    new-instance v0, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;-><init>(Lcom/android/server/wifi/WifiVendorHal-IA;)V

    .line 867
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiChip;->getWifiChipCapabilities()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;->capabilities:Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    .line 868
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mCachedWifiChipInfos:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiChip;->getId()I

    move-result p1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private clearState()V
    .registers 3

    const/4 v0, 0x0

    .line 556
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    .line 557
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaces:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 558
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiApIfaces:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 559
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mDriverDescription:Ljava/lang/String;

    .line 560
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mFirmwareDescription:Ljava/lang/String;

    return-void
.end method

.method private enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 3

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sNoLog:Lcom/android/server/wifi/WifiLog;

    if-ne p0, v0, :cond_b

    invoke-interface {v0, p1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 v0, 0x1

    .line 109
    invoke-interface {p0, p1, v0}, Lcom/android/server/wifi/WifiLog;->trace(Ljava/lang/String;I)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    return-object p0
.end method

.method private getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 3

    .line 359
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 360
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiApIfaces:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 361
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private getCachedWifiChipInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;
    .registers 4

    .line 850
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 853
    :cond_8
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/HalDeviceManager;->getChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p1

    if-nez p1, :cond_11

    return-object v0

    .line 856
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mCachedWifiChipInfos:Landroid/util/SparseArray;

    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiChip;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;

    return-object p0
.end method

.method private getNecessaryCapabilitiesForSoftApMode(I)Ljava/util/BitSet;
    .registers 2

    .line 383
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_e

    const/16 p1, 0x2b

    .line 385
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_e
    return-object p0
.end method

.method private getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 3

    .line 257
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 258
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaces:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 259
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private getSupportedFeatureSetFromPackageManager()Ljava/util/BitSet;
    .registers 8

    .line 793
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 794
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 795
    sget-object v2, Lcom/android/server/wifi/WifiVendorHal;->sSystemFeatureCapabilityTranslation:[Landroid/util/Pair;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_f
    if-ge v4, v3, :cond_2b

    aget-object v5, v2, v4

    .line 796
    iget-object v6, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v1, v6}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_28

    .line 797
    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/util/BitSet;->set(I)V

    :cond_28
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 800
    :cond_2b
    const-string v1, "System feature set: %"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    return-object v0
.end method

.method private registerChipCallback()Z
    .registers 3

    .line 533
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 534
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez v1, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_14

    .line 535
    :cond_c
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChipEventCallback:Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/hal/WifiChip;->registerCallback(Lcom/android/server/wifi/hal/WifiChip$Callback;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 536
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_a

    throw p0
.end method

.method private registerStaIfaceCallback(Lcom/android/server/wifi/hal/WifiStaIface;)Z
    .registers 4

    .line 522
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_a

    .line 523
    :try_start_6
    monitor-exit v0

    return v1

    :catchall_8
    move-exception p0

    goto :goto_16

    .line 524
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaceEventCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    if-nez p0, :cond_10

    monitor-exit v0

    return v1

    .line 525
    :cond_10
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/hal/WifiStaIface;->registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 526
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_8

    throw p0
.end method

.method private requestChipDebugInfo()V
    .registers 4

    const/4 v0, 0x0

    .line 1201
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mDriverDescription:Ljava/lang/String;

    .line 1202
    iput-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mFirmwareDescription:Ljava/lang/String;

    .line 1203
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1204
    :try_start_8
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez v1, :cond_10

    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_39

    .line 1205
    :cond_10
    invoke-virtual {v1}, Lcom/android/server/wifi/hal/WifiChip;->requestChipDebugInfo()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    move-result-object v1

    if-nez v1, :cond_18

    .line 1206
    monitor-exit v0

    return-void

    .line 1207
    :cond_18
    iget-object v2, v1, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mDriverDescription:Ljava/lang/String;

    .line 1208
    iget-object v1, v1, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mFirmwareDescription:Ljava/lang/String;

    .line 1209
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_8 .. :try_end_21} :catchall_e

    .line 1210
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v1, "Driver: % Firmware: %"

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mDriverDescription:Ljava/lang/String;

    .line 1211
    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mFirmwareDescription:Ljava/lang/String;

    .line 1212
    invoke-interface {v0, p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    .line 1213
    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    return-void

    .line 1209
    :goto_39
    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_e

    throw p0
.end method

.method private retrieveWifiChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z
    .registers 7

    .line 498
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 499
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_b

    move v1, v3

    goto :goto_c

    :cond_b
    move v1, v2

    .line 500
    :goto_c
    iget-object v4, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v4, p1}, Lcom/android/server/wifi/HalDeviceManager;->getChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p1, :cond_25

    .line 502
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to get the chip created for the Iface"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 503
    monitor-exit v0

    return v2

    :catchall_23
    move-exception p0

    goto :goto_46

    :cond_25
    if-nez v1, :cond_29

    .line 506
    monitor-exit v0

    return v3

    .line 508
    :cond_29
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVendorHal;->registerChipCallback()Z

    move-result p1

    if-nez p1, :cond_3f

    .line 509
    iget-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v1, "Failed to register chip callback"

    invoke-interface {p1, v1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    const/4 p1, 0x0

    .line 510
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    .line 511
    monitor-exit v0

    return v2

    .line 513
    :cond_3f
    iget-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->cacheWifiChipInfo(Lcom/android/server/wifi/hal/WifiChip;)V

    .line 514
    monitor-exit v0

    return v3

    .line 515
    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_3 .. :try_end_47} :catchall_23

    throw p0
.end method


# virtual methods
.method public canDeviceSupportAdditionalIface(ILandroid/os/WorkSource;)Z
    .registers 5

    .line 1584
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1585
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    const/4 v1, 0x1

    .line 1586
    invoke-virtual {p0, p1, v1, p2}, Lcom/android/server/wifi/HalDeviceManager;->reportImpactToCreateIface(IZLandroid/os/WorkSource;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_15

    .line 1587
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_16

    :catchall_13
    move-exception p0

    goto :goto_18

    :cond_15
    const/4 v1, 0x0

    :goto_16
    monitor-exit v0

    return v1

    .line 1588
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_13

    throw p0
.end method

.method public canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z
    .registers 3

    .line 1573
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1574
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->canDeviceSupportCreateTypeCombo(Landroid/util/SparseArray;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 1575
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public configureNeighborDiscoveryOffload(Ljava/lang/String;Z)Z
    .registers 4

    .line 1450
    const-string v0, "enabled=%"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Z)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1451
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1452
    :try_start_10
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_1b

    const/4 p0, 0x0

    .line 1453
    monitor-exit v0

    return p0

    :catchall_19
    move-exception p0

    goto :goto_21

    .line 1454
    :cond_1b
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->enableNdOffload(Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1455
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_10 .. :try_end_22} :catchall_19

    throw p0
.end method

.method public configureRoaming(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z
    .registers 12

    .line 1500
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1501
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_f

    .line 1502
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_c

    return v1

    :catchall_c
    move-exception p0

    goto/16 :goto_8c

    .line 1505
    :cond_f
    :try_start_f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1506
    iget-object v3, p2, Lcom/android/server/wifi/WifiNative$RoamingConfig;->blocklistBssids:Ljava/util/ArrayList;

    if-eqz v3, :cond_31

    .line 1507
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v1

    :goto_1d
    if-ge v5, v4, :cond_31

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/String;

    .line 1508
    invoke-static {v6}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :catch_2f
    move-exception p1

    goto :goto_77

    .line 1513
    :cond_31
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1514
    iget-object p2, p2, Lcom/android/server/wifi/WifiNative$RoamingConfig;->allowlistSsids:Ljava/util/ArrayList;

    if-eqz p2, :cond_71

    .line 1515
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v1

    :cond_3f
    if-ge v5, v4, :cond_71

    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/String;

    .line 1516
    iget-object v7, p0, Lcom/android/server/wifi/WifiVendorHal;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 1517
    invoke-static {v6}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v6

    .line 1516
    invoke-virtual {v7, v6}, Lcom/android/server/wifi/SsidTranslator;->getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_57
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/WifiSsid;

    .line 1523
    invoke-virtual {v7}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v7

    const/16 v8, 0x20

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v7

    .line 1522
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 1528
    :cond_71
    invoke-virtual {p1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIface;->configureRoaming(Ljava/util/List;Ljava/util/List;)Z

    move-result p0
    :try_end_75
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_75} :catch_2f
    .catchall {:try_start_f .. :try_end_75} :catchall_c

    :try_start_75
    monitor-exit v0

    return p0

    .line 1530
    :goto_77
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p2, "Illegal argument for roaming configuration"

    invoke-interface {p0, p2}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1531
    monitor-exit v0

    return v1

    .line 1533
    :goto_8c
    monitor-exit v0
    :try_end_8d
    .catchall {:try_start_75 .. :try_end_8d} :catchall_c

    throw p0
.end method

.method public createApIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/WorkSource;IZLcom/android/server/wifi/SoftApManager;Ljava/util/List;)Ljava/lang/String;
    .registers 17

    .line 407
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 408
    :try_start_3
    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 409
    invoke-direct {p0, p3}, Lcom/android/server/wifi/WifiVendorHal;->getNecessaryCapabilitiesForSoftApMode(I)Ljava/util/BitSet;

    move-result-object v3

    new-instance v4, Lcom/android/server/wifi/WifiVendorHal$ApInterfaceDestroyedListenerInternal;

    invoke-direct {v4, p0, p1}, Lcom/android/server/wifi/WifiVendorHal$ApInterfaceDestroyedListenerInternal;-><init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;)V

    iget-object v5, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalEventHandler:Landroid/os/Handler;

    move-object v6, p2

    move v7, p4

    move-object v8, p5

    move-object/from16 v9, p6

    .line 408
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/wifi/HalDeviceManager;->createApIface(Ljava/util/BitSet;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;ZLcom/android/server/wifi/SoftApManager;Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_2c

    .line 413
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to create AP iface"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 414
    monitor-exit v1

    return-object p2

    :catchall_29
    move-exception v0

    move-object p0, v0

    goto :goto_5d

    .line 416
    :cond_2c
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiApIface;->getName()Ljava/lang/String;

    move-result-object p3

    .line 417
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_43

    .line 418
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to get iface name"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 419
    monitor-exit v1

    return-object p2

    .line 421
    :cond_43
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->retrieveWifiChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result p4

    if-nez p4, :cond_56

    .line 422
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to get wifi chip"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 423
    monitor-exit v1

    return-object p2

    .line 425
    :cond_56
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiApIfaces:Ljava/util/HashMap;

    invoke-virtual {p0, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    monitor-exit v1

    return-object p3

    .line 427
    :goto_5d
    monitor-exit v1
    :try_end_5e
    .catchall {:try_start_3 .. :try_end_5e} :catchall_29

    throw p0
.end method

.method public createStaIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;
    .registers 7

    .line 291
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 292
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    new-instance v2, Lcom/android/server/wifi/WifiVendorHal$StaInterfaceDestroyedListenerInternal;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/WifiVendorHal$StaInterfaceDestroyedListenerInternal;-><init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;)V

    iget-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalEventHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, p1, p2, p3}, Lcom/android/server/wifi/HalDeviceManager;->createStaIface(Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_22

    .line 296
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to create STA iface"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 297
    monitor-exit v0

    return-object p2

    :catchall_20
    move-exception p0

    goto :goto_66

    .line 299
    :cond_22
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiStaIface;->getName()Ljava/lang/String;

    move-result-object p3

    .line 300
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 301
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to get iface name"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 302
    monitor-exit v0

    return-object p2

    .line 304
    :cond_39
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->registerStaIfaceCallback(Lcom/android/server/wifi/hal/WifiStaIface;)Z

    move-result v1

    if-nez v1, :cond_4c

    .line 305
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to register STA iface callback"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 306
    monitor-exit v0

    return-object p2

    .line 308
    :cond_4c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->retrieveWifiChip(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result v1

    if-nez v1, :cond_5f

    .line 309
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to get wifi chip"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 310
    monitor-exit v0

    return-object p2

    .line 312
    :cond_5f
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaces:Ljava/util/HashMap;

    invoke-virtual {p0, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    monitor-exit v0

    return-object p3

    .line 314
    :goto_66
    monitor-exit v0
    :try_end_67
    .catchall {:try_start_3 .. :try_end_67} :catchall_20

    throw p0
.end method

.method public enableFirmwareRoaming(Ljava/lang/String;I)I
    .registers 4

    .line 1485
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1486
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    .line 1487
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 1488
    :cond_e
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->setRoamingState(I)I

    move-result p0

    monitor-exit v0

    return p0

    .line 1489
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public enableLinkLayerStats(Ljava/lang/String;)V
    .registers 4

    .line 763
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 764
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    if-nez p1, :cond_18

    .line 766
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "STA iface object is NULL - Failed to enable link layer stats"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    .line 767
    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 768
    monitor-exit v0

    return-void

    :catchall_16
    move-exception p0

    goto :goto_2d

    .line 770
    :cond_18
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mLinkLayerStatsDebug:Z

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->enableLinkLayerStatsCollection(Z)Z

    move-result p1

    if-nez p1, :cond_2b

    .line 771
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "unable to enable link layer stats collection"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 773
    :cond_2b
    monitor-exit v0

    return-void

    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_16

    throw p0
.end method

.method public enableStaChannelForPeerNetwork(ZZ)Z
    .registers 4

    .line 2067
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2068
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 2069
    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip;->enableStaChannelForPeerNetwork(ZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2070
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 3

    .line 90
    sget-object p2, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter p2

    if-eqz p1, :cond_15

    .line 92
    :try_start_5
    iget-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    .line 93
    const-string p1, "verbose=true"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    goto :goto_22

    :catchall_13
    move-exception p0

    goto :goto_24

    .line 95
    :cond_15
    const-string p1, "verbose=false"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 96
    sget-object p1, Lcom/android/server/wifi/WifiVendorHal;->sNoLog:Lcom/android/server/wifi/WifiLog;

    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    .line 98
    :goto_22
    monitor-exit p2

    return-void

    :goto_24
    monitor-exit p2
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_13

    throw p0
.end method

.method public flushRingBufferData()Z
    .registers 2

    .line 1247
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1248
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1249
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip;->flushRingBufferToFile()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1250
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public getApfCapabilities(Ljava/lang/String;)Landroid/net/apf/ApfCapabilities;
    .registers 3

    .line 1018
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1019
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_f

    .line 1020
    sget-object p0, Lcom/android/server/wifi/WifiVendorHal;->sNoApfCapabilities:Landroid/net/apf/ApfCapabilities;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    goto :goto_15

    .line 1021
    :cond_f
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getApfPacketFilterCapabilities()Landroid/net/apf/ApfCapabilities;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1022
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw p0
.end method

.method public getBgScanCapabilities(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanCapabilities;)Z
    .registers 5

    .line 582
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 583
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_e

    .line 584
    monitor-exit v0

    return p1

    :catchall_c
    move-exception p0

    goto :goto_2d

    .line 586
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getBackgroundScanCapabilities()Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    move-result-object p0

    if-eqz p0, :cond_28

    .line 588
    iget v1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_cache_size:I

    iput v1, p2, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_cache_size:I

    .line 589
    iget v1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_ap_cache_per_scan:I

    iput v1, p2, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_ap_cache_per_scan:I

    .line 590
    iget v1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_buckets:I

    iput v1, p2, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_buckets:I

    .line 591
    iget v1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_rssi_sample_size:I

    iput v1, p2, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_rssi_sample_size:I

    .line 592
    iget v1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_reporting_threshold:I

    iput v1, p2, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_reporting_threshold:I

    :cond_28
    if-eqz p0, :cond_2b

    const/4 p1, 0x1

    .line 594
    :cond_2b
    monitor-exit v0

    return p1

    .line 595
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_c

    throw p0
.end method

.method public getBgScanResults(Ljava/lang/String;)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 4

    .line 714
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 715
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_e

    .line 716
    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception p0

    goto :goto_18

    .line 717
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    if-nez p0, :cond_14

    monitor-exit v0

    return-object v1

    .line 718
    :cond_14
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->latestScanResults:[Landroid/net/wifi/WifiScanner$ScanData;

    monitor-exit v0

    return-object p0

    .line 719
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_c

    throw p0
.end method

.method public getBridgedApInstances(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    .line 1081
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1082
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 1083
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 1084
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIface;->getBridgedInstances()Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1085
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getCachedScanData(Ljava/lang/String;)Landroid/net/wifi/WifiScanner$ScanData;
    .registers 3

    .line 729
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 730
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 731
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 732
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getCachedScanData()Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 733
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getDriverStateDump()[B
    .registers 2

    .line 1267
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1268
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1269
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip;->requestDriverDebugDump()[B

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1270
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public getDriverVersion()Ljava/lang/String;
    .registers 3

    .line 1179
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1180
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mDriverDescription:Ljava/lang/String;

    if-nez v1, :cond_d

    invoke-direct {p0}, Lcom/android/server/wifi/WifiVendorHal;->requestChipDebugInfo()V

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_11

    .line 1181
    :cond_d
    :goto_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mDriverDescription:Ljava/lang/String;

    monitor-exit v0

    return-object p0

    .line 1182
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_b

    throw p0
.end method

.method public getFirmwareVersion()Ljava/lang/String;
    .registers 3

    .line 1191
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1192
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mFirmwareDescription:Ljava/lang/String;

    if-nez v1, :cond_d

    invoke-direct {p0}, Lcom/android/server/wifi/WifiVendorHal;->requestChipDebugInfo()V

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_11

    .line 1193
    :cond_d
    :goto_d
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mFirmwareDescription:Ljava/lang/String;

    monitor-exit v0

    return-object p0

    .line 1194
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_b

    throw p0
.end method

.method public getFwMemoryDump()[B
    .registers 2

    .line 1257
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1258
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1259
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip;->requestFirmwareDebugDump()[B

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1260
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public getMaxMloAssociationLinkCount(Ljava/lang/String;)I
    .registers 2

    .line 811
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getCachedWifiChipInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 813
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;->capabilities:Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    if-nez p0, :cond_b

    goto :goto_e

    .line 814
    :cond_b
    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxMloAssociationLinkCount:I

    return p0

    :cond_e
    :goto_e
    const/4 p0, -0x1

    return p0
.end method

.method public getMaxMloStrLinkCount(Ljava/lang/String;)I
    .registers 2

    .line 824
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getCachedWifiChipInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 826
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;->capabilities:Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    if-nez p0, :cond_b

    goto :goto_e

    .line 827
    :cond_b
    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxMloStrLinkCount:I

    return p0

    :cond_e
    :goto_e
    const/4 p0, -0x1

    return p0
.end method

.method public getMaxSupportedConcurrentTdlsSessions(Ljava/lang/String;)I
    .registers 2

    .line 837
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getCachedWifiChipInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 839
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$WifiChipInfo;->capabilities:Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    if-nez p0, :cond_b

    goto :goto_e

    .line 840
    :cond_b
    iget p0, p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;->maxConcurrentTdlsSessionCount:I

    return p0

    :cond_e
    :goto_e
    const/4 p0, -0x1

    return p0
.end method

.method public getRingBufferData(Ljava/lang/String;)Z
    .registers 3

    .line 1236
    const-string v0, "ringName %"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1237
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1238
    :try_start_10
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_19

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_17
    move-exception p0

    goto :goto_1f

    .line 1239
    :cond_19
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->forceDumpToDebugRingBuffer(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1240
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_10 .. :try_end_20} :catchall_17

    throw p0
.end method

.method public getRingBufferStatus()[Lcom/android/server/wifi/WifiNative$RingBufferStatus;
    .registers 3

    .line 1220
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1221
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    const/4 v1, 0x0

    if-nez p0, :cond_c

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception p0

    goto :goto_1f

    .line 1222
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip;->getDebugRingBuffersStatus()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_14

    .line 1223
    monitor-exit v0

    return-object v1

    .line 1226
    :cond_14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    .line 1227
    invoke-interface {p0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1228
    monitor-exit v0

    return-object v1

    .line 1229
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_a

    throw p0
.end method

.method public getRoamingCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 3

    .line 1468
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1469
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 1470
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 1471
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1472
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getRxPktFates(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    .line 1316
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1317
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_12

    .line 1318
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_10
    move-exception p0

    goto :goto_18

    .line 1319
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getDebugRxPacketFates()Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1320
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_10

    throw p0
.end method

.method public getStaFactoryMacAddress(Ljava/lang/String;)Landroid/net/MacAddress;
    .registers 3

    .line 990
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 991
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 992
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 993
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getFactoryMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 994
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getStatsTwtSession(ILjava/lang/String;I)Z
    .registers 5

    .line 2160
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2161
    :try_start_3
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 2162
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 2163
    :cond_e
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/hal/WifiStaIface;->getStatsTwtSession(II)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2164
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getSupportedBandCombinations(Ljava/lang/String;)Ljava/util/Set;
    .registers 3

    .line 2089
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2090
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    if-nez p1, :cond_e

    const/4 p0, 0x0

    .line 2091
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_16

    .line 2092
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->getSupportedBandCombinations(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Ljava/util/Set;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2093
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_c

    throw p0
.end method

.method public getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 6

    .line 880
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 881
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_b4

    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->isSupported()Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_b4

    .line 885
    :cond_17
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 886
    :try_start_1a
    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-eqz v2, :cond_41

    .line 887
    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiChip;->getCapabilitiesAfterIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object v2

    .line 888
    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiChip$Response;->getStatusCode()I

    move-result v3

    if-nez v3, :cond_32

    .line 889
    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiChip$Response;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/BitSet;

    goto :goto_41

    :catchall_2f
    move-exception p0

    goto/16 :goto_b2

    .line 890
    :cond_32
    invoke-virtual {v2}, Lcom/android/server/wifi/hal/WifiChip$Response;->getStatusCode()I

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_41

    .line 891
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    monitor-exit v1

    return-object p0

    .line 895
    :cond_41
    :goto_41
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    if-eqz p1, :cond_63

    .line 897
    invoke-virtual {p1}, Lcom/android/server/wifi/hal/WifiStaIface;->getCapabilities()Ljava/util/BitSet;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 898
    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/HalDeviceManager;->is24g5gDbsSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result v2

    if-nez v2, :cond_5e

    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 899
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/HalDeviceManager;->is5g6gDbsSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result p1

    if-eqz p1, :cond_63

    :cond_5e
    const/16 p1, 0x39

    .line 900
    invoke-virtual {v0, p1}, Ljava/util/BitSet;->set(I)V

    .line 903
    :cond_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_1a .. :try_end_64} :catchall_2f

    .line 905
    iget-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isWpa3SaeH2eSupported()Z

    move-result p1

    if-eqz p1, :cond_71

    const/16 p1, 0x31

    .line 906
    invoke-virtual {v0, p1}, Ljava/util/BitSet;->set(I)V

    .line 909
    :cond_71
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/HalDeviceManager;->getSupportedIfaceTypes()Ljava/util/Set;

    move-result-object p0

    const/4 p1, 0x0

    .line 910
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_85

    .line 911
    invoke-virtual {v0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_85
    const/4 p1, 0x1

    .line 913
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_94

    const/4 p1, 0x4

    .line 914
    invoke-virtual {v0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_94
    const/4 p1, 0x2

    .line 916
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x3

    if-eqz p1, :cond_a3

    .line 917
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 919
    :cond_a3
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b1

    const/4 p0, 0x6

    .line 920
    invoke-virtual {v0, p0}, Ljava/util/BitSet;->set(I)V

    :cond_b1
    return-object v0

    .line 903
    :goto_b2
    :try_start_b2
    monitor-exit v1
    :try_end_b3
    .catchall {:try_start_b2 .. :try_end_b3} :catchall_2f

    throw p0

    .line 882
    :cond_b4
    :goto_b4
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVendorHal;->getSupportedFeatureSetFromPackageManager()Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedLoggerFeatureSet()I
    .registers 1

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method public getTwtCapabilities(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 3

    .line 2120
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2121
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 2122
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 2123
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getTwtCapabilities()Landroid/os/Bundle;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2124
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getTxPktFates(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    .line 1299
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1300
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_12

    .line 1301
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_10
    move-exception p0

    goto :goto_18

    .line 1302
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getDebugTxPacketFates()Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1303
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_10

    throw p0
.end method

.method public getUsableChannels(III)Ljava/util/List;
    .registers 5

    .line 2020
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2021
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 2022
    :cond_c
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChip;->getUsableChannels(III)Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2023
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public getWifiLinkLayerStats(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 3

    .line 745
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 746
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 747
    monitor-exit v0

    return-object p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 748
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->getLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 749
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getWlanWakeReasonCount()Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 2

    .line 1436
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1437
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1438
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip;->getDebugHostWakeReasonStats()Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1439
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public initialize(Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;)Z
    .registers 6

    .line 169
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 170
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->initialize()V

    .line 171
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManagerStatusCallbacks:Lcom/android/server/wifi/WifiVendorHal$HalDeviceManagerStatusListener;

    iget-object v3, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalEventHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/HalDeviceManager;->registerStatusListener(Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListener;Landroid/os/Handler;)V

    .line 173
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$VendorHalDeathEventHandler;

    const/4 p0, 0x1

    .line 174
    monitor-exit v0

    return p0

    :catchall_16
    move-exception p0

    .line 175
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p0
.end method

.method public installPacketFilter(Ljava/lang/String;[B)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    .line 1036
    :cond_4
    const-string v1, "filter length %"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v1

    array-length v2, p2

    int-to-long v2, v2

    invoke-interface {v1, v2, v3}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1037
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1038
    :try_start_16
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_20

    .line 1039
    monitor-exit v1

    return v0

    :catchall_1e
    move-exception p0

    goto :goto_26

    .line 1040
    :cond_20
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->installApfPacketFilter([B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 1041
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_16 .. :try_end_27} :catchall_1e

    throw p0
.end method

.method public isApSetMacAddressSupported(Ljava/lang/String;)Z
    .registers 3

    .line 976
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 977
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 978
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 979
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIface;->isSetMacAddressSupported()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 980
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public isBandCombinationSupported(Ljava/lang/String;Ljava/util/List;)Z
    .registers 4

    .line 2078
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2079
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    if-nez p1, :cond_e

    const/4 p0, 0x0

    .line 2080
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_16

    .line 2081
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/HalDeviceManager;->isBandCombinationSupported(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Ljava/util/List;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2082
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_c

    throw p0
.end method

.method public isHalStarted()Z
    .registers 3

    .line 568
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 569
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaces:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiApIfaces:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_14

    goto :goto_18

    :cond_14
    const/4 p0, 0x0

    goto :goto_19

    :catchall_16
    move-exception p0

    goto :goto_1b

    :cond_18
    :goto_18
    const/4 p0, 0x1

    :goto_19
    monitor-exit v0

    return p0

    .line 570
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_16

    throw p0
.end method

.method public isItPossibleToCreateApIface(Landroid/os/WorkSource;)Z
    .registers 4

    .line 1618
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1619
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    const/4 v1, 0x1

    invoke-virtual {p0, v1, p1}, Lcom/android/server/wifi/HalDeviceManager;->isItPossibleToCreateIface(ILandroid/os/WorkSource;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 1620
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isItPossibleToCreateBridgedApIface(Landroid/os/WorkSource;)Z
    .registers 4

    .line 1627
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1628
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    const/4 v1, 0x2

    invoke-virtual {p0, v1, p1}, Lcom/android/server/wifi/HalDeviceManager;->isItPossibleToCreateIface(ILandroid/os/WorkSource;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 1630
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isItPossibleToCreateStaIface(Landroid/os/WorkSource;)Z
    .registers 4

    .line 1637
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1638
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Lcom/android/server/wifi/HalDeviceManager;->isItPossibleToCreateIface(ILandroid/os/WorkSource;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 1639
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isVendorHalReady()Z
    .registers 2

    .line 215
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 216
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/HalDeviceManager;->isReady()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 217
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public isVendorHalSupported()Z
    .registers 2

    .line 206
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 207
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/HalDeviceManager;->isSupported()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    .line 208
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public readPacketFilter(Ljava/lang/String;)[B
    .registers 3

    .line 1051
    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1053
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1054
    :try_start_c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_17

    const/4 p0, 0x0

    .line 1055
    monitor-exit v0

    return-object p0

    :catchall_15
    move-exception p0

    goto :goto_1d

    .line 1056
    :cond_17
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->readApfPacketFilterData()[B

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1057
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_15

    throw p0
.end method

.method public registerRadioModeChangeHandler(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;)V
    .registers 3

    .line 187
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 188
    :try_start_3
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mRadioModeChangeEventHandler:Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

    .line 189
    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public registerSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;)V
    .registers 3

    .line 199
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalEventHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1, p0}, Lcom/android/server/wifi/HalDeviceManager;->registerSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;Landroid/os/Handler;)V

    return-void
.end method

.method public registerTwtCallbacks(Lcom/android/server/wifi/WifiNative$WifiTwtEvents;)V
    .registers 2

    .line 2131
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiTwtEvents:Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    return-void
.end method

.method public removeApIface(Ljava/lang/String;)Z
    .registers 6

    .line 458
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 459
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    .line 460
    monitor-exit v0

    return v2

    :catchall_c
    move-exception p0

    goto :goto_2b

    .line 462
    :cond_e
    iget-object v3, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/HalDeviceManager;->removeIface(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result v1

    if-nez v1, :cond_23

    .line 463
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to remove AP iface"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 464
    monitor-exit v0

    return v2

    .line 466
    :cond_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiApIfaces:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 467
    monitor-exit v0

    return p0

    .line 468
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_c

    throw p0
.end method

.method public removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 480
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 481
    :cond_6
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip;->removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public removeStaIface(Ljava/lang/String;)Z
    .registers 6

    .line 345
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 346
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    .line 347
    monitor-exit v0

    return v2

    :catchall_c
    move-exception p0

    goto :goto_2b

    .line 348
    :cond_e
    iget-object v3, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/HalDeviceManager;->removeIface(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;)Z

    move-result v1

    if-nez v1, :cond_23

    .line 349
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to remove STA iface"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 350
    monitor-exit v0

    return v2

    .line 352
    :cond_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiStaIfaces:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 353
    monitor-exit v0

    return p0

    .line 354
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_c

    throw p0
.end method

.method public replaceStaIfaceRequestorWs(Ljava/lang/String;Landroid/os/WorkSource;)Z
    .registers 6

    .line 326
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 327
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_e

    .line 328
    monitor-exit v0

    return v1

    :catchall_c
    move-exception p0

    goto :goto_26

    .line 330
    :cond_e
    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v2, p1, p2}, Lcom/android/server/wifi/HalDeviceManager;->replaceRequestorWs(Lcom/android/server/wifi/hal/WifiHal$WifiInterface;Landroid/os/WorkSource;)Z

    move-result p1

    if-nez p1, :cond_23

    .line 331
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Failed to replace requestor worksource for STA iface"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 332
    monitor-exit v0

    return v1

    :cond_23
    const/4 p0, 0x1

    .line 334
    monitor-exit v0

    return p0

    .line 335
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_c

    throw p0
.end method

.method public resetApMacToFactoryMacAddress(Ljava/lang/String;)Z
    .registers 3

    .line 948
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 949
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 950
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 951
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiApIface;->resetToFactoryMacAddress()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 952
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public resetLogHandler()Z
    .registers 4

    .line 1128
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1129
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mLogEventHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    .line 1130
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    monitor-exit v0

    return v2

    :catchall_d
    move-exception p0

    goto :goto_1f

    .line 1131
    :cond_f
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/hal/WifiChip;->enableDebugErrorAlerts(Z)Z

    move-result v1

    if-nez v1, :cond_17

    .line 1132
    monitor-exit v0

    return v2

    .line 1134
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip;->stopLoggingToDebugRingBuffer()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1135
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_4 .. :try_end_20} :catchall_d

    throw p0
.end method

.method public selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z
    .registers 3

    .line 1551
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1552
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1553
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1554
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
    .registers 2

    .line 2100
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 2101
    :cond_6
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    move-result p0

    return p0
.end method

.method public setApCountryCode(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 1096
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1097
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 1098
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 1099
    :cond_e
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiApIface;->setCountryCode(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1100
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public setApMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z
    .registers 4

    .line 963
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 964
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 965
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 966
    :cond_e
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiApIface;->setMacAddress(Landroid/net/MacAddress;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 967
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public setChipCountryCode(Ljava/lang/String;)Z
    .registers 3

    .line 1067
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1068
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1069
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->setCountryCode(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1070
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public setCoexUnsafeChannels(Ljava/util/List;I)Z
    .registers 3

    .line 493
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 494
    :cond_6
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip;->setCoexUnsafeChannels(Ljava/util/List;I)Z

    move-result p0

    return p0
.end method

.method public setDtimMultiplier(Ljava/lang/String;I)Z
    .registers 4

    .line 2037
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2038
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 2039
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 2040
    :cond_e
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->setDtimMultiplier(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2041
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public setLoggingEventHandler(Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 1111
    :cond_4
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1112
    :try_start_7
    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez v2, :cond_f

    monitor-exit v1

    return v0

    :catchall_d
    move-exception p0

    goto :goto_22

    .line 1113
    :cond_f
    iget-object v3, p0, Lcom/android/server/wifi/WifiVendorHal;->mLogEventHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    if-eqz v3, :cond_15

    monitor-exit v1

    return v0

    :cond_15
    const/4 v3, 0x1

    .line 1114
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/hal/WifiChip;->enableDebugErrorAlerts(Z)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 1115
    monitor-exit v1

    return v0

    .line 1117
    :cond_1e
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mLogEventHandler:Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    .line 1118
    monitor-exit v1

    return v3

    .line 1119
    :goto_22
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_d

    throw p0
.end method

.method public setLowLatencyMode(Z)Z
    .registers 3

    .line 1563
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1564
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1565
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->setLowLatencyMode(Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1566
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public setMloMode(I)I
    .registers 3

    .line 2051
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2052
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x1

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 2053
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->setMloMode(I)I

    move-result p0

    monitor-exit v0

    return p0

    .line 2054
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public setMultiStaPrimaryConnection(Ljava/lang/String;)Z
    .registers 4

    .line 1649
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 1650
    :cond_8
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1651
    :try_start_b
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_13

    monitor-exit v0

    return v1

    :catchall_11
    move-exception p0

    goto :goto_19

    .line 1652
    :cond_13
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->setMultiStaPrimaryConnection(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1653
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_11

    throw p0
.end method

.method public setMultiStaUseCase(I)Z
    .registers 3

    .line 1663
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1664
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 1665
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->setMultiStaUseCase(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1666
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public setRoamingMode(Ljava/lang/String;I)I
    .registers 4

    .line 2109
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2110
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x2

    .line 2111
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 2112
    :cond_e
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->setRoamingMode(I)I

    move-result p0

    monitor-exit v0

    return p0

    .line 2113
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public setScanMode(Ljava/lang/String;Z)Z
    .registers 4

    .line 1677
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1678
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 1679
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 1680
    :cond_e
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->setScanMode(Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1681
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z
    .registers 4

    .line 934
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 935
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 936
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 937
    :cond_e
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->setMacAddress(Landroid/net/MacAddress;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 938
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public setVoipMode(I)Z
    .registers 3

    .line 2174
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2175
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 2176
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->setVoipMode(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2177
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public setupTwtSession(ILjava/lang/String;Landroid/net/wifi/twt/TwtRequest;)Z
    .registers 5

    .line 2138
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2139
    :try_start_3
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 2140
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 2141
    :cond_e
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/hal/WifiStaIface;->setupTwtSession(ILandroid/net/wifi/twt/TwtRequest;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2142
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public startBgScan(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ScanSettings;Lcom/android/server/wifi/WifiNative$ScanEventHandler;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p3, :cond_4

    return v0

    .line 640
    :cond_4
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 641
    :try_start_7
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    if-nez p1, :cond_11

    .line 642
    monitor-exit v1

    return v0

    :catchall_f
    move-exception p0

    goto :goto_40

    .line 643
    :cond_11
    iget-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    if-eqz v2, :cond_21

    iget-boolean v3, v2, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->paused:Z

    if-nez v3, :cond_21

    .line 644
    iget v2, v2, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->cmdId:I

    invoke-virtual {p1, v2}, Lcom/android/server/wifi/hal/WifiStaIface;->stopBackgroundScan(I)Z

    const/4 v2, 0x0

    .line 645
    iput-object v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    .line 648
    :cond_21
    iget v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mLastScanCmdId:I

    rem-int/lit8 v2, v2, 0x9

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lcom/android/server/wifi/WifiVendorHal;->mLastScanCmdId:I

    .line 649
    new-instance v4, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    invoke-direct {v4, p0, v2, p2}, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;-><init>(Lcom/android/server/wifi/WifiVendorHal;ILcom/android/server/wifi/WifiNative$ScanSettings;)V

    .line 650
    iget p2, v4, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->cmdId:I

    iget-object v2, v4, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->param:Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;

    invoke-virtual {p1, p2, v2}, Lcom/android/server/wifi/hal/WifiStaIface;->startBackgroundScan(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z

    move-result p1

    if-nez p1, :cond_3a

    .line 651
    monitor-exit v1

    return v0

    .line 653
    :cond_3a
    iput-object p3, v4, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->eventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    .line 654
    iput-object v4, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    .line 655
    monitor-exit v1

    return v3

    .line 656
    :goto_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_7 .. :try_end_41} :catchall_f

    throw p0
.end method

.method public startLoggingRingBuffer(IIIILjava/lang/String;)Z
    .registers 9

    .line 1150
    const-string v0, "verboseLevel=%, flags=%, maxIntervalInSec=%, minDataSizeInBytes=%, ringName=%"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    int-to-long v1, p1

    .line 1151
    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    int-to-long v1, p2

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p2

    int-to-long v0, p3

    invoke-interface {p2, v0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p2

    int-to-long v0, p4

    invoke-interface {p2, v0, v1}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p2

    invoke-interface {p2, p5}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p2

    .line 1152
    invoke-interface {p2}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1153
    sget-object p2, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter p2

    .line 1154
    :try_start_24
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_2d

    const/4 p0, 0x0

    monitor-exit p2

    return p0

    :catchall_2b
    move-exception p0

    goto :goto_33

    .line 1155
    :cond_2d
    invoke-virtual {p0, p5, p1, p3, p4}, Lcom/android/server/wifi/hal/WifiChip;->startLoggingToDebugRingBuffer(Ljava/lang/String;III)Z

    move-result p0

    monitor-exit p2

    return p0

    .line 1161
    :goto_33
    monitor-exit p2
    :try_end_34
    .catchall {:try_start_24 .. :try_end_34} :catchall_2b

    throw p0
.end method

.method public startPktFateMonitoring(Ljava/lang/String;)Z
    .registers 3

    .line 1282
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1283
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 1284
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 1285
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->startDebugPacketFateMonitoring()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1286
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public startRssiMonitoring(Ljava/lang/String;BBLcom/android/server/wifi/WifiNative$WifiRssiEventHandler;)I
    .registers 8

    .line 1401
    const-string v0, "maxRssi=% minRssi=%"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    int-to-long v1, p2

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    int-to-long v1, p3

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    const/4 v0, -0x1

    if-gt p2, p3, :cond_17

    return v0

    :cond_17
    if-nez p4, :cond_1a

    return v0

    .line 1404
    :cond_1a
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1405
    :try_start_1d
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    if-nez p1, :cond_27

    .line 1406
    monitor-exit v1

    return v0

    :catchall_25
    move-exception p0

    goto :goto_39

    :cond_27
    const/16 v2, 0x1d7f

    .line 1407
    invoke-virtual {p1, v2}, Lcom/android/server/wifi/hal/WifiStaIface;->stopRssiMonitoring(I)Z

    .line 1408
    invoke-virtual {p1, v2, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface;->startRssiMonitoring(III)Z

    move-result p1

    if-nez p1, :cond_34

    monitor-exit v1

    return v0

    .line 1409
    :cond_34
    iput-object p4, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiRssiEventHandler:Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;

    const/4 p0, 0x0

    .line 1410
    monitor-exit v1

    return p0

    .line 1411
    :goto_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_1d .. :try_end_3a} :catchall_25

    throw p0
.end method

.method public startSendingOffloadedPacket(Ljava/lang/String;I[B[B[BII)I
    .registers 11

    .line 1338
    const-string v0, "slot=% periodInMs=%"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    int-to-long v1, p2

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    int-to-long v1, p7

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1339
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1340
    :try_start_16
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    const/4 v0, -0x1

    if-nez p1, :cond_22

    .line 1341
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_1f

    return v0

    :catchall_1f
    move-exception v0

    move-object p0, v0

    goto :goto_4a

    .line 1344
    :cond_22
    :try_start_22
    invoke-static {p3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p3

    .line 1345
    invoke-static {p4}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0
    :try_end_2a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22 .. :try_end_2a} :catch_3d
    .catchall {:try_start_22 .. :try_end_2a} :catchall_1f

    int-to-short p4, p6

    move-object p6, p5

    move-object p5, p0

    move-object p0, p1

    move p1, p2

    move-object p2, p6

    move p6, p4

    move-object p4, p3

    move p3, p6

    move p6, p7

    .line 1350
    :try_start_34
    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/hal/WifiStaIface;->startSendingKeepAlivePackets(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z

    move-result p0

    if-eqz p0, :cond_3b

    const/4 v0, 0x0

    .line 1357
    :cond_3b
    monitor-exit v1

    return v0

    .line 1347
    :catch_3d
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Invalid MacAddress in startSendingOffloadedPacket"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1348
    monitor-exit v1

    return v0

    .line 1358
    :goto_4a
    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_34 .. :try_end_4b} :catchall_1f

    throw p0
.end method

.method public startSubsystemRestart()Z
    .registers 2

    .line 2007
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2008
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiChip:Lcom/android/server/wifi/hal/WifiChip;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 2009
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChip;->triggerSubsystemRestart()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2010
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public startVendorHal()Z
    .registers 3

    .line 244
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 245
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->start()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_19

    .line 249
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    if-nez v1, :cond_1b

    .line 246
    :try_start_d
    const-string v1, "Failed to start vendor HAL"

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog;->err(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    const/4 p0, 0x0

    .line 247
    monitor-exit v0

    return p0

    :catchall_19
    move-exception p0

    goto :goto_27

    .line 249
    :cond_1b
    const-string v1, "Vendor Hal started successfully"

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    const/4 p0, 0x1

    .line 250
    monitor-exit v0

    return p0

    .line 251
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_d .. :try_end_28} :catchall_19

    throw p0
.end method

.method public stopBgScan(Ljava/lang/String;)V
    .registers 4

    .line 666
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 667
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p1

    if-nez p1, :cond_d

    .line 668
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    goto :goto_1b

    .line 669
    :cond_d
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    if-eqz v1, :cond_19

    .line 670
    iget v1, v1, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->cmdId:I

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->stopBackgroundScan(I)Z

    const/4 p1, 0x0

    .line 671
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    .line 673
    :cond_19
    monitor-exit v0

    return-void

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_b

    throw p0
.end method

.method public stopRssiMonitoring(Ljava/lang/String;)I
    .registers 4

    .line 1421
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1422
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mWifiRssiEventHandler:Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;

    .line 1423
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    const/4 p1, -0x1

    if-nez p0, :cond_11

    .line 1424
    monitor-exit v0

    return p1

    :catchall_f
    move-exception p0

    goto :goto_1c

    :cond_11
    const/16 v1, 0x1d7f

    .line 1425
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->stopRssiMonitoring(I)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p1, 0x0

    .line 1426
    :cond_1a
    monitor-exit v0

    return p1

    .line 1427
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_4 .. :try_end_1d} :catchall_f

    throw p0
.end method

.method public stopSendingOffloadedPacket(Ljava/lang/String;I)I
    .registers 6

    .line 1369
    const-string v0, "slot=%"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiVendorHal;->enter(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    int-to-long v1, p2

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/WifiLog$LogMessage;->c(J)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 1371
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1372
    :try_start_11
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    const/4 p1, -0x1

    if-nez p0, :cond_1c

    .line 1373
    monitor-exit v0

    return p1

    :catchall_1a
    move-exception p0

    goto :goto_25

    .line 1374
    :cond_1c
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->stopSendingKeepAlivePackets(I)Z

    move-result p0

    if-eqz p0, :cond_23

    const/4 p1, 0x0

    .line 1375
    :cond_23
    monitor-exit v0

    return p1

    .line 1376
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_11 .. :try_end_26} :catchall_1a

    throw p0
.end method

.method public stopVendorHal()V
    .registers 3

    .line 543
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 544
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/HalDeviceManager;->stop()V

    .line 545
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVendorHal;->clearState()V

    .line 546
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string v1, "Vendor Hal stopped"

    invoke-interface {p0, v1}, Lcom/android/server/wifi/WifiLog;->info(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/WifiLog$LogMessage;->flush()V

    .line 547
    monitor-exit v0

    return-void

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method public tearDownTwtSession(ILjava/lang/String;I)Z
    .registers 5

    .line 2149
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2150
    :try_start_3
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiVendorHal;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x0

    .line 2151
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 2152
    :cond_e
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/hal/WifiStaIface;->tearDownTwtSession(II)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2153
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method
