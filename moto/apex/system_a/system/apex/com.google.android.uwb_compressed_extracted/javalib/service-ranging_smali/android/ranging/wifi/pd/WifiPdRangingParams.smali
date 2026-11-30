.class public final Landroid/ranging/wifi/pd/WifiPdRangingParams;
.super Ljava/lang/Object;
.source "WifiPdRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mChannelWidth:I

.field private final mDeviceIk:[B

.field private final mDiscoveryChannelFrequencyMhz:I

.field private final mIsResponder80211azNtbSupported:Z

.field private final mPasnMode:I

.field private final mPassword:Ljava/lang/String;

.field private final mPeerMacAddress:Landroid/net/MacAddress;

.field private final mPreambleType:I

.field private final mRangingUpdateRate:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 163
    new-instance v0, Landroid/ranging/wifi/pd/WifiPdRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/wifi/pd/WifiPdRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZI)V
    .registers 10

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

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZILandroid/ranging/wifi/pd/WifiPdRangingParams-IA;)V
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p9}, Landroid/ranging/wifi/pd/WifiPdRangingParams;-><init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZI)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getChannelWidth()I
    .registers 1

    .line 142
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mChannelWidth:I

    return p0
.end method

.method public getDeviceIk()[B
    .registers 1

    .line 115
    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDeviceIk:[B

    return-object p0
.end method

.method public getDiscoveryChannelFrequencyMhz()I
    .registers 1

    .line 93
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDiscoveryChannelFrequencyMhz:I

    return p0
.end method

.method public getPasnMode()I
    .registers 1

    .line 105
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPasnMode:I

    return p0
.end method

.method public getPassword()Ljava/lang/String;
    .registers 1

    .line 125
    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPassword:Ljava/lang/String;

    return-object p0
.end method

.method public getPeerMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 87
    iget-object p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPeerMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public getPreambleType()I
    .registers 1

    .line 131
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPreambleType:I

    return p0
.end method

.method public getRangingUpdateRate()I
    .registers 1

    .line 99
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mRangingUpdateRate:I

    return p0
.end method

.method public isResponder80211azNtbSupported()Z
    .registers 1

    .line 136
    iget-boolean p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mIsResponder80211azNtbSupported:Z

    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 152
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPeerMacAddress:Landroid/net/MacAddress;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 153
    iget p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDiscoveryChannelFrequencyMhz:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    iget p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 155
    iget p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPasnMode:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 156
    iget-object p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mDeviceIk:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 157
    iget-object p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPassword:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 158
    iget p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mPreambleType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    iget-boolean p2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mIsResponder80211azNtbSupported:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 160
    iget p0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams;->mChannelWidth:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
