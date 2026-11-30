.class public Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;
.super Ljava/lang/Object;
.source "ProvisioningConfiguration.java"


# instance fields
.field public mApfCapabilities:Landroid/net/apf/ApfCapabilities;

.field public mCreatorUid:I

.field public mDhcpOptions:Ljava/util/List;

.field public mDisplayName:Ljava/lang/String;

.field public mEnablePreconnection:Z

.field public mHostnameSetting:I

.field public mIPv4ProvisioningMode:I

.field public mIPv6AddrGenMode:I

.field public mIPv6ProvisioningMode:I

.field public mInitialConfig:Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

.field public mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

.field public mNetwork:Landroid/net/Network;

.field public mProvisioningTimeoutMs:I

.field public mRequestedPreDhcpActionMs:I

.field public mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

.field public mStaticIpConfig:Landroid/net/StaticIpConfiguration;

.field public mTransportType:I

.field public mUniqueEui64AddressesOnly:Z

.field public mUsingIpReachabilityMonitor:Z

.field public mUsingMultinetworkPolicyTracker:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 528
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 507
    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    .line 508
    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    const/4 v1, 0x1

    .line 509
    iput-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    .line 510
    iput-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    const/16 v2, 0x4650

    .line 515
    iput v2, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    const/4 v2, 0x2

    .line 516
    iput v2, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    const/4 v3, 0x0

    .line 517
    iput-object v3, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    .line 518
    iput-object v3, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    .line 522
    iput v2, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    .line 523
    iput v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    .line 525
    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    const/4 v0, -0x1

    .line 526
    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;)V
    .registers 6

    .line 530
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 507
    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    .line 508
    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    const/4 v1, 0x1

    .line 509
    iput-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    .line 510
    iput-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    const/16 v2, 0x4650

    .line 515
    iput v2, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    const/4 v2, 0x2

    .line 516
    iput v2, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    const/4 v3, 0x0

    .line 517
    iput-object v3, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    .line 518
    iput-object v3, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    .line 522
    iput v2, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    .line 523
    iput v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    .line 525
    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    const/4 v0, -0x1

    .line 526
    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    .line 531
    iget-boolean v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    .line 532
    iget-boolean v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    .line 533
    iget-boolean v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    .line 534
    iget-boolean v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    iput-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    .line 535
    iget v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    .line 536
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mInitialConfig:Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

    invoke-static {v0}, Lcom/android/wifi/x/android/net/shared/InitialConfiguration;->copy(Lcom/android/wifi/x/android/net/shared/InitialConfiguration;)Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mInitialConfig:Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

    .line 537
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    if-nez v0, :cond_43

    goto :goto_4a

    .line 539
    :cond_43
    new-instance v3, Landroid/net/StaticIpConfiguration;

    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    invoke-direct {v3, v0}, Landroid/net/StaticIpConfiguration;-><init>(Landroid/net/StaticIpConfiguration;)V

    :goto_4a
    iput-object v3, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    .line 540
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mApfCapabilities:Landroid/net/apf/ApfCapabilities;

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mApfCapabilities:Landroid/net/apf/ApfCapabilities;

    .line 541
    iget v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    .line 542
    iget v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    .line 543
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    .line 544
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    .line 545
    iget v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mCreatorUid:I

    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mCreatorUid:I

    .line 546
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    .line 547
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

    .line 548
    iget-object v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    iput-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    .line 549
    iget v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    .line 550
    iget v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    .line 551
    iget v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    iput v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    .line 552
    iget p1, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    iput p1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    return-void
.end method

