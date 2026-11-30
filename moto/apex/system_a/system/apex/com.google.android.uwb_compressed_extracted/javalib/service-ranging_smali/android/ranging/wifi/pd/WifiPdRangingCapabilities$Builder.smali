.class public final Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "WifiPdRangingCapabilities.java"


# instance fields
.field private m80211azNtbMinRangingIntervalMillis:I

.field private m80211mcMinRangingIntervalMillis:I

.field private mIs80211azNtbSupported:Z

.field private mIs80211mcSupported:Z

.field private mMaxChannelWidth:I

.field private mMaxPreamble:I

.field private mProximityDetectionMacAddress:Landroid/net/MacAddress;

.field private mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

.field private mSupportedPasnModes:Ljava/util/List;


# direct methods
.method static bridge synthetic -$$Nest$fgetm80211azNtbMinRangingIntervalMillis(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211azNtbMinRangingIntervalMillis:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetm80211mcMinRangingIntervalMillis(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211mcMinRangingIntervalMillis:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIs80211azNtbSupported(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211azNtbSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIs80211mcSupported(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211mcSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxChannelWidth(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxChannelWidth:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxPreamble(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxPreamble:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmProximityDetectionMacAddress(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Landroid/net/MacAddress;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedDiscoveryChannelFrequenciesMhz(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedPasnModes(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedPasnModes:Ljava/util/List;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedPasnModes:Ljava/util/List;

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211mcSupported:Z

    .line 261
    iput-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211azNtbSupported:Z

    .line 262
    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxChannelWidth:I

    .line 263
    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxPreamble:I

    .line 264
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    .line 265
    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211mcMinRangingIntervalMillis:I

    .line 266
    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211azNtbMinRangingIntervalMillis:I

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
    .registers 3

    .line 391
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    new-instance v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;-><init>(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities-IA;)V

    return-object v0
.end method

.method public set80211azNtbMinRangingIntervalMillis(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2

    .line 380
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211azNtbMinRangingIntervalMillis:I

    return-object p0
.end method

.method public set80211azNtbSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2

    .line 317
    iput-boolean p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211azNtbSupported:Z

    return-object p0
.end method

.method public set80211mcMinRangingIntervalMillis(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2

    .line 368
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211mcMinRangingIntervalMillis:I

    return-object p0
.end method

.method public set80211mcSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2

    .line 304
    iput-boolean p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211mcSupported:Z

    return-object p0
.end method

.method public setMaxChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2

    .line 330
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxChannelWidth:I

    return-object p0
.end method

.method public setMaxPreamble(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2

    .line 343
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxPreamble:I

    return-object p0
.end method

.method public setProximityDetectionMacAddress(Landroid/net/MacAddress;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2

    .line 290
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public setSupportedDiscoveryChannelFrequenciesMhz(Ljava/util/Set;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 3

    .line 356
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    return-object p0
.end method

.method public setSupportedPasnModes(Ljava/util/Set;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 3

    .line 277
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedPasnModes:Ljava/util/List;

    return-object p0
.end method
