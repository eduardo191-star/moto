.class public final Landroid/net/connectivity/com/android/net/thread/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/net/thread/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist channelMaxPowersEnabled()Z
    .registers 2

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist configurationEnabled()Z
    .registers 2

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist dnssdRdpEnabled()Z
    .registers 2

    .line 21
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist epskcEnabled()Z
    .registers 2

    .line 27
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist setNat64ConfigurationEnabled()Z
    .registers 2

    .line 33
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist threadEnabled()Z
    .registers 2

    .line 39
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist threadMobileEnabled()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method
