.class public final Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
.super Ljava/lang/Object;
.source "WifiPdRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;,
        Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$PasnMode;
    }
.end annotation


# static fields
.field public static final blacklist AUTHENTICATED_PASN_MODE:I = 0x1

.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist UNAUTHENTICATED_PASN_MODE:I


# instance fields
.field private final blacklist m80211azNtbMinRangingIntervalMillis:I

.field private final blacklist m80211mcMinRangingIntervalMillis:I

.field private final blacklist mIs80211azNtbSupported:Z

.field private final blacklist mIs80211mcSupported:Z

.field private final blacklist mMaxChannelWidth:I

.field private final blacklist mMaxPreamble:I

.field private final blacklist mProximityDetectionMacAddress:Landroid/net/MacAddress;

.field private final blacklist mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSupportedPasnModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 125
    new-instance v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 5
    .param p1, "in"    # Landroid/os/Parcel;

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    .line 107
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    const-class v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-class v2, Ljava/lang/Integer;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 108
    const-class v0, Landroid/net/MacAddress;

    .line 109
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/net/MacAddress;

    .line 108
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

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
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    const-class v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-class v2, Ljava/lang/Integer;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 117
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211mcMinRangingIntervalMillis:I

    .line 118
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    .line 119
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;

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

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    .line 103
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;-><init>(Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 140
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist get80211azNtbMinRangingInterval()Ljava/time/Duration;
    .registers 3

    .line 248
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method public blacklist get80211mcMinRangingInterval()Ljava/time/Duration;
    .registers 3

    .line 238
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211mcMinRangingIntervalMillis:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getMaxChannelWidth()I
    .registers 2

    .line 207
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxChannelWidth:I

    return v0
.end method

.method public blacklist getMaxPreamble()I
    .registers 2

    .line 217
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxPreamble:I

    return v0
.end method

.method public blacklist getProximityDetectionMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 179
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    return-object v0
.end method

.method public blacklist getSupportedDiscoveryChannelFrequenciesMhz()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 228
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSupportedPasnModes()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 169
    new-instance v0, Ljava/util/TreeSet;

    iget-object v1, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getTechnology()I
    .registers 2

    .line 158
    const/4 v0, 0x5

    return v0
.end method

.method public blacklist is80211azNtbSupported()Z
    .registers 2

    .line 197
    iget-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211azNtbSupported:Z

    return v0
.end method

.method public blacklist is80211mcSupported()Z
    .registers 2

    .line 188
    iget-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211mcSupported:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 145
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedPasnModes:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 146
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mProximityDetectionMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 147
    iget-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211mcSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 148
    iget-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mIs80211azNtbSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 149
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxChannelWidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mMaxPreamble:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 151
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->mSupportedDiscoveryChannelFrequenciesMhz:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 152
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211mcMinRangingIntervalMillis:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 153
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;->m80211azNtbMinRangingIntervalMillis:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    return-void
.end method
