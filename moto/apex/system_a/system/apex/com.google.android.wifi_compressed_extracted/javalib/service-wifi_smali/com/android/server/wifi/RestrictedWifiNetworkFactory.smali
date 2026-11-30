.class public Lcom/android/server/wifi/RestrictedWifiNetworkFactory;
.super Lcom/android/wifi/x/android/net/NetworkFactory;
.source "RestrictedWifiNetworkFactory.java"


# instance fields
.field private final mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

.field private mRequestUids:Ljava/util/Set;

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 6

    .line 49
    const-string v0, "RestrictedWifiNetworkFactory"

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 44
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mRequestUids:Ljava/util/Set;

    .line 50
    iput-object p4, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 51
    iput-object p3, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    const p1, 0x7fffffff

    .line 52
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setScoreFilter(I)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 92
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 93
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "RestrictedWifiNetworkFactory: mConnectionReqCount "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mRequestUids:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public hasConnectionRequests()Z
    .registers 1

    .line 100
    iget-object p0, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mRequestUids:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    if-lez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method protected needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 4

    const/16 v0, 0xd

    .line 68
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_21

    .line 69
    iget-object v0, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mRequestUids:Ljava/util/Set;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 71
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result p1

    .line 70
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->addRestrictionConnectionAllowedUid(I)V

    :cond_21
    return-void
.end method

.method protected releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 4

    const/16 v0, 0xd

    .line 78
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_31

    .line 79
    iget-object v0, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mRequestUids:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_18

    .line 80
    const-string p0, "RestrictedWifiNetworkFactory"

    const-string p1, "No valid network request to release"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 83
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mRequestUids:Ljava/util/Set;

    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 84
    iget-object p0, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 85
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result p1

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->removeRestrictionConnectionAllowedUid(I)V

    :cond_31
    return-void
.end method

.method updateSubIdsInCapabilitiesFilter(Ljava/util/Set;)V
    .registers 4

    .line 58
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 59
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/RestrictedWifiNetworkFactory;->mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 61
    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities$Builder;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 62
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setCapabilityFilter(Landroid/net/NetworkCapabilities;)V

    :cond_18
    return-void
.end method
