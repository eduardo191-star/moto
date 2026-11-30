.class public final Landroid/ranging/wifi/pd/WifiPdRangingParams;
.super Ljava/lang/Object;
.source "WifiPdRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/wifi/pd/WifiPdRangingParams;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mChannelWidth:I

.field private final blacklist mDeviceIk:[B

.field private final blacklist mDiscoveryChannelFrequencyMhz:I

.field private final blacklist mIsResponder80211azNtbSupported:Z

.field private final blacklist mPasnMode:I

.field private final blacklist mPassword:Ljava/lang/String;

.field private final blacklist mPeerMacAddress:Landroid/net/MacAddress;

.field private final blacklist mPreambleType:I

.field private final blacklist mRangingUpdateRate:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 163
    new-instance v0, Landroid/ranging/wifi/pd/WifiPdRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/wifi/pd/WifiPdRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZI)V
    .registers 10
    .param p1, "peerMacAddress"    # Landroid/net/MacAddress;
    .param p2, "discoveryChannelFrequencyMhz"    # I
    .param p3, "rangingUpdateRate"    # I
    .param p4, "pasnMode"    # I
    .param p5, "deviceIk"    # [B
    .param p6, "password"    # Ljava/lang/String;
    .param p7, "preambleType"    # I
    .param p8, "isResponder80211azNtbSupported"    # Z
    .param p9, "channelWidth"    # I

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPeerMacAddress:Landroid/net/MacAddress;

    .line 74
    iput p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDiscoveryChannelFrequencyMhz:I

    .line 75
    iput p3, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mRangingUpdateRate:I

    .line 76
    iput p4, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPasnMode:I

    .line 77
    iput-object p5, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDeviceIk:[B

    .line 78
    iput-object p6, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPassword:Ljava/lang/String;

    .line 79
    iput p7, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPreambleType:I

    .line 80
    iput-boolean p8, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mIsResponder80211azNtbSupported:Z

    .line 81
    iput p9, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mChannelWidth:I

    .line 82
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZILandroid/ranging/wifi/pd/WifiPdRangingParams-IA;)V
    .registers 11

    invoke-direct/range {p0 .. p9}, Landroid/ranging/wifi/pd/WifiPdRangingParams;-><init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZI)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 147
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getChannelWidth()I
    .registers 2

    .line 142
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mChannelWidth:I

    return v0
.end method

.method public blacklist getDeviceIk()[B
    .registers 2

    .line 115
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDeviceIk:[B

    return-object v0
.end method

.method public blacklist getDiscoveryChannelFrequencyMhz()I
    .registers 2

    .line 93
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDiscoveryChannelFrequencyMhz:I

    return v0
.end method

.method public blacklist getPasnMode()I
    .registers 2

    .line 105
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPasnMode:I

    return v0
.end method

.method public blacklist getPassword()Ljava/lang/String;
    .registers 2

    .line 125
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPassword:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPeerMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 87
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPeerMacAddress:Landroid/net/MacAddress;

    return-object v0
.end method

.method public blacklist getPreambleType()I
    .registers 2

    .line 131
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPreambleType:I

    return v0
.end method

.method public blacklist getRangingUpdateRate()I
    .registers 2

    .line 99
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mRangingUpdateRate:I

    return v0
.end method

.method public blacklist isResponder80211azNtbSupported()Z
    .registers 2

    .line 136
    iget-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mIsResponder80211azNtbSupported:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 152
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPeerMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 153
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDiscoveryChannelFrequencyMhz:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 155
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPasnMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 156
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDeviceIk:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 157
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPassword:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 158
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPreambleType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    iget-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mIsResponder80211azNtbSupported:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 160
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mChannelWidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 161
    return-void
.end method
