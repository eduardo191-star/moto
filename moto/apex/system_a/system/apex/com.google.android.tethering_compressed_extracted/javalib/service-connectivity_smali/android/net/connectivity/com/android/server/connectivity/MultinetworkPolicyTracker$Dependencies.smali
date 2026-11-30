.class public Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker$Dependencies;
.super Ljava/lang/Object;
.source "MultinetworkPolicyTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected addOnDevicePropertiesChangedListener(Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V
    .registers 3

    .line 163
    const-string p0, "connectivity"

    invoke-static {p0, p1, p2}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    return-void
.end method

.method protected getAvoidBadWifi(Landroid/content/Context;I)Z
    .registers 3

    .line 180
    invoke-static {p1, p2}, Landroid/net/ConnectivitySettingsManager;->getNetworkAvoidBadWifi(Landroid/content/Context;I)Z

    move-result p0

    return p0
.end method

.method protected getAvoidBadWifiFromCarrierConfigFeature()Z
    .registers 1

    .line 176
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/Flags;->avoidBadWifiFromCarrierConfig()Z

    move-result p0

    return p0
.end method

.method protected getConfigActivelyPreferBadWifi()I
    .registers 3

    .line 154
    const-string p0, "actively_prefer_bad_wifi"

    const/4 v0, 0x0

    const-string v1, "connectivity"

    invoke-static {v1, p0, v0}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method protected getResourcesForActiveSubId(Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;I)Landroid/content/res/Resources;
    .registers 3

    .line 172
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->getResourcesContext()Landroid/content/Context;

    move-result-object p0

    .line 171
    invoke-static {p0, p2}, Landroid/telephony/SubscriptionManager;->getResourcesForSubId(Landroid/content/Context;I)Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method
