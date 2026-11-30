.class public Landroid/net/wifi/usd/DiscoveryResult;
.super Ljava/lang/Object;
.source "DiscoveryResult.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/usd/DiscoveryResult$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mDevIk:[B

.field private final blacklist mIsFsdEnabled:Z

.field private final blacklist mPeerId:I

.field private final blacklist mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

.field private final blacklist mServiceProtoType:I

.field private final blacklist mServiceSpecificInfo:[B


# direct methods
.method private constructor blacklist <init>(Landroid/net/wifi/usd/DiscoveryResult$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/net/wifi/usd/DiscoveryResult$Builder;

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-static {p1}, Landroid/net/wifi/usd/DiscoveryResult$Builder;->-$$Nest$fgetmPeerId(Landroid/net/wifi/usd/DiscoveryResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mPeerId:I

    .line 50
    invoke-static {p1}, Landroid/net/wifi/usd/DiscoveryResult$Builder;->-$$Nest$fgetmServiceSpecificInfo(Landroid/net/wifi/usd/DiscoveryResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceSpecificInfo:[B

    .line 51
    invoke-static {p1}, Landroid/net/wifi/usd/DiscoveryResult$Builder;->-$$Nest$fgetmServiceProtoType(Landroid/net/wifi/usd/DiscoveryResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceProtoType:I

    .line 52
    invoke-static {p1}, Landroid/net/wifi/usd/DiscoveryResult$Builder;->-$$Nest$fgetmIsFsdEnabled(Landroid/net/wifi/usd/DiscoveryResult$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mIsFsdEnabled:Z

    .line 53
    invoke-static {p1}, Landroid/net/wifi/usd/DiscoveryResult$Builder;->-$$Nest$fgetmProximityRangingInfo(Landroid/net/wifi/usd/DiscoveryResult$Builder;)Landroid/net/wifi/usd/ProximityRangingInfo;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    .line 54
    invoke-static {p1}, Landroid/net/wifi/usd/DiscoveryResult$Builder;->-$$Nest$fgetmDevIk(Landroid/net/wifi/usd/DiscoveryResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mDevIk:[B

    .line 55
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/wifi/usd/DiscoveryResult$Builder;Landroid/net/wifi/usd/DiscoveryResult-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/usd/DiscoveryResult;-><init>(Landroid/net/wifi/usd/DiscoveryResult$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 125
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 126
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/usd/DiscoveryResult;

    const/4 v2, 0x0

    if-eqz v1, :cond_3f

    move-object v1, p1

    check-cast v1, Landroid/net/wifi/usd/DiscoveryResult;

    .line 127
    .local v1, "that":Landroid/net/wifi/usd/DiscoveryResult;
    iget v3, p0, Landroid/net/wifi/usd/DiscoveryResult;->mPeerId:I

    iget v4, v1, Landroid/net/wifi/usd/DiscoveryResult;->mPeerId:I

    if-ne v3, v4, :cond_3d

    iget v3, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceProtoType:I

    iget v4, v1, Landroid/net/wifi/usd/DiscoveryResult;->mServiceProtoType:I

    if-ne v3, v4, :cond_3d

    iget-boolean v3, p0, Landroid/net/wifi/usd/DiscoveryResult;->mIsFsdEnabled:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/DiscoveryResult;->mIsFsdEnabled:Z

    if-ne v3, v4, :cond_3d

    iget-object v3, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceSpecificInfo:[B

    iget-object v4, v1, Landroid/net/wifi/usd/DiscoveryResult;->mServiceSpecificInfo:[B

    .line 130
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_3d

    iget-object v3, p0, Landroid/net/wifi/usd/DiscoveryResult;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    iget-object v4, v1, Landroid/net/wifi/usd/DiscoveryResult;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    .line 131
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    iget-object v3, p0, Landroid/net/wifi/usd/DiscoveryResult;->mDevIk:[B

    iget-object v4, v1, Landroid/net/wifi/usd/DiscoveryResult;->mDevIk:[B

    .line 132
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_3d

    goto :goto_3e

    :cond_3d
    move v0, v2

    .line 127
    :goto_3e
    return v0

    .line 126
    .end local v1    # "that":Landroid/net/wifi/usd/DiscoveryResult;
    :cond_3f
    return v2
.end method

.method public blacklist getDeviceIdentityKey()[B
    .registers 2

    .line 117
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 120
    iget-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mDevIk:[B

    return-object v0

    .line 118
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getPeerId()I
    .registers 2

    .line 61
    iget v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mPeerId:I

    return v0
.end method

.method public blacklist getProximityRangingInfo()Landroid/net/wifi/usd/ProximityRangingInfo;
    .registers 2

    .line 97
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 100
    iget-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    return-object v0

    .line 98
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getServiceProtoType()I
    .registers 2

    .line 78
    iget v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceProtoType:I

    return v0
.end method

.method public whitelist getServiceSpecificInfo()[B
    .registers 2

    .line 70
    iget-object v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceSpecificInfo:[B

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 137
    iget v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mPeerId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceProtoType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v2, p0, Landroid/net/wifi/usd/DiscoveryResult;->mIsFsdEnabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v3, p0, Landroid/net/wifi/usd/DiscoveryResult;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 139
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceSpecificInfo:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 140
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/DiscoveryResult;->mDevIk:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 141
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public whitelist isFsdEnabled()Z
    .registers 2

    .line 85
    iget-boolean v0, p0, Landroid/net/wifi/usd/DiscoveryResult;->mIsFsdEnabled:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DiscoveryResult{mPeerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/DiscoveryResult;->mPeerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mServiceSpecificInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceSpecificInfo:[B

    .line 148
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mServiceProtoType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/DiscoveryResult;->mServiceProtoType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mIsFsdEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/DiscoveryResult;->mIsFsdEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mProximityRangingInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/DiscoveryResult;->mProximityRangingInfo:Landroid/net/wifi/usd/ProximityRangingInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDevIk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/DiscoveryResult;->mDevIk:[B

    .line 152
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 146
    return-object v0
.end method
