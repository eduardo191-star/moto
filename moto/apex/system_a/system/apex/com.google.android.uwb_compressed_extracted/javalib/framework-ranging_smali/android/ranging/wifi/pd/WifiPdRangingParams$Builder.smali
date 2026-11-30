.class public final Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
.super Ljava/lang/Object;
.source "WifiPdRangingParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/wifi/pd/WifiPdRangingParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mChannelWidth:I

.field private blacklist mDeviceIk:[B

.field private blacklist mDiscoveryChannelFrequencyMhz:I

.field private blacklist mIsResponder80211azNtbSupported:Z

.field private blacklist mPasnMode:I

.field private blacklist mPassword:Ljava/lang/String;

.field private blacklist mPeerMacAddress:Landroid/net/MacAddress;

.field private blacklist mPreambleType:I

.field private blacklist mRangingUpdateRate:I


# direct methods
.method public constructor blacklist <init>(Landroid/net/MacAddress;)V
    .registers 5
    .param p1, "peerMacAddress"    # Landroid/net/MacAddress;

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 208
    const/16 v0, 0x985

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDiscoveryChannelFrequencyMhz:I

    .line 209
    const/4 v0, 0x1

    iput v0, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mRangingUpdateRate:I

    .line 210
    const/4 v1, 0x0

    iput v1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPasnMode:I

    .line 211
    const/4 v2, 0x0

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

    .line 225
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/wifi/pd/WifiPdRangingParams;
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

.method public blacklist setChannelWidth(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "channelWidth"    # I

    .line 320
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mChannelWidth:I

    .line 321
    return-object p0
.end method

.method public blacklist setDeviceIk([B)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "deviceIk"    # [B

    .line 272
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDeviceIk:[B

    .line 273
    return-object p0
.end method

.method public blacklist setDiscoveryChannelFrequencyMhz(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "discoveryChannelFrequencyMhz"    # I

    .line 236
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mDiscoveryChannelFrequencyMhz:I

    .line 237
    return-object p0
.end method

.method public blacklist setPasnMode(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "pasnMode"    # I

    .line 260
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPasnMode:I

    .line 261
    return-object p0
.end method

.method public blacklist setPassword(Ljava/lang/String;)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "password"    # Ljava/lang/String;

    .line 284
    iput-object p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPassword:Ljava/lang/String;

    .line 285
    return-object p0
.end method

.method public blacklist setPreambleType(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "preambleType"    # I

    .line 296
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mPreambleType:I

    .line 297
    return-object p0
.end method

.method public blacklist setRangingUpdateRate(I)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "rangingUpdateRate"    # I

    .line 248
    iput p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mRangingUpdateRate:I

    .line 249
    return-object p0
.end method

.method public blacklist setResponder80211azNtbSupported(Z)Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;
    .registers 2
    .param p1, "isResponder80211azNtbSupported"    # Z

    .line 308
    iput-boolean p1, p0, Landroid/ranging/wifi/pd/WifiPdRangingParams$Builder;->mIsResponder80211azNtbSupported:Z

    .line 309
    return-object p0
.end method
