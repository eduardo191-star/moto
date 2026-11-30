.class public final Landroid/net/wifi/usd/DiscoveryResult$Builder;
.super Ljava/lang/Object;
.source "DiscoveryResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/usd/DiscoveryResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDevIk:[B

.field private blacklist mIsFsdEnabled:Z

.field private final blacklist mPeerId:I

.field private blacklist mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

.field private blacklist mServiceProtoType:I

.field private blacklist mServiceSpecificInfo:[B


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDevIk(Landroid/net/wifi/usd/DiscoveryResult$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mDevIk:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsFsdEnabled(Landroid/net/wifi/usd/DiscoveryResult$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mIsFsdEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPeerId(Landroid/net/wifi/usd/DiscoveryResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mPeerId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmProximityRangingInfo(Landroid/net/wifi/usd/DiscoveryResult$Builder;)Landroid/net/wifi/usd/ProximityRangingInfo;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceProtoType(Landroid/net/wifi/usd/DiscoveryResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mServiceProtoType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceSpecificInfo(Landroid/net/wifi/usd/DiscoveryResult$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mServiceSpecificInfo:[B

    return-object p0
.end method

.method public constructor whitelist <init>(I)V
    .registers 3
    .param p1, "peerId"    # I

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    .line 167
    iput-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mDevIk:[B

    .line 175
    iput p1, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mPeerId:I

    .line 176
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/usd/DiscoveryResult;
    .registers 3

    .line 267
    new-instance v0, Landroid/net/wifi/usd/DiscoveryResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/wifi/usd/DiscoveryResult;-><init>(Landroid/net/wifi/usd/DiscoveryResult$Builder;Landroid/net/wifi/usd/DiscoveryResult-IA;)V

    return-object v0
.end method

.method public blacklist setDeviceIdentityKey([B)Landroid/net/wifi/usd/DiscoveryResult$Builder;
    .registers 4
    .param p1, "devIk"    # [B

    .line 247
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 250
    if-eqz p1, :cond_16

    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_e

    goto :goto_16

    .line 251
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Device Identity Key must be 16 bytes long."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 254
    :cond_16
    :goto_16
    iput-object p1, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mDevIk:[B

    .line 255
    return-object p0

    .line 248
    :cond_19
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setFsdEnabled(Z)Landroid/net/wifi/usd/DiscoveryResult$Builder;
    .registers 2
    .param p1, "isFsdEnabled"    # Z

    .line 214
    iput-boolean p1, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mIsFsdEnabled:Z

    .line 215
    return-object p0
.end method

.method public blacklist setProximityRangingInfo(Landroid/net/wifi/usd/ProximityRangingInfo;)Landroid/net/wifi/usd/DiscoveryResult$Builder;
    .registers 3
    .param p1, "proximityRangingInfo"    # Landroid/net/wifi/usd/ProximityRangingInfo;

    .line 230
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 233
    iput-object p1, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    .line 234
    return-object p0

    .line 231
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setServiceProtoType(I)Landroid/net/wifi/usd/DiscoveryResult$Builder;
    .registers 2
    .param p1, "serviceProtoType"    # I

    .line 201
    iput p1, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mServiceProtoType:I

    .line 202
    return-object p0
.end method

.method public whitelist setServiceSpecificInfo([B)Landroid/net/wifi/usd/DiscoveryResult$Builder;
    .registers 2
    .param p1, "serviceSpecificInfo"    # [B

    .line 188
    iput-object p1, p0, Landroid/net/wifi/usd/DiscoveryResult$Builder;->mServiceSpecificInfo:[B

    .line 189
    return-object p0
.end method
