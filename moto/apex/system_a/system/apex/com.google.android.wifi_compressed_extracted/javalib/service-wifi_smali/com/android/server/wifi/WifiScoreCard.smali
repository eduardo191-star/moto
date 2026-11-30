.class public Lcom/android/server/wifi/WifiScoreCard;
.super Ljava/lang/Object;
.source "WifiScoreCard.java"


# static fields
.field private static final CONNECTION_CNT_NAME:[Ljava/lang/String;

.field static final LINK_BANDWIDTH_BYTE_DELTA_THR_KBYTE:[[I

.field static final LINK_BANDWIDTH_INIT_KBPS:[[[I

.field static final RSSI_BUCKETS:[I

.field static final TS_NONE:J = -0x1L


# instance fields
.field private final mApForBssid:Ljava/util/Map;

.field private mApForBssidReferenced:I

.field private mApForBssidTargetSize:I

.field private final mApForNetwork:Ljava/util/Map;

.field private final mBwEstCount:[[[I

.field private final mBwEstErrorAccPercent:[[[J

.field private final mBwEstValue:[[[J

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private final mIfaceToInfoMap:Ljava/util/Map;

.field private final mL2ErrorAccPercent:[[[J

.field private final mL2KeySeed:Ljava/lang/String;

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

.field mPersistentHistograms:Z

.field private final mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

.field private final mPlaceholderPerNetwork:Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;


# direct methods
.method public static synthetic $r8$lambda$05VnkiD6bJ4VhFfvFgFr1NMv0S8(Lcom/android/server/wifi/WifiScoreCard$PerNetwork;[B)V
    .registers 2

    .line 2201
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->readBackListener([B)V

    return-void
.end method

.method public static synthetic $r8$lambda$4YhclPQOQrZv1ww3drlEUnyluHE(Lcom/android/server/wifi/WifiScoreCard$PerBssid;[B)V
    .registers 2

    .line 2154
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->readBackListener([B)V

    return-void
.end method

.method public static synthetic $r8$lambda$LKMsU12GjaqD7Mq85b9TfdZNP8Q(Ljava/lang/String;Ljava/util/Map$Entry;)Z
    .registers 2

    .line 2193
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    iget-object p1, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$sddAyFgbBfKMxIhqbQzvvTLniGA(Ljava/util/Map$Entry;)Ljava/lang/String;
    .registers 3

    .line 2657
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{iface="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",ssid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidCurr:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$um58Nnj_rP5k0dxIJeA5Ef7dLa8(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;
    .registers 2

    .line 269
    new-instance p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;-><init>(Lcom/android/server/wifi/WifiScoreCard-IA;)V

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBwEstCount(Lcom/android/server/wifi/WifiScoreCard;)[[[I
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBwEstErrorAccPercent(Lcom/android/server/wifi/WifiScoreCard;)[[[J
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstErrorAccPercent:[[[J

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBwEstValue(Lcom/android/server/wifi/WifiScoreCard;)[[[J
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstValue:[[[J

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/WifiScoreCard;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/DeviceConfigFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmL2ErrorAccPercent(Lcom/android/server/wifi/WifiScoreCard;)[[[J
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2ErrorAccPercent:[[[J

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmL2KeySeed(Lcom/android/server/wifi/WifiScoreCard;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2KeySeed:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlaceholderPerBssid(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiScoreCard;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/WifiScoreCard;)Lcom/android/server/wifi/WifiGlobals;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetIfaceInfo(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misHighPercentageAndEnoughCount(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)Z
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/WifiScoreCard;->isHighPercentageAndEnoughCount(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlogd(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogv(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->logv(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmergeBandwidthStatsAll(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;[[[J[[[I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreCard;->mergeBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;[[[J[[[I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoBandwidthStatsAll(Lcom/android/server/wifi/WifiScoreCard;[[[J[[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->toBandwidthStatsAll([[[J[[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetCONNECTION_CNT_NAME()[Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/WifiScoreCard;->CONNECTION_CNT_NAME:[Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 13

    const/16 v0, -0x64

    const/16 v1, -0x14

    .line 142
    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->intsInRange(II)[I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiScoreCard;->RSSI_BUCKETS:[I

    const/16 v0, 0x1f4

    const/16 v1, 0x9c4

    const/16 v2, 0x2710

    const/16 v3, 0x2ee0

    .line 1011
    filled-new-array {v0, v1, v2, v3, v3}, [I

    move-result-object v4

    const/16 v5, 0x7530

    filled-new-array {v0, v1, v2, v5, v5}, [I

    move-result-object v1

    filled-new-array {v4, v1}, [[I

    move-result-object v1

    const/16 v2, 0x5dc

    const/16 v4, 0x1d4c

    filled-new-array {v2, v4, v3, v3, v3}, [I

    move-result-object v3

    const v6, 0xea60

    filled-new-array {v2, v4, v5, v6, v6}, [I

    move-result-object v2

    filled-new-array {v3, v2}, [[I

    move-result-object v2

    filled-new-array {v1, v2}, [[[I

    move-result-object v1

    sput-object v1, Lcom/android/server/wifi/WifiScoreCard;->LINK_BANDWIDTH_INIT_KBPS:[[[I

    const/16 v1, 0x12c

    const/16 v2, 0xc8

    .line 1018
    filled-new-array {v2, v1, v1, v1, v1}, [I

    move-result-object v1

    const/16 v3, 0x3e8

    const/16 v4, 0x7d0

    filled-new-array {v2, v0, v3, v4, v4}, [I

    move-result-object v0

    filled-new-array {v1, v0}, [[I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiScoreCard;->LINK_BANDWIDTH_BYTE_DELTA_THR_KBYTE:[[I

    .line 1916
    const-string v11, " ConnectFailureDiscon: "

    const-string v12, " ConsecutiveWrongPassword: "

    const-string v1, " ConnectAttempt: "

    const-string v2, " ConnectFailure: "

    const-string v3, " ConnectDurSec: "

    const-string v4, " AssocRej: "

    const-string v5, " AssocTimeout: "

    const-string v6, " AuthFailure: "

    const-string v7, " ShortDiscNonlocal: "

    const-string v8, " DisconnectNonlocal: "

    const-string v9, " Disconnect: "

    const-string v10, " ConsecutiveConnectFailure: "

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/WifiScoreCard;->CONNECTION_CNT_NAME:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/Clock;Ljava/lang/String;Lcom/android/server/wifi/DeviceConfigFacade;Landroid/content/Context;Lcom/android/server/wifi/WifiGlobals;)V
    .registers 13

    .line 277
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 107
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x1

    .line 109
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mPersistentHistograms:Z

    .line 131
    new-instance v2, Lcom/android/wifi/x/android/util/LocalLog;

    const/16 v3, 0x100

    invoke-direct {v2, v3}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iput-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    const/4 v2, 0x3

    .line 132
    new-array v3, v2, [I

    const/4 v4, 0x2

    const/4 v5, 0x5

    aput v5, v3, v4

    aput v4, v3, v1

    aput v4, v3, v0

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[J

    iput-object v3, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2ErrorAccPercent:[[[J

    .line 134
    new-array v3, v2, [I

    aput v5, v3, v4

    aput v4, v3, v1

    aput v4, v3, v0

    invoke-static {v6, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[J

    iput-object v3, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstErrorAccPercent:[[[J

    .line 136
    new-array v3, v2, [I

    aput v5, v3, v4

    aput v4, v3, v1

    aput v4, v3, v0

    invoke-static {v6, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[J

    iput-object v3, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstValue:[[[J

    .line 138
    new-array v2, v2, [I

    aput v5, v2, v4

    aput v4, v2, v1

    aput v4, v2, v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[I

    iput-object v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    .line 265
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mIfaceToInfoMap:Ljava/util/Map;

    .line 2115
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    const/16 v1, 0x32

    .line 2116
    iput v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidTargetSize:I

    .line 2117
    iput v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidReferenced:I

    .line 2169
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    .line 278
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mClock:Lcom/android/server/wifi/Clock;

    .line 279
    iput-object p4, p0, Lcom/android/server/wifi/WifiScoreCard;->mContext:Landroid/content/Context;

    .line 280
    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2KeySeed:Ljava/lang/String;

    .line 281
    new-instance p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    const-string p2, "02:00:00:00:00:00"

    invoke-static {p2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p2

    const-string p4, ""

    invoke-direct {p1, p0, p4, p2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;-><init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;Landroid/net/MacAddress;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    .line 282
    new-instance p1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    invoke-direct {p1, p0, p4}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;-><init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerNetwork:Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    .line 283
    iput-object p3, p0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 284
    iput-object p5, p0, Lcom/android/server/wifi/WifiScoreCard;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-void
.end method

.method private calculateAvg(JI)I
    .registers 6

    if-lez p3, :cond_6

    int-to-long v0, p3

    .line 2647
    div-long/2addr p1, v0

    long-to-int p0, p1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private clean()V
    .registers 5

    .line 2271
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    if-nez v0, :cond_5

    goto :goto_51

    .line 2272
    :cond_5
    iget v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidReferenced:I

    iget v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidTargetSize:I

    if-lt v0, v1, :cond_51

    .line 2273
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard;->doWritesBssid()I

    .line 2275
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2276
    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4f

    .line 2277
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    .line 2278
    iget-boolean v3, v1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->referenced:Z

    if-eqz v3, :cond_32

    .line 2279
    iput-boolean v2, v1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->referenced:Z

    goto :goto_18

    .line 2281
    :cond_32
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 2282
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_18

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Evict "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiScoreCard"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_18

    .line 2285
    :cond_4f
    iput v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidReferenced:I

    :cond_51
    :goto_51
    return-void
.end method

.method public static computeHashLong(Ljava/lang/String;Landroid/net/MacAddress;Ljava/lang/String;)J
    .registers 13

    .line 2299
    const-string v0, "WifiScoreCard"

    const-wide/16 v1, 0x0

    :try_start_4
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->decodeSsid(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_8} :catch_60

    .line 2306
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    .line 2308
    invoke-static {p0}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p0

    .line 2310
    invoke-virtual {p1}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p1

    filled-new-array {p2, p0, p1}, [[B

    move-result-object p0

    const/4 p1, 0x0

    move p2, p1

    move v3, p2

    :goto_1b
    const/4 v4, 0x3

    if-ge p2, v4, :cond_27

    .line 2315
    aget-object v4, p0, p2

    array-length v4, v4

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    add-int/lit8 p2, p2, 0x1

    goto :goto_1b

    .line 2317
    :cond_27
    new-array p2, v3, [B

    move v3, p1

    move v5, v3

    :goto_2b
    if-ge v3, v4, :cond_47

    .line 2320
    aget-object v6, p0, v3

    add-int/lit8 v7, v5, 0x1

    .line 2321
    array-length v8, v6

    int-to-byte v8, v8

    aput-byte v8, p2, v5

    move v5, v7

    move v7, p1

    .line 2322
    :goto_37
    array-length v8, v6

    if-ge v7, v8, :cond_44

    add-int/lit8 v8, v5, 0x1

    .line 2323
    aget-byte v9, v6, v7

    aput-byte v9, p2, v5

    add-int/lit8 v7, v7, 0x1

    move v5, v8

    goto :goto_37

    :cond_44
    add-int/lit8 v3, v3, 0x1

    goto :goto_2b

    .line 2329
    :cond_47
    :try_start_47
    const-string p0, "SHA-256"

    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0
    :try_end_4d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_47 .. :try_end_4d} :catch_5a

    .line 2334
    invoke-virtual {p0, p2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 2335
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p0

    return-wide p0

    .line 2331
    :catch_5a
    const-string p0, "SHA-256 not supported."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-wide v1

    .line 2301
    :catch_60
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "NativeUtil.decodeSsid failed: malformed string: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-wide v1
.end method

.method private detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I
    .registers 8

    .line 737
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 738
    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->getBugReportThresholdExtraRatio()I

    move-result v0

    mul-int/2addr p4, v0

    mul-int/2addr p5, v0

    .line 739
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/WifiScoreCard;->isHighPercentageAndEnoughCount(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)Z

    move-result p0

    if-eqz p0, :cond_f

    return p3

    :cond_f
    const/4 p0, -0x1

    return p0
.end method

.method private doWritesBssid()I
    .registers 10

    .line 2219
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 2222
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    move v3, v2

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    .line 2223
    iget-boolean v5, v4, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    if-eqz v5, :cond_12

    .line 2224
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->finishPendingRead()V

    const/4 v5, 0x1

    .line 2225
    invoke-virtual {v4, v5}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->toAccessPoint(Z)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object v5

    .line 2226
    iget-object v6, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v4, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    invoke-virtual {p0, v8}, Lcom/android/server/wifi/WifiScoreCard;->groupHintFromSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->setCluster(Ljava/lang/String;Ljava/lang/String;)V

    .line 2227
    iget-object v6, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v7

    const-string v8, "scorecard.proto"

    invoke-interface {v6, v7, v8, v5}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->write(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 2229
    iput-boolean v1, v4, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    add-int/lit8 v2, v2, 0x1

    .line 2231
    array-length v4, v5

    add-int/2addr v3, v4

    goto :goto_12

    .line 2234
    :cond_4f
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_70

    if-lez v2, :cond_70

    .line 2235
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Write count: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", bytes: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiScoreCard"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_70
    return v2
.end method

.method private doWritesNetwork()I
    .registers 10

    .line 2241
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 2244
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v1

    move v3, v2

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    .line 2245
    iget-boolean v5, v4, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    if-eqz v5, :cond_12

    .line 2246
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->finishPendingRead()V

    .line 2247
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->toNetworkStats()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object v5

    .line 2248
    iget-object v6, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v4, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->ssid:Ljava/lang/String;

    invoke-virtual {p0, v8}, Lcom/android/server/wifi/WifiScoreCard;->groupHintFromSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->setCluster(Ljava/lang/String;Ljava/lang/String;)V

    .line 2249
    iget-object v6, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v7

    const-string v8, "perNetworkData"

    invoke-interface {v6, v7, v8, v5}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->write(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 2250
    iput-boolean v1, v4, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->changed:Z

    add-int/lit8 v2, v2, 0x1

    .line 2252
    array-length v4, v5

    add-int/2addr v3, v4

    goto :goto_12

    .line 2255
    :cond_4e
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_6f

    if-lez v2, :cond_6f

    .line 2256
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Write count: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", bytes: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiScoreCard"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6f
    return v2
.end method

.method private dumpBandwdithStatsPerBand(I)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;
    .registers 4

    .line 2601
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;-><init>()V

    const/4 v1, 0x0

    .line 2602
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiScoreCard;->dumpBandwidthStatsPerLink(II)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->tx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    const/4 v1, 0x1

    .line 2603
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiScoreCard;->dumpBandwidthStatsPerLink(II)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;->rx:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    return-object v0
.end method

.method private dumpBandwidthStatsPerLevel(III)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;
    .registers 8

    .line 2624
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-gtz v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 2629
    :cond_c
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;-><init>()V

    .line 2630
    iput p3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->signalLevel:I

    .line 2631
    iput v0, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->count:I

    .line 2632
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstValue:[[[J

    aget-object v2, v2, p1

    aget-object v2, v2, p2

    aget-wide v2, v2, p3

    invoke-direct {p0, v2, v3, v0}, Lcom/android/server/wifi/WifiScoreCard;->calculateAvg(JI)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->avgBandwidthKbps:I

    .line 2633
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2ErrorAccPercent:[[[J

    aget-object v2, v2, p1

    aget-object v2, v2, p2

    aget-wide v2, v2, p3

    invoke-direct {p0, v2, v3, v0}, Lcom/android/server/wifi/WifiScoreCard;->calculateAvg(JI)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->l2ErrorPercent:I

    .line 2635
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstErrorAccPercent:[[[J

    aget-object v2, v2, p1

    aget-object v2, v2, p2

    aget-wide v2, v2, p3

    invoke-direct {p0, v2, v3, v0}, Lcom/android/server/wifi/WifiScoreCard;->calculateAvg(JI)I

    move-result v0

    iput v0, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;->bandwidthEstErrorPercent:I

    .line 2639
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    const/4 v2, 0x0

    aput v2, v0, p3

    .line 2640
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstValue:[[[J

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    const-wide/16 v2, 0x0

    aput-wide v2, v0, p3

    .line 2641
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2ErrorAccPercent:[[[J

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    aput-wide v2, v0, p3

    .line 2642
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstErrorAccPercent:[[[J

    aget-object p0, p0, p1

    aget-object p0, p0, p2

    aput-wide v2, p0, p3

    return-object v1
.end method

.method private dumpBandwidthStatsPerLink(II)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;
    .registers 8

    .line 2609
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;-><init>()V

    .line 2610
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_c
    const/4 v4, 0x5

    if-ge v3, v4, :cond_1b

    .line 2613
    invoke-direct {p0, p1, p2, v3}, Lcom/android/server/wifi/WifiScoreCard;->dumpBandwidthStatsPerLevel(III)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    move-result-object v4

    if-eqz v4, :cond_18

    .line 2615
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 2618
    :cond_1b
    new-array p0, v2, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLink;->level:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerLevel;

    return-object v0
.end method

.method private geTxLinkSpeedWithSufficientTxRate(Lcom/android/server/wifi/ExtendedWifiInfo;)I
    .registers 6

    .line 411
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSuccessfulTxPacketsPerSecond()D

    move-result-wide v0

    .line 412
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getLostTxPacketsPerSecond()D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 413
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRetriedTxPacketsPerSecond()D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 411
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 414
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getTxLinkSpeedMbps()I

    move-result p1

    .line 415
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "txRate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " txSpeed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    const/4 p0, 0x4

    if-lt v0, p0, :cond_34

    return p1

    :cond_34
    const/4 p0, -0x1

    return p0
.end method

.method private getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;
    .registers 3

    .line 269
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mIfaceToInfoMap:Ljava/util/Map;

    new-instance v0, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    return-object p0
.end method

.method private static groupHintFromLong(J)Ljava/lang/String;
    .registers 4

    .line 2339
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "G"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static intsInRange(II)[I
    .registers 5

    sub-int/2addr p1, p0

    add-int/lit8 p1, p1, 0x1

    .line 145
    new-array v0, p1, [I

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p1, :cond_f

    add-int v2, p0, v1

    .line 147
    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_f
    return-object v0
.end method

.method private isHighPercentageAndEnoughCount(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)Z
    .registers 7

    const/16 p0, 0x64

    .line 751
    invoke-static {p4, p0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 755
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p4

    if-lt p4, p5, :cond_1d

    .line 756
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p2

    const/4 p4, 0x1

    add-int/2addr p2, p4

    mul-int/2addr p2, p0

    .line 757
    invoke-virtual {p1, p6}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getCount(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    mul-int/2addr p3, p0

    if-lt p2, p3, :cond_1d

    return p4

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3

    .line 2099
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_a

    .line 2100
    const-string p0, "WifiScoreCard"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method

.method private logv(Ljava/lang/String;)V
    .registers 4

    .line 2105
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_a

    .line 2106
    const-string v0, "WifiScoreCard"

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2108
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private mergeBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;[[[J[[[I)V
    .registers 7

    .line 977
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->hasStats2G()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 978
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->getStats2G()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, p2, v1

    aget-object v1, p3, v1

    invoke-direct {p0, v0, v2, v1}, Lcom/android/server/wifi/WifiScoreCard;->mergeBandwidthStatsAllLink(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;[[J[[I)V

    .line 980
    :cond_12
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->hasStatsAbove2G()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 981
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->getStatsAbove2G()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    move-result-object p1

    const/4 v0, 0x1

    aget-object p2, p2, v0

    aget-object p3, p3, v0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreCard;->mergeBandwidthStatsAllLink(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;[[J[[I)V

    :cond_24
    return-void
.end method

.method private mergeBandwidthStatsAllLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;[J[I)V
    .registers 10

    .line 997
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->getLevelCount()I

    move-result p0

    const/4 v0, 0x0

    :goto_5
    if-ge v0, p0, :cond_2c

    .line 999
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->getLevel(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    move-result-object v1

    .line 1000
    invoke-virtual {v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->hasValue()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 1001
    aget-wide v2, p2, v0

    invoke-virtual {v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->getValue()J

    move-result-wide v4

    add-long/2addr v2, v4

    aput-wide v2, p2, v0

    .line 1003
    :cond_1a
    invoke-virtual {v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->hasCount()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 1004
    aget v2, p3, v0

    invoke-virtual {v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->getCount()I

    move-result v1

    add-int/2addr v2, v1

    aput v2, p3, v0

    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_2c
    return-void
.end method

.method private mergeBandwidthStatsAllLink(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;[[J[[I)V
    .registers 7

    .line 987
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->hasTx()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 988
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->getTx()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, p2, v1

    aget-object v1, p3, v1

    invoke-direct {p0, v0, v2, v1}, Lcom/android/server/wifi/WifiScoreCard;->mergeBandwidthStatsAllLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;[J[I)V

    .line 990
    :cond_12
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->hasRx()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 991
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->getRx()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    move-result-object p1

    const/4 v0, 0x1

    aget-object p2, p2, v0

    aget-object p3, p3, v0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiScoreCard;->mergeBandwidthStatsAllLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;[J[I)V

    :cond_24
    return-void
.end method

.method private noteDisconnectionForIface(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V
    .registers 10

    .line 322
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    if-eqz v0, :cond_8

    .line 323
    iget-object v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidPrev:Ljava/lang/String;

    :goto_6
    move-object v3, v0

    goto :goto_b

    :cond_8
    iget-object v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidCurr:Ljava/lang/String;

    goto :goto_6

    .line 324
    :goto_b
    sget-object v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->DISCONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/16 v4, -0x7f

    move-object v1, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WifiScoreCard;->updatePerNetwork(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Ljava/lang/String;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    .line 326
    iget-boolean p0, v1, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_32

    iget-wide p0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    const-wide/16 v0, -0x1

    cmp-long p0, p0, v0

    if-lez p0, :cond_32

    iget-boolean p0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    if-nez p0, :cond_32

    .line 328
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const-string p1, "WifiScoreCard"

    const-string v0, "handleNetworkDisconnect"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_32
    return-void
.end method

.method private noteRoam(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 5

    .line 567
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_ROAM:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v0, p2}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 568
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsRoam:J

    return-void
.end method

.method private printAvgStats([J[ILjava/io/PrintWriter;)V
    .registers 10

    .line 2692
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x5

    if-ge v1, v2, :cond_25

    .line 2694
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-wide v3, p1, v1

    aget v5, p2, v1

    invoke-direct {p0, v3, v4, v5}, Lcom/android/server/wifi/WifiScoreCard;->calculateAvg(JI)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 2696
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private printValues([ILjava/io/PrintWriter;)V
    .registers 6

    .line 2684
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    :goto_6
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1f

    .line 2686
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v2, p1, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 2688
    :cond_1f
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private requestReadBssid(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)V
    .registers 4

    .line 2152
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    if-eqz p0, :cond_12

    .line 2153
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)V

    const-string p1, "scorecard.proto"

    invoke-interface {p0, v0, p1, v1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->read(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiScoreCard$BlobListener;)V

    :cond_12
    return-void
.end method

.method private requestReadForAllChanged()V
    .registers 4

    .line 2159
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    .line 2160
    iget-boolean v2, v1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->changed:Z

    if-eqz v2, :cond_a

    .line 2161
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard;->requestReadBssid(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)V

    goto :goto_a

    :cond_1e
    return-void
.end method

.method private resetAllConnectionStatesInternal()V
    .registers 4

    .line 333
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mIfaceToInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    const/4 v2, 0x0

    .line 334
    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/WifiScoreCard;->resetConnectionStateForIfaceInternal(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;Z)V

    goto :goto_a

    :cond_1b
    return-void
.end method

.method private resetConnectionStateForIfaceInternal(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;Z)V
    .registers 5

    const/4 p0, 0x0

    if-nez p2, :cond_5

    .line 345
    iput-boolean p0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    .line 347
    :cond_5
    iget-boolean p2, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    const-wide/16 v0, -0x1

    if-nez p2, :cond_d

    .line 348
    iput-wide v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    .line 350
    :cond_d
    iput-wide v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsRoam:J

    .line 351
    iput-boolean p0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->polled:Z

    .line 352
    iput-boolean p0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->validatedThisConnectionAtLeastOnce:Z

    .line 353
    iput-boolean p0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->nonlocalDisconnection:Z

    .line 354
    iput-wide v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->firmwareAlertTimeMs:J

    return-void
.end method

.method private toBandwidthStats(JI)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;
    .registers 4

    .line 969
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;

    move-result-object p0

    .line 970
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;->setValue(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;

    .line 971
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;->setCount(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;

    .line 972
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    return-object p0
.end method

.method private toBandwidthStatsAll([[[J[[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;
    .registers 6

    .line 947
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 948
    aget-object v2, p1, v1

    aget-object v1, p2, v1

    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/WifiScoreCard;->toBandwidthStatsAllLink([[J[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;->setStats2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;

    const/4 v1, 0x1

    .line 949
    aget-object p1, p1, v1

    aget-object p2, p2, v1

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->toBandwidthStatsAllLink([[J[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;->setStatsAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;

    .line 950
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    return-object p0
.end method

.method private toBandwidthStatsAllLevel([J[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;
    .registers 8

    .line 961
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;

    move-result-object v0

    const/4 v1, 0x0

    :goto_5
    const/4 v2, 0x5

    if-ge v1, v2, :cond_16

    .line 963
    aget-wide v2, p1, v1

    aget v4, p2, v1

    invoke-direct {p0, v2, v3, v4}, Lcom/android/server/wifi/WifiScoreCard;->toBandwidthStats(JI)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;->addLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 965
    :cond_16
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    return-object p0
.end method

.method private toBandwidthStatsAllLink([[J[[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;
    .registers 6

    .line 954
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 955
    aget-object v2, p1, v1

    aget-object v1, p2, v1

    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/WifiScoreCard;->toBandwidthStatsAllLevel([J[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;->setTx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;

    const/4 v1, 0x1

    .line 956
    aget-object p1, p1, v1

    aget-object p2, p2, v1

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->toBandwidthStatsAllLevel([J[I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;->setRx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;

    .line 957
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    return-object p0
.end method

.method private updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 11

    .line 363
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object v2

    .line 365
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v4

    .line 366
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v5

    .line 367
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v6

    .line 368
    invoke-virtual {p2}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v7

    move-object v3, p1

    .line 364
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->updateEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;IIILjava/lang/String;)V

    .line 369
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->setNetworkConfigId(I)V

    .line 370
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "BSSID update "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " ID: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v2, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    return-void
.end method

.method private updatePerNetwork(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Ljava/lang/String;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V
    .registers 10

    move-object v0, p0

    .line 379
    invoke-virtual {v0, p2}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object p0

    .line 380
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "network update "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    if-nez p2, :cond_14

    goto :goto_18

    .line 381
    :cond_14
    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_18
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " ID: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->id:I

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " RSSI "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " txSpeed "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 380
    invoke-direct {v0, p2}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    move p2, p3

    move p3, p4

    move p4, p5

    move-object p5, p6

    .line 382
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->updateEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 2585
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2586
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2587
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard;->resetAllConnectionStatesInternal()V

    return-void
.end method

.method public detectAbnormalConnectionFailure(Ljava/lang/String;)I
    .registers 9

    .line 695
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object p1

    .line 696
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRecentStats()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move-result-object v1

    .line 697
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getRecentCountCode()I

    move-result p1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_24

    .line 699
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 701
    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAuthFailureHighThrPercent()I

    move-result v4

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 702
    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getAuthFailureCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x2

    move-object v0, p0

    .line 699
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I

    move-result p0

    return p0

    :cond_24
    move-object v0, p0

    const/4 p0, 0x3

    if-ne p1, p0, :cond_3c

    .line 705
    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 707
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocRejectionHighThrPercent()I

    move-result v4

    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 708
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocRejectionCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x0

    .line 705
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I

    move-result p0

    return p0

    :cond_3c
    const/4 p0, 0x4

    if-ne p1, p0, :cond_53

    .line 711
    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 713
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocTimeoutHighThrPercent()I

    move-result v4

    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 714
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getAssocTimeoutCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x1

    .line 711
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I

    move-result p0

    return p0

    :cond_53
    const/16 p0, 0xa

    if-ne p1, p0, :cond_6c

    .line 717
    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 719
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureDisconnectionHighThrPercent()I

    move-result v4

    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 720
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureDisconnectionCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/16 v2, 0xa

    const/4 v3, 0x6

    .line 717
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I

    move-result p0

    return p0

    :cond_6c
    const/4 p0, 0x1

    if-ne p1, p0, :cond_83

    .line 723
    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 725
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureHighThrPercent()I

    move-result v4

    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 726
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getConnectionFailureCountMin()I

    move-result v5

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    .line 723
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I

    move-result p0

    return p0

    :cond_83
    const/4 p0, -0x1

    return p0
.end method

.method public detectAbnormalDisconnection(Ljava/lang/String;)I
    .registers 9

    .line 670
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object p1

    .line 671
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    if-eqz v0, :cond_b

    iget-object p1, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidPrev:Ljava/lang/String;

    goto :goto_d

    :cond_b
    iget-object p1, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidCurr:Ljava/lang/String;

    .line 672
    :goto_d
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object p1

    .line 673
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->getRecentStats()Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;

    move-result-object v1

    .line 674
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getRecentCountCode()I

    move-result p1

    const/4 v0, 0x6

    if-ne p1, v0, :cond_32

    .line 675
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 677
    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getShortConnectionNonlocalHighThrPercent()I

    move-result v4

    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 678
    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->getShortConnectionNonlocalCountMin()I

    move-result v5

    const/16 v6, 0x8

    const/4 v2, 0x6

    const/4 v3, 0x5

    move-object v0, p0

    .line 675
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I

    move-result p0

    return p0

    :cond_32
    move-object v0, p0

    .line 680
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;->getRecentCountCode()I

    move-result p0

    const/4 p1, 0x7

    if-ne p0, p1, :cond_4f

    .line 681
    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 683
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getDisconnectionNonlocalHighThrPercent()I

    move-result v4

    iget-object p0, v0, Lcom/android/server/wifi/WifiScoreCard;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 684
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getDisconnectionNonlocalCountMin()I

    move-result v5

    const/16 v6, 0x8

    const/4 v2, 0x7

    const/4 v3, 0x4

    .line 681
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiScoreCard;->detectAbnormalFailureReason(Lcom/android/server/wifi/WifiScoreCard$NetworkConnectionStats;IIIII)I

    move-result p0

    return p0

    :cond_4f
    const/4 p0, -0x1

    return p0
.end method

.method public doWrites()I
    .registers 2

    .line 2215
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard;->doWritesBssid()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard;->doWritesNetwork()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 2654
    const-string v0, "Dump of WifiScoreCard"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2655
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current SSID(s):"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mIfaceToInfoMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda2;-><init>()V

    .line 2656
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    const-string v2, ","

    .line 2658
    invoke-static {v2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2655
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2660
    :try_start_35
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_3a} :catch_3b

    goto :goto_3f

    :catch_3b
    move-exception p1

    .line 2662
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 2665
    :goto_3f
    const-string p1, " BW Estimation Stats"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    move p3, p1

    :goto_46
    const/4 v0, 0x2

    if-ge p3, v0, :cond_b0

    if-nez p3, :cond_4e

    .line 2667
    const-string v1, "2G"

    goto :goto_50

    :cond_4e
    const-string v1, "5G"

    :goto_50
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move v1, p1

    :goto_54
    if-ge v1, v0, :cond_ad

    if-nez v1, :cond_5b

    .line 2669
    const-string v2, " Tx"

    goto :goto_5d

    :cond_5b
    const-string v2, " Rx"

    :goto_5d
    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2670
    const-string v2, " Count"

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2671
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    aget-object v2, v2, p3

    aget-object v2, v2, v1

    invoke-direct {p0, v2, p2}, Lcom/android/server/wifi/WifiScoreCard;->printValues([ILjava/io/PrintWriter;)V

    .line 2672
    const-string v2, " AvgKbps"

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2673
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstValue:[[[J

    aget-object v2, v2, p3

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    aget-object v3, v3, p3

    aget-object v3, v3, v1

    invoke-direct {p0, v2, v3, p2}, Lcom/android/server/wifi/WifiScoreCard;->printAvgStats([J[ILjava/io/PrintWriter;)V

    .line 2674
    const-string v2, " BwEst error"

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2675
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstErrorAccPercent:[[[J

    aget-object v2, v2, p3

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    aget-object v3, v3, p3

    aget-object v3, v3, v1

    invoke-direct {p0, v2, v3, p2}, Lcom/android/server/wifi/WifiScoreCard;->printAvgStats([J[ILjava/io/PrintWriter;)V

    .line 2676
    const-string v2, " L2 error"

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2677
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2ErrorAccPercent:[[[J

    aget-object v2, v2, p3

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreCard;->mBwEstCount:[[[I

    aget-object v3, v3, p3

    aget-object v3, v3, v1

    invoke-direct {p0, v2, v3, p2}, Lcom/android/server/wifi/WifiScoreCard;->printAvgStats([J[ILjava/io/PrintWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_54

    :cond_ad
    add-int/lit8 p3, p3, 0x1

    goto :goto_46

    .line 2680
    :cond_b0
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public dumpBandwidthEstimatorStats()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;
    .registers 3

    .line 2594
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;-><init>()V

    const/4 v1, 0x0

    .line 2595
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard;->dumpBandwdithStatsPerBand(I)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->stats2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    const/4 v1, 0x1

    .line 2596
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard;->dumpBandwdithStatsPerBand(I)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats;->statsAbove2G:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$BandwidthEstimatorStats$PerBand;

    return-object v0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 202
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method fetchByBssid(Landroid/net/MacAddress;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;
    .registers 2

    .line 2344
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    return-object p0
.end method

.method fetchByNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;
    .registers 2

    .line 2349
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    return-object p0
.end method

.method public getBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 4

    .line 639
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p0

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->blocklistStreakCount:[I

    aget p0, p0, p3

    return p0
.end method

.method public getBssidConnectionTimestampMs(Ljava/lang/String;Ljava/lang/String;)J
    .registers 3

    .line 620
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p0

    iget-wide p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->lastConnectionTimestampMs:J

    return-wide p0
.end method

.method public getL2KeyAndGroupHint(Lcom/android/server/wifi/ExtendedWifiInfo;)Landroid/util/Pair;
    .registers 4

    .line 291
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p1

    .line 292
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    if-ne p1, v0, :cond_17

    .line 293
    new-instance p0, Landroid/util/Pair;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 295
    :cond_17
    new-instance v0, Landroid/util/Pair;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->groupHintFromSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public getNetworkListBase64(Z)Ljava/lang/String;
    .registers 2

    .line 2568
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->getNetworkListByteArray(Z)[B

    move-result-object p0

    const/4 p1, 0x0

    .line 2569
    invoke-static {p0, p1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNetworkListByteArray(Z)[B
    .registers 8

    .line 2527
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 2528
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    .line 2529
    iget-object v3, v2, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    .line 2530
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    if-nez v4, :cond_33

    .line 2532
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    move-result-object v4

    .line 2533
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_33

    .line 2535
    iget-object v3, v2, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;->setSsid(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    .line 2538
    :cond_33
    invoke-static {v2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->-$$Nest$fgetmNetworkAgentId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)I

    move-result v3

    invoke-virtual {v4}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;->getNetworkAgentId()I

    move-result v5

    if-lt v3, v5, :cond_44

    .line 2539
    invoke-static {v2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->-$$Nest$fgetmNetworkAgentId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)I

    move-result v3

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;->setNetworkAgentId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    .line 2541
    :cond_44
    invoke-static {v2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->-$$Nest$fgetmNetworkConfigId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)I

    move-result v3

    invoke-virtual {v4}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;->getNetworkConfigId()I

    move-result v5

    if-lt v3, v5, :cond_55

    .line 2542
    invoke-static {v2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->-$$Nest$fgetmNetworkConfigId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)I

    move-result v3

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;->setNetworkConfigId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    .line 2544
    :cond_55
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->toAccessPoint(Z)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;->addAccessPoints(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    goto :goto_f

    .line 2546
    :cond_5d
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_67
    :goto_67
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_85

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    .line 2547
    iget-object v1, p1, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->ssid:Ljava/lang/String;

    .line 2548
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    if-eqz v1, :cond_67

    .line 2550
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->toNetworkStats()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;->setNetworkStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    goto :goto_67

    .line 2553
    :cond_85
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;

    move-result-object p0

    .line 2554
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_91
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;

    .line 2555
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;->addNetworks(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;

    goto :goto_91

    .line 2557
    :cond_a1
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public groupHintFromSsid(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 302
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    iget-object v0, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bssid:Landroid/net/MacAddress;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mL2KeySeed:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lcom/android/server/wifi/WifiScoreCard;->computeHashLong(Ljava/lang/String;Landroid/net/MacAddress;Ljava/lang/String;)J

    move-result-wide p0

    .line 303
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->groupHintFromLong(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public incrementBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 4

    .line 629
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p0

    .line 630
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->blocklistStreakCount:[I

    aget p1, p0, p3

    add-int/lit8 p1, p1, 0x1

    aput p1, p0, p3

    return p1
.end method

.method public installMemoryStore(Lcom/android/server/wifi/WifiScoreCard$MemoryStore;)V
    .registers 4

    .line 184
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    const-string v1, "WifiScoreCard"

    if-nez v0, :cond_14

    .line 186
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    .line 187
    const-string p1, "Installing MemoryStore"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard;->requestReadForAllChanged()V

    return-void

    .line 190
    :cond_14
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    .line 191
    const-string p0, "Reinstalling MemoryStore"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;
    .registers 6

    if-eqz p1, :cond_73

    .line 2122
    const-string v0, "<unknown ssid>"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73

    if-nez p2, :cond_d

    goto :goto_73

    .line 2126
    :cond_d
    :try_start_d
    invoke-static {p2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p2
    :try_end_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_11} :catch_70

    .line 2130
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    iget-object v0, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->bssid:Landroid/net/MacAddress;

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 2131
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    return-object p0

    .line 2133
    :cond_1e
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    const/4 v1, 0x1

    if-eqz v0, :cond_31

    .line 2134
    iget-object v2, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_61

    .line 2135
    :cond_31
    new-instance v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;-><init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;Landroid/net/MacAddress;)V

    .line 2136
    iget-object p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    if-eqz p1, :cond_5e

    .line 2138
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Discarding stats for score card (ssid changed) ID: "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "WifiScoreCard"

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2139
    iget-boolean p1, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->referenced:Z

    if-eqz p1, :cond_5e

    iget p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidReferenced:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidReferenced:I

    .line 2141
    :cond_5e
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->requestReadBssid(Lcom/android/server/wifi/WifiScoreCard$PerBssid;)V

    .line 2143
    :cond_61
    iget-boolean p1, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->referenced:Z

    if-nez p1, :cond_6f

    .line 2144
    iput-boolean v1, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->referenced:Z

    .line 2145
    iget p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidReferenced:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssidReferenced:I

    .line 2146
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard;->clean()V

    :cond_6f
    return-object v0

    .line 2128
    :catch_70
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    return-object p0

    .line 2123
    :cond_73
    :goto_73
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerBssid:Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    return-object p0
.end method

.method lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;
    .registers 4

    if-eqz p1, :cond_23

    .line 2171
    const-string v0, "<unknown ssid>"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_23

    .line 2175
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    if-nez v0, :cond_22

    .line 2177
    new-instance v0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;-><init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    .line 2178
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2179
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->requestReadNetwork(Lcom/android/server/wifi/WifiScoreCard$PerNetwork;)V

    :cond_22
    return-object v0

    .line 2172
    :cond_23
    :goto_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mPlaceholderPerNetwork:Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    return-object p0
.end method

.method public noteConnectionAttempt(Lcom/android/server/wifi/ExtendedWifiInfo;ILjava/lang/String;)V
    .registers 12

    .line 469
    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object v7

    .line 472
    iget-wide v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-lez v0, :cond_1c

    .line 473
    iget-boolean v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->polled:Z

    if-eqz v0, :cond_19

    .line 474
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->LAST_POLL_BEFORE_SWITCH:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    :cond_19
    const/4 v0, 0x1

    .line 476
    iput-boolean v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    .line 478
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    const/4 v0, 0x0

    .line 479
    iput-boolean v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->polled:Z

    .line 480
    iget-object v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidCurr:Ljava/lang/String;

    iput-object v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidPrev:Ljava/lang/String;

    .line 481
    iput-object p3, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->ssidCurr:Ljava/lang/String;

    .line 482
    iput-wide v2, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->firmwareAlertTimeMs:J

    .line 484
    sget-object v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_ATTEMPT:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v1, p0

    move v4, p2

    move-object v3, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WifiScoreCard;->updatePerNetwork(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Ljava/lang/String;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    .line 486
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "CONNECTION_ATTEMPT"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p2, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    if-eqz p2, :cond_47

    const-string p2, " X "

    goto :goto_49

    :cond_47
    const-string p2, " "

    :goto_49
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public noteConnectionFailure(Lcom/android/server/wifi/ExtendedWifiInfo;ILjava/lang/String;I)V
    .registers 13

    .line 532
    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object v7

    .line 534
    sget-object v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->CONNECTION_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    const/4 v5, -0x1

    move-object v1, p0

    move v4, p2

    move-object v3, p3

    move v6, p4

    .line 535
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WifiScoreCard;->updatePerNetwork(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Ljava/lang/String;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    const/4 p0, 0x0

    .line 537
    invoke-direct {v1, v7, p0}, Lcom/android/server/wifi/WifiScoreCard;->resetConnectionStateForIfaceInternal(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;Z)V

    return-void
.end method

.method public noteFirmwareAlert(I)V
    .registers 6

    .line 514
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 516
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard;->mIfaceToInfoMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    .line 517
    iput-wide v0, v3, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->firmwareAlertTimeMs:J

    goto :goto_10

    .line 519
    :cond_1f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "firmware alert with error code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public noteIpConfiguration(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 10

    .line 428
    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object v7

    .line 429
    sget-object v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_CONFIGURATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 430
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v4

    .line 431
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getTxLinkSpeedMbps()I

    move-result v5

    const/4 v6, -0x1

    move-object v1, p0

    .line 430
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WifiScoreCard;->updatePerNetwork(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Ljava/lang/String;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    .line 432
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiScoreCard;->lookupNetwork(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object p0

    .line 433
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->-$$Nest$minitBandwidthFilter(Lcom/android/server/wifi/WifiScoreCard$PerNetwork;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    const/4 p0, 0x0

    .line 434
    iput-boolean p0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->attemptingSwitch:Z

    .line 435
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard;->doWrites()I

    return-void
.end method

.method public noteIpReachabilityLost(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 7

    .line 546
    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object v0

    .line 547
    iget-wide v1, v0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsRoam:J

    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    if-lez v3, :cond_18

    .line 548
    iput-wide v1, v0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsConnectionAttemptStart:J

    .line 549
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_FAILURE:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    goto :goto_1d

    .line 551
    :cond_18
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->IP_REACHABILITY_LOST:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 555
    :goto_1d
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard;->doWrites()I

    return-void
.end method

.method public noteNetworkAgentCreated(Lcom/android/server/wifi/ExtendedWifiInfo;I)V
    .registers 5

    .line 493
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p1

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NETWORK_AGENT_ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    .line 495
    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->-$$Nest$fputmNetworkAgentId(Lcom/android/server/wifi/WifiScoreCard$PerBssid;I)V

    return-void
.end method

.method public noteNonlocalDisconnect(Ljava/lang/String;I)V
    .registers 4

    .line 503
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object p1

    const/4 v0, 0x1

    .line 505
    iput-boolean v0, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->nonlocalDisconnection:Z

    .line 506
    iput p2, p1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->disconnectionReason:I

    .line 507
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "nonlocal disconnection with reason: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public noteSignalPoll(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 12

    .line 391
    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object v7

    .line 392
    iget-boolean v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->polled:Z

    const/16 v8, -0x7f

    if-nez v0, :cond_1c

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    if-eq v0, v8, :cond_1c

    .line 393
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->FIRST_POLL_AFTER_CONNECTION:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    const/4 v0, 0x1

    .line 394
    iput-boolean v0, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->polled:Z

    .line 396
    :cond_1c
    sget-object v2, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->SIGNAL_POLL:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 397
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->geTxLinkSpeedWithSufficientTxRate(Lcom/android/server/wifi/ExtendedWifiInfo;)I

    move-result v5

    .line 398
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v4

    const/4 v6, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WifiScoreCard;->updatePerNetwork(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Ljava/lang/String;IIILcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    .line 400
    iget-wide v2, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsRoam:J

    const-wide/16 v4, -0x1

    cmp-long p0, v2, v4

    if-lez p0, :cond_59

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p0

    if-eq p0, v8, :cond_59

    .line 401
    iget-object p0, v1, Lcom/android/server/wifi/WifiScoreCard;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v8, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsRoam:J

    sub-long/2addr v2, v8

    const-wide/16 v8, 0xfa0

    cmp-long p0, v2, v8

    if-ltz p0, :cond_59

    .line 403
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->ROAM_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 404
    iput-wide v4, v7, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->tsRoam:J

    .line 405
    invoke-direct {v1}, Lcom/android/server/wifi/WifiScoreCard;->doWritesBssid()I

    :cond_59
    return-void
.end method

.method public noteSupplicantStateChanged(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 4

    .line 593
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ifaceName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",wifiInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public noteSupplicantStateChanging(Lcom/android/server/wifi/ExtendedWifiInfo;Landroid/net/wifi/SupplicantState;)V
    .registers 5

    .line 579
    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object v0

    .line 580
    sget-object v1, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne p2, v1, :cond_15

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v1

    if-ne v1, p2, :cond_15

    .line 582
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->noteRoam(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 584
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Changing state to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->logd(Ljava/lang/String;)V

    return-void
.end method

.method public noteValidationFailure(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 2

    .line 0
    return-void
.end method

.method public noteValidationSuccess(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 4

    .line 444
    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->getIfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object v0

    .line 445
    iget-boolean v1, v0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->validatedThisConnectionAtLeastOnce:Z

    if-eqz v1, :cond_d

    return-void

    .line 446
    :cond_d
    sget-object v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->VALIDATION_SUCCESS:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    const/4 p1, 0x1

    .line 447
    iput-boolean p1, v0, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;->validatedThisConnectionAtLeastOnce:Z

    .line 448
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard;->doWrites()I

    return-void
.end method

.method public noteWifiDisabled(Lcom/android/server/wifi/ExtendedWifiInfo;)V
    .registers 3

    .line 602
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;->WIFI_DISABLED:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiScoreCard;->updatePerBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;Lcom/android/server/wifi/ExtendedWifiInfo;)V

    return-void
.end method

.method perBssidFromAccessPoint(Ljava/lang/String;Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;
    .registers 5

    .line 2354
    invoke-virtual {p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->getBssid()Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v0

    .line 2355
    new-instance v1, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;-><init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;Landroid/net/MacAddress;)V

    invoke-virtual {v1, p2}, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p0

    return-object p0
.end method

.method perNetworkFromNetworkStats(Ljava/lang/String;Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;
    .registers 4

    .line 2360
    new-instance v0, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;-><init>(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/WifiScoreCard$PerNetwork;->mergeNetworkStatsFromMemory(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)Lcom/android/server/wifi/WifiScoreCard$PerNetwork;

    move-result-object p0

    return-object p0
.end method

.method public removeNetwork(Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_2a

    .line 2189
    const-string v0, "<unknown ssid>"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_2a

    .line 2192
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForNetwork:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2193
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 2194
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    if-nez v0, :cond_23

    goto :goto_2a

    .line 2195
    :cond_23
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->groupHintFromSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->removeCluster(Ljava/lang/String;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method requestReadNetwork(Lcom/android/server/wifi/WifiScoreCard$PerNetwork;)V
    .registers 4

    .line 2199
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mMemoryStore:Lcom/android/server/wifi/WifiScoreCard$MemoryStore;

    if-eqz p0, :cond_12

    .line 2200
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->getL2Key()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/WifiScoreCard$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiScoreCard$PerNetwork;)V

    const-string p1, "perNetworkData"

    invoke-interface {p0, v0, p1, v1}, Lcom/android/server/wifi/WifiScoreCard$MemoryStore;->read(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiScoreCard$BlobListener;)V

    :cond_12
    return-void
.end method

.method public resetAllConnectionStates()V
    .registers 4

    .line 315
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard;->mIfaceToInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    .line 316
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteDisconnectionForIface(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    const/4 v2, 0x1

    .line 317
    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/WifiScoreCard;->resetConnectionStateForIfaceInternal(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;Z)V

    goto :goto_a

    :cond_1e
    return-void
.end method

.method public resetBssidBlocklistStreak(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    .line 647
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p0

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->blocklistStreakCount:[I

    const/4 p1, 0x0

    aput p1, p0, p3

    return-void
.end method

.method public resetBssidBlocklistStreakForSsid(Ljava/lang/String;)V
    .registers 7

    .line 654
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard;->mApForBssid:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 655
    :cond_a
    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 656
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    .line 657
    iget-object v1, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->ssid:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    goto :goto_a

    :cond_25
    const/4 v1, 0x0

    move v2, v1

    .line 660
    :goto_27
    iget-object v3, v0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->blocklistStreakCount:[I

    array-length v4, v3

    if-ge v2, v4, :cond_a

    .line 661
    aput v1, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    :cond_31
    return-void
.end method

.method public resetConnectionState(Ljava/lang/String;)V
    .registers 3

    .line 308
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->getIfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;

    move-result-object p1

    .line 309
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiScoreCard;->noteDisconnectionForIface(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;)V

    const/4 v0, 0x1

    .line 310
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiScoreCard;->resetConnectionStateForIfaceInternal(Lcom/android/server/wifi/WifiScoreCard$IfaceInfo;Z)V

    return-void
.end method

.method public setBssidConnectionTimestampMs(Ljava/lang/String;Ljava/lang/String;J)J
    .registers 5

    .line 610
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiScoreCard;->lookupBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/WifiScoreCard$PerBssid;

    move-result-object p0

    .line 611
    iget-wide p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->lastConnectionTimestampMs:J

    .line 612
    iput-wide p3, p0, Lcom/android/server/wifi/WifiScoreCard$PerBssid;->lastConnectionTimestampMs:J

    return-wide p1
.end method
