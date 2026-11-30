.class public final Landroid/net/http/internal/com/android/net/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/net/http/internal/com/android/net/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist basicBackgroundRestrictionsEnabled()Z
    .registers 2

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist blockedReasonNetworkRestricted()Z
    .registers 2

    .line 15
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist blockedReasonOemDenyChains()Z
    .registers 2

    .line 21
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist carrierAwareAvoidBadWifi()Z
    .registers 2

    .line 27
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist ethernetDesktopConfig()Z
    .registers 2

    .line 33
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist ipsecTransformState()Z
    .registers 2

    .line 39
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist ipv6OverBle()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist mdnsAdvertisingImprovement()Z
    .registers 2

    .line 51
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist meteredNetworkFirewallChains()Z
    .registers 2

    .line 57
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist netCapabilityLocalNetwork()Z
    .registers 2

    .line 63
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist netCapabilityNotBandwidthConstrained()Z
    .registers 2

    .line 69
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist netstatsAddEntries()Z
    .registers 2

    .line 75
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist netstatsTransportType()Z
    .registers 2

    .line 81
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist nsdSubtypesSupportEnabled()Z
    .registers 2

    .line 87
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist qosFilterIpRangeMatching()Z
    .registers 2

    .line 93
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist registerNsdOffloadEngineApi()Z
    .registers 2

    .line 99
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist requestRestrictedWifi()Z
    .registers 2

    .line 105
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist restrictLocalNetwork()Z
    .registers 2

    .line 111
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist setDataSaverViaCm()Z
    .registers 2

    .line 117
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist supportIsUidNetworkingBlocked()Z
    .registers 2

    .line 123
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist supportTransportSatellite()Z
    .registers 2

    .line 129
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist tetheringActiveSessionsMetrics()Z
    .registers 2

    .line 135
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist tetheringRequestVirtual()Z
    .registers 2

    .line 141
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist tetheringWithSoftApConfig()Z
    .registers 2

    .line 147
    const/4 v0, 0x1

    return v0
.end method
