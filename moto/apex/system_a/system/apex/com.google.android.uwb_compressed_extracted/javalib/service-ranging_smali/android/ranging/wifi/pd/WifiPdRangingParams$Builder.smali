.class public final Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
.super Ljava/lang/Object;
.source "WifiPdRangingParams.java"


# instance fields
.field private mChannelWidth:I

.field private mDeviceIk:[B

.field private mDiscoveryChannelFrequencyMhz:I

.field private mIsResponder80211azNtbSupported:Z

.field private mPasnMode:I

.field private mPassword:Ljava/lang/String;

.field private mPeerMacAddress:Landroid/net/MacAddress;

.field private mPreambleType:I

.field private mRangingUpdateRate:I


# direct methods
.method public constructor <init>(Landroid/net/MacAddress;)V
    .registers 5

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x985

    .line 208
    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDiscoveryChannelFrequencyMhz:I

    const/4 v0, 0x1

    .line 209
    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mRangingUpdateRate:I

    const/4 v1, 0x0

    .line 210
    iput v1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPasnMode:I

    const/4 v2, 0x0

    .line 211
    iput-object v2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDeviceIk:[B

    .line 212
    iput-object v2, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPassword:Ljava/lang/String;

    .line 213
    iput v1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPreambleType:I

    .line 214
    iput-boolean v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mIsResponder80211azNtbSupported:Z

    .line 215
    iput v1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mChannelWidth:I

    .line 223
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPeerMacAddress:Landroid/net/MacAddress;

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/wifi/pd/WifiPdRangingParams;
    .registers 14

    .line 332
    iget v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPasnMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    .line 333
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPassword:Ljava/lang/String;

    const-string v1, "Password must be set for authenticated PASN."

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 334
    iget-object v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDeviceIk:[B

    const-string v1, "Device IK must be set for authenticated PASN."

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 336
    :cond_13
    new-instance v2, Landroid/ranging/wifi/pd/WifiPdRangingParams;

    iget-object v3, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPeerMacAddress:Landroid/net/MacAddress;

    iget v4, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDiscoveryChannelFrequencyMhz:I

    iget v5, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mRangingUpdateRate:I

    iget v6, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPasnMode:I

    iget-object v7, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDeviceIk:[B

    iget-object v8, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPassword:Ljava/lang/String;

    iget v9, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPreambleType:I

    iget-boolean v10, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mIsResponder80211azNtbSupported:Z

    iget v11, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mChannelWidth:I

    const/4 v12, 0x0

    invoke-direct/range {v2 .. v12}, Landroid/ranging/wifi/pd/WifiPdRangingParams;-><init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZILandroid/ranging/wifi/pd/WifiPdRangingParams-IA;)V

    return-object v2
.end method

.method public setChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 320
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mChannelWidth:I

    return-object p0
.end method

.method public setDeviceIk([B)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 272
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDeviceIk:[B

    return-object p0
.end method

.method public setDiscoveryChannelFrequencyMhz(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 236
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDiscoveryChannelFrequencyMhz:I

    return-object p0
.end method

.method public setPasnMode(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 260
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPasnMode:I

    return-object p0
.end method

.method public setPassword(Ljava/lang/String;)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 284
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPassword:Ljava/lang/String;

    return-object p0
.end method

.method public setPreambleType(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 296
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPreambleType:I

    return-object p0
.end method

.method public setRangingUpdateRate(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 248
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mRangingUpdateRate:I

    return-object p0
.end method

.method public setResponder80211azNtbSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2

    .line 308
    iput-boolean p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mIsResponder80211azNtbSupported:Z

    return-object p0
.end method
