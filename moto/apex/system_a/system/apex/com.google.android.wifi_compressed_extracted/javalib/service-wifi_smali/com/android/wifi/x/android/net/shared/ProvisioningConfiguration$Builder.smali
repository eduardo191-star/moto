.class public Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
.super Ljava/lang/Object;
.source "ProvisioningConfiguration.java"


# instance fields
.field protected mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    new-instance v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;
    .registers 3

    .line 317
    iget-object p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_13

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    if-nez v0, :cond_c

    goto :goto_13

    .line 319
    :cond_c
    const-string p0, "IPv4 must be disabled in IPv6 link-localonly mode."

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 322
    :cond_13
    :goto_13
    new-instance v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;-><init>(Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;)V

    return-object v0
.end method

.method public withApfCapabilities(Landroid/net/apf/ApfCapabilities;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 187
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput-object p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mApfCapabilities:Landroid/net/apf/ApfCapabilities;

    return-object p0
.end method

.method public withCreatorUid(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 235
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mCreatorUid:I

    return-object p0
.end method

.method public withDhcpOptions(Ljava/util/List;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 265
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput-object p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    return-object p0
.end method

.method public withDisplayName(Ljava/lang/String;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput-object p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    return-object p0
.end method

.method public withHostnameSetting(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 300
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    return-object p0
.end method

.method public withIpv6LinkLocalOnly()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 277
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x2

    iput v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    return-object p0
.end method

.method public withLayer2Information(Lcom/android/wifi/x/android/net/shared/Layer2Information;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 254
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput-object p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

    return-object p0
.end method

.method public withNetwork(Landroid/net/Network;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 219
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput-object p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method public withPreDhcpAction()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 143
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/16 v1, 0x4650

    iput v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    return-object p0
.end method

.method public withPreDhcpAction(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 154
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    return-object p0
.end method

.method public withPreconnection()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 162
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    return-object p0
.end method

.method public withProvisioningTimeoutMs(I)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 195
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    return-object p0
.end method

.method public withRandomMacAddress()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 203
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x0

    iput v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    return-object p0
.end method

.method public withScanResultInfo(Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 246
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    iput-object p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    return-object p0
.end method

.method public withStaticConfiguration(Landroid/net/StaticIpConfiguration;)Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 4

    .line 178
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x1

    iput v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    .line 179
    iput-object p1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    return-object p0
.end method

.method public withUniqueEui64AddressesOnly()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 289
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    return-object p0
.end method

.method public withoutIPv4()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x0

    iput v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    return-object p0
.end method

.method public withoutIpReachabilityMonitor()Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    return-object p0
.end method
