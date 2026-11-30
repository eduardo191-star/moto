.class public final Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;
.super Ljava/lang/Object;
.source "WifiP2pConnectionInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/p2p/WifiP2pConnectionInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mChannelWidth:I

.field private blacklist mRxNss:I

.field private blacklist mTxNss:I

.field private final blacklist mWifiStandard:I


# direct methods
.method public constructor blacklist <init>(II)V
    .registers 4
    .param p1, "wifiStandard"    # I
    .param p2, "channelWidth"    # I

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mTxNss:I

    .line 183
    iput v0, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mRxNss:I

    .line 187
    iput p1, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mWifiStandard:I

    .line 188
    iput p2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mChannelWidth:I

    .line 189
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/wifi/p2p/WifiP2pConnectionInfo;
    .registers 7

    .line 230
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;

    iget v1, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mWifiStandard:I

    iget v2, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mChannelWidth:I

    iget v3, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mTxNss:I

    iget v4, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mRxNss:I

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/net/wifi/p2p/WifiP2pConnectionInfo;-><init>(IIIILandroid/net/wifi/p2p/WifiP2pConnectionInfo-IA;)V

    return-object v0
.end method

.method public blacklist setRxNss(I)Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;
    .registers 4
    .param p1, "rxNss"    # I

    .line 216
    if-ltz p1, :cond_8

    const/4 v0, 0x4

    if-gt p1, v0, :cond_8

    .line 219
    iput p1, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mRxNss:I

    .line 220
    return-object p0

    .line 217
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "rxNss must be between 0 and 4"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setTxNss(I)Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;
    .registers 4
    .param p1, "txNss"    # I

    .line 200
    if-ltz p1, :cond_8

    const/4 v0, 0x4

    if-gt p1, v0, :cond_8

    .line 203
    iput p1, p0, Landroid/net/wifi/p2p/WifiP2pConnectionInfo$Builder;->mTxNss:I

    .line 204
    return-object p0

    .line 201
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "txNss must be between 0 and 4"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
