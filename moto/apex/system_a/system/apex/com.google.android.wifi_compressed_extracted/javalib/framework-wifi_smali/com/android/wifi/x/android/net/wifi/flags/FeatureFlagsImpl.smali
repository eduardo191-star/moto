.class public final Lcom/android/wifi/x/android/net/wifi/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/wifi/x/android/net/wifi/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist deprecateWificond()Z
    .registers 2

    .line 9
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getDeviceCrossAkmRoamingSupport()Z
    .registers 2

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist hotspotNetworkConnectingStateForDetailsPage()Z
    .registers 2

    .line 21
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist hotspotNetworkUnknownStatusResetsConnectingState()Z
    .registers 2

    .line 27
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist legacyKeystoreToWifiBlobstoreMigrationReadOnly()Z
    .registers 2

    .line 33
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist networkProviderBatteryChargingStatus()Z
    .registers 2

    .line 39
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist usd()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist wifiKeystoreRemoveAllApi()Z
    .registers 2

    .line 51
    const/4 v0, 0x1

    return v0
.end method
