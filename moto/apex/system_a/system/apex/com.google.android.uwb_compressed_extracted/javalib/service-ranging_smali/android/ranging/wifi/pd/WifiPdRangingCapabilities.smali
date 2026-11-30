.class public final Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
.super Ljava/lang/Object;
.source "WifiPdRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final m80211azNtbMinRangingIntervalMillis:I

.field private final m80211mcMinRangingIntervalMillis:I

.field private final mIs80211azNtbSupported:Z

.field private final mIs80211mcSupported:Z

.field private final mMaxChannelWidth:I

.field private final mMaxPreamble:I

.field private final mProximityDetectionMacAddress:Landroid/net/MacAddress;

.field private final mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

.field private final mSupportedPasnModes:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 125
    new-instance v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 5

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    .line 107
    const-class v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v0, v2, v1}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 108
    const-class v0, Landroid/net/MacAddress;

    .line 109
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v2, Landroid/net/MacAddress;

    .line 108
    invoke-virtual {p1, v0, v2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/MacAddress;

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    .line 110
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211mcSupported:Z

    .line 111
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211azNtbSupported:Z

    .line 112
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxChannelWidth:I

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxPreamble:I

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    .line 115
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v0, v2, v1}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 117
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211mcMinRangingIntervalMillis:I

    .line 118
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)V
    .registers 3

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetmSupportedPasnModes(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    .line 95
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetmProximityDetectionMacAddress(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Landroid/net/MacAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    .line 96
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetmIs80211mcSupported(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211mcSupported:Z

    .line 97
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetmIs80211azNtbSupported(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211azNtbSupported:Z

    .line 98
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetmMaxChannelWidth(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxChannelWidth:I

    .line 99
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetmMaxPreamble(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxPreamble:I

    .line 100
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetmSupportedDiscoveryChannelFrequenciesMhz(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    .line 101
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetm80211mcMinRangingIntervalMillis(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211mcMinRangingIntervalMillis:I

    .line 102
    invoke-static {p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;->-$$Nest$fgetm80211azNtbMinRangingIntervalMillis(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;-><init>(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public get80211azNtbMinRangingInterval()Ljava/time/Duration;
    .registers 3

    .line 248
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    int-to-long v0, p0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public get80211mcMinRangingInterval()Ljava/time/Duration;
    .registers 3

    .line 238
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211mcMinRangingIntervalMillis:I

    int-to-long v0, p0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public getMaxChannelWidth()I
    .registers 1

    .line 207
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxChannelWidth:I

    return p0
.end method

.method public getMaxPreamble()I
    .registers 1

    .line 217
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxPreamble:I

    return p0
.end method

.method public getProximityDetectionMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 179
    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public getSupportedDiscoveryChannelFrequenciesMhz()Ljava/util/Set;
    .registers 2

    .line 228
    new-instance v0, Ljava/util/TreeSet;

    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedPasnModes()Ljava/util/Set;
    .registers 2

    .line 169
    new-instance v0, Ljava/util/TreeSet;

    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getTechnology()I
    .registers 1

    .line 0
    const/4 p0, 0x5

    return p0
.end method

.method public is80211azNtbSupported()Z
    .registers 1

    .line 197
    iget-boolean p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211azNtbSupported:Z

    return p0
.end method

.method public is80211mcSupported()Z
    .registers 1

    .line 188
    iget-boolean p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211mcSupported:Z

    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 145
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 146
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 147
    iget-boolean p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211mcSupported:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 148
    iget-boolean p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211azNtbSupported:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 149
    iget p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxChannelWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    iget p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxPreamble:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 151
    iget-object p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 152
    iget p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211mcMinRangingIntervalMillis:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 153
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
