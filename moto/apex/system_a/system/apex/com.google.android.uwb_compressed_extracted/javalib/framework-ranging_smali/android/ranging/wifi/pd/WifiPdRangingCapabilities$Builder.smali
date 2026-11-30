.class public final Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "WifiPdRangingCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist m80211azNtbMinRangingIntervalMillis:I

.field private blacklist m80211mcMinRangingIntervalMillis:I

.field private blacklist mIs80211azNtbSupported:Z

.field private blacklist mIs80211mcSupported:Z

.field private blacklist mMaxChannelWidth:I

.field private blacklist mMaxPreamble:I

.field private blacklist mProximityDetectionMacAddress:Landroid/net/MacAddress;

.field private blacklist mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSupportedPasnModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetm80211azNtbMinRangingIntervalMillis(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211azNtbMinRangingIntervalMillis:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetm80211mcMinRangingIntervalMillis(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211mcMinRangingIntervalMillis:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211azNtbSupported(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211azNtbSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211mcSupported(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211mcSupported:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxChannelWidth(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxChannelWidth:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMaxPreamble(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxPreamble:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmProximityDetectionMacAddress(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Landroid/net/MacAddress;
    .registers 1

    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSupportedDiscoveryChannelFrequenciesMhz(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSupportedPasnModes(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedPasnModes:Ljava/util/List;

    return-object p0
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedPasnModes:Ljava/util/List;

    .line 260
    const/4 v0, 0x0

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
.method public blacklist build()Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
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

.method public blacklist set80211azNtbMinRangingIntervalMillis(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2
    .param p1, "minRangingIntervalMillis"    # I

    .line 380
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211azNtbMinRangingIntervalMillis:I

    .line 381
    return-object p0
.end method

.method public blacklist set80211azNtbSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2
    .param p1, "is80211azNtbSupported"    # Z

    .line 317
    iput-boolean p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211azNtbSupported:Z

    .line 318
    return-object p0
.end method

.method public blacklist set80211mcMinRangingIntervalMillis(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2
    .param p1, "minRangingIntervalMillis"    # I

    .line 368
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->m80211mcMinRangingIntervalMillis:I

    .line 369
    return-object p0
.end method

.method public blacklist set80211mcSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2
    .param p1, "is80211mcSupported"    # Z

    .line 304
    iput-boolean p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mIs80211mcSupported:Z

    .line 305
    return-object p0
.end method

.method public blacklist setMaxChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2
    .param p1, "maxChannelWidth"    # I

    .line 330
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxChannelWidth:I

    .line 331
    return-object p0
.end method

.method public blacklist setMaxPreamble(I)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2
    .param p1, "maxPreamble"    # I

    .line 343
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mMaxPreamble:I

    .line 344
    return-object p0
.end method

.method public blacklist setProximityDetectionMacAddress(Landroid/net/MacAddress;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 2
    .param p1, "proximityDetectionMacAddress"    # Landroid/net/MacAddress;

    .line 290
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    .line 292
    return-object p0
.end method

.method public blacklist setSupportedDiscoveryChannelFrequenciesMhz(Ljava/util/Set;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;"
        }
    .end annotation

    .line 356
    .local p1, "supportedDiscoveryChannels":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    .line 357
    return-object p0
.end method

.method public blacklist setSupportedPasnModes(Ljava/util/Set;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;"
        }
    .end annotation

    .line 277
    .local p1, "supportedPasnModes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->mSupportedPasnModes:Ljava/util/List;

    .line 278
    return-object p0
.end method
