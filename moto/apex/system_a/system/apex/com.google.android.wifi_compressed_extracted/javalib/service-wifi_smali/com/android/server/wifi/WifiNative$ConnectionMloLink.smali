.class public Lcom/android/server/wifi/WifiNative$ConnectionMloLink;
.super Ljava/lang/Object;
.source "WifiNative.java"


# instance fields
.field private final mApMacAddress:Landroid/net/MacAddress;

.field private final mChannelBandwidth:I

.field private final mFrequencyMHz:I

.field private final mLinkId:I

.field private final mMaxNumberRxSpatialStreams:I

.field private final mMaxNumberTxSpatialStreams:I

.field private final mStaMacAddress:Landroid/net/MacAddress;

.field private final mTidsDownlinkMap:Ljava/util/BitSet;

.field private final mTidsUplinkMap:Ljava/util/BitSet;


# direct methods
.method constructor <init>(ILandroid/net/MacAddress;Landroid/net/MacAddress;BBIIII)V
    .registers 10

    .line 4377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4378
    iput p1, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mLinkId:I

    .line 4379
    iput-object p2, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mStaMacAddress:Landroid/net/MacAddress;

    .line 4380
    iput-object p3, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mApMacAddress:Landroid/net/MacAddress;

    const/4 p1, 0x1

    .line 4381
    new-array p2, p1, [B

    const/4 p3, 0x0

    aput-byte p5, p2, p3

    invoke-static {p2}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mTidsDownlinkMap:Ljava/util/BitSet;

    .line 4382
    new-array p1, p1, [B

    aput-byte p4, p1, p3

    invoke-static {p1}, Ljava/util/BitSet;->valueOf([B)Ljava/util/BitSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mTidsUplinkMap:Ljava/util/BitSet;

    .line 4383
    iput p6, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mFrequencyMHz:I

    .line 4384
    iput p7, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mChannelBandwidth:I

    .line 4385
    iput p8, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mMaxNumberTxSpatialStreams:I

    .line 4386
    iput p9, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mMaxNumberRxSpatialStreams:I

    return-void
.end method


# virtual methods
.method public getApMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 4451
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mApMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public getChannelBandwidth()I
    .registers 1

    .line 4467
    iget p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mChannelBandwidth:I

    return p0
.end method

.method public getFrequencyMHz()I
    .registers 1

    .line 4460
    iget p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mFrequencyMHz:I

    return p0
.end method

.method public getLinkId()I
    .registers 1

    .line 4433
    iget p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mLinkId:I

    return p0
.end method

.method public getMaxNumberRxSpatialStreams()I
    .registers 1

    .line 4481
    iget p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mMaxNumberRxSpatialStreams:I

    return p0
.end method

.method public getMaxNumberTxSpatialStreams()I
    .registers 1

    .line 4474
    iget p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mMaxNumberTxSpatialStreams:I

    return p0
.end method

.method public getStaMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 4442
    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mStaMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public isAnyTidMapped()Z
    .registers 2

    .line 4395
    iget-object v0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mTidsDownlinkMap:Ljava/util/BitSet;

    invoke-virtual {v0}, Ljava/util/BitSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p0, p0, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->mTidsUplinkMap:Ljava/util/BitSet;

    invoke-virtual {p0}, Ljava/util/BitSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x0

    return p0

    :cond_12
    const/4 p0, 0x1

    return p0
.end method