.method private static dhcpOptionEquals(Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p0, :cond_1b

    if-nez p1, :cond_a

    goto :goto_1b

    .line 690
    :cond_a
    iget-byte v2, p0, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;->type:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;->type:B

    if-ne v2, v3, :cond_1b

    iget-object p0, p0, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;->value:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;->value:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1b

    return v0

    :cond_1b
    :goto_1b
    return v1
.end method

.method private static dhcpOptionListEquals(Ljava/util/List;Ljava/util/List;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p0, :cond_33

    if-nez p1, :cond_a

    goto :goto_33

    .line 699
    :cond_a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_15

    return v1

    :cond_15
    move v2, v1

    .line 701
    :goto_16
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_32

    .line 702
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;

    invoke-static {v3, v4}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->dhcpOptionEquals(Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;Lcom/android/wifi/x/android/net/networkstack/aidl/dhcp/DhcpOption;)Z

    move-result v3

    if-nez v3, :cond_2f

    return v1

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_32
    return v0

    :cond_33
    :goto_33
    return v1
.end method

.method static ipv4ProvisioningModeToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_11

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v0, 0x2

    if-eq p0, v0, :cond_b

    .line 639
    const-string p0, "unknown"

    return-object p0

    .line 637
    :cond_b
    const-string p0, "dhcp"

    return-object p0

    .line 635
    :cond_e
    const-string p0, "static"

    return-object p0

    .line 633
    :cond_11
    const-string p0, "disabled"

    return-object p0
.end method

.method static ipv6ProvisioningModeToString(I)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_11

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v0, 0x2

    if-eq p0, v0, :cond_b

    .line 653
    const-string p0, "unknown"

    return-object p0

    .line 651
    :cond_b
    const-string p0, "link-local"

    return-object p0

    .line 649
    :cond_e
    const-string p0, "slaac"

    return-object p0

    .line 647
    :cond_11
    const-string p0, "disabled"

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 709
    instance-of v0, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 710
    :cond_6
    check-cast p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;

    .line 711
    iget-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    iget-boolean v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    if-ne v0, v2, :cond_a2

    iget-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    iget-boolean v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    if-ne v0, v2, :cond_a2

    iget-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    iget-boolean v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    if-ne v0, v2, :cond_a2

    iget-boolean v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    iget-boolean v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    if-ne v0, v2, :cond_a2

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    iget v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    if-ne v0, v2, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mInitialConfig:Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mInitialConfig:Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

    .line 716
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    .line 717
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mApfCapabilities:Landroid/net/apf/ApfCapabilities;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mApfCapabilities:Landroid/net/apf/ApfCapabilities;

    .line 718
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    iget v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    if-ne v0, v2, :cond_a2

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    iget v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    if-ne v0, v2, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    .line 721
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    .line 722
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    .line 723
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

    .line 724
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    iget-object v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    .line 725
    invoke-static {v0, v2}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->dhcpOptionListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    iget v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    if-ne v0, v2, :cond_a2

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    iget v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    if-ne v0, v2, :cond_a2

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mCreatorUid:I

    iget v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mCreatorUid:I

    if-ne v0, v2, :cond_a2

    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    iget v2, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    if-ne v0, v2, :cond_a2

    iget p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    iget p1, p1, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    if-ne p0, p1, :cond_a2

    const/4 p0, 0x1

    return p0

    :cond_a2
    return v1
.end method

.method public toStableParcelable()Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;
    .registers 6

    .line 559
    new-instance v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;-><init>()V

    .line 560
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_d

    move v4, v3

    goto :goto_e

    :cond_d
    move v4, v2

    :goto_e
    iput-boolean v4, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->enableIPv4:Z

    .line 561
    iput v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->ipv4ProvisioningMode:I

    .line 562
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    if-eqz v1, :cond_17

    move v2, v3

    :cond_17
    iput-boolean v2, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->enableIPv6:Z

    .line 563
    iput v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->ipv6ProvisioningMode:I

    .line 564
    iget-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    iput-boolean v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->uniqueEui64AddressesOnly:Z

    .line 565
    iget-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    iput-boolean v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->enablePreconnection:Z

    .line 566
    iget-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    iput-boolean v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->usingMultinetworkPolicyTracker:Z

    .line 567
    iget-boolean v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    iput-boolean v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->usingIpReachabilityMonitor:Z

    .line 568
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    iput v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->requestedPreDhcpActionMs:I

    .line 569
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mInitialConfig:Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

    const/4 v2, 0x0

    if-nez v1, :cond_36

    move-object v1, v2

    goto :goto_3a

    :cond_36
    invoke-virtual {v1}, Lcom/android/wifi/x/android/net/shared/InitialConfiguration;->toStableParcelable()Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;

    move-result-object v1

    :goto_3a
    iput-object v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->initialConfig:Lcom/android/wifi/x/android/net/InitialConfigurationParcelable;

    .line 570
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    if-nez v1, :cond_42

    move-object v1, v2

    goto :goto_49

    .line 572
    :cond_42
    new-instance v1, Landroid/net/StaticIpConfiguration;

    iget-object v3, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    invoke-direct {v1, v3}, Landroid/net/StaticIpConfiguration;-><init>(Landroid/net/StaticIpConfiguration;)V

    :goto_49
    iput-object v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->staticIpConfig:Landroid/net/StaticIpConfiguration;

    .line 573
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mApfCapabilities:Landroid/net/apf/ApfCapabilities;

    iput-object v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->apfCapabilities:Landroid/net/apf/ApfCapabilities;

    .line 574
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    iput v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->provisioningTimeoutMs:I

    .line 575
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    iput v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->ipv6AddrGenMode:I

    .line 576
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    iput-object v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->network:Landroid/net/Network;

    .line 577
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->displayName:Ljava/lang/String;

    .line 578
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mCreatorUid:I

    iput v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->creatorUid:I

    .line 579
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    if-nez v1, :cond_69

    move-object v1, v2

    goto :goto_6d

    :cond_69
    invoke-virtual {v1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;->toStableParcelable()Lcom/android/wifi/x/android/net/ScanResultInfoParcelable;

    move-result-object v1

    :goto_6d
    iput-object v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->scanResultInfo:Lcom/android/wifi/x/android/net/ScanResultInfoParcelable;

    .line 580
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

    if-nez v1, :cond_75

    move-object v1, v2

    goto :goto_79

    :cond_75
    invoke-virtual {v1}, Lcom/android/wifi/x/android/net/shared/Layer2Information;->toStableParcelable()Lcom/android/wifi/x/android/net/Layer2InformationParcelable;

    move-result-object v1

    :goto_79
    iput-object v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->layer2Info:Lcom/android/wifi/x/android/net/Layer2InformationParcelable;

    .line 581
    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    if-nez v1, :cond_80

    goto :goto_87

    :cond_80
    new-instance v2, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_87
    iput-object v2, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->options:Ljava/util/List;

    .line 582
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    iput v1, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->hostnameSetting:I

    .line 583
    iget p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    iput p0, v0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->transportType:I

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 659
    iget v0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    invoke-static {v0}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->ipv4ProvisioningModeToString(I)Ljava/lang/String;

    move-result-object v0

    .line 660
    iget v1, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    invoke-static {v1}, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->ipv6ProvisioningModeToString(I)Ljava/lang/String;

    move-result-object v1

    .line 661
    new-instance v2, Ljava/util/StringJoiner;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "{"

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "}"

    const-string v5, ", "

    invoke-direct {v2, v5, v3, v4}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mUniqueEui64AddressesOnly: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUniqueEui64AddressesOnly:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 662
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mEnablePreconnection: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mEnablePreconnection:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 663
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mUsingMultinetworkPolicyTracker: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingMultinetworkPolicyTracker:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 664
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mUsingIpReachabilityMonitor: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mUsingIpReachabilityMonitor:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 665
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mRequestedPreDhcpActionMs: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mRequestedPreDhcpActionMs:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 666
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mInitialConfig: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mInitialConfig:Lcom/android/wifi/x/android/net/shared/InitialConfiguration;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 667
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mStaticIpConfig: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 668
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mApfCapabilities: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mApfCapabilities:Landroid/net/apf/ApfCapabilities;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 669
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mProvisioningTimeoutMs: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 670
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mIPv6AddrGenMode: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 671
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mNetwork: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mNetwork:Landroid/net/Network;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 672
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mDisplayName: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDisplayName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 673
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mCreatorUid:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mCreatorUid:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 674
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mScanResultInfo: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mScanResultInfo:Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration$ScanResultInfo;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 675
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mLayer2Info: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mLayer2Info:Lcom/android/wifi/x/android/net/shared/Layer2Information;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 676
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mDhcpOptions: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mDhcpOptions:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 677
    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mIPv4ProvisioningMode: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 678
    invoke-virtual {v2, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mIPv6ProvisioningMode: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 679
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mHostnameSetting: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mHostnameSetting:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 680
    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mTransport: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/wifi/x/android/net/shared/ProvisioningConfiguration;->mTransportType:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 681
    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    move-result-object p0

    .line 682
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
