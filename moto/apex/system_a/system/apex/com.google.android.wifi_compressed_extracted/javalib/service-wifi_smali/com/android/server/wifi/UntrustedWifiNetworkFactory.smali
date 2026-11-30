.class public Lcom/android/server/wifi/UntrustedWifiNetworkFactory;
.super Lcom/android/wifi/x/android/net/NetworkFactory;
.source "UntrustedWifiNetworkFactory.java"


# instance fields
.field private final mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

.field private mConnectionReqCount:I

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 6

    .line 47
    const-string v0, "UntrustedWifiNetworkFactory"

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    const/4 p1, 0x0

    .line 42
    iput p1, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mConnectionReqCount:I

    .line 48
    iput-object p4, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    .line 49
    iput-object p3, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    const p1, 0x7fffffff

    .line 50
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setScoreFilter(I)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 88
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 89
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "UntrustedWifiNetworkFactory: mConnectionReqCount "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mConnectionReqCount:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public hasConnectionRequests()Z
    .registers 1

    .line 96
    iget p0, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mConnectionReqCount:I

    if-lez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method protected needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 3

    const/16 v0, 0xe

    .line 66
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p1

    if-nez p1, :cond_15

    .line 67
    iget p1, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mConnectionReqCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mConnectionReqCount:I

    if-ne p1, v0, :cond_15

    .line 68
    iget-object p0, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setUntrustedConnectionAllowed(Z)V

    :cond_15
    return-void
.end method

.method protected releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 3

    const/16 v0, 0xe

    .line 75
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p1

    if-nez p1, :cond_20

    .line 76
    iget p1, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mConnectionReqCount:I

    if-nez p1, :cond_14

    .line 77
    const-string p0, "UntrustedWifiNetworkFactory"

    const-string p1, "No valid network request to release"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_14
    add-int/lit8 p1, p1, -0x1

    .line 80
    iput p1, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mConnectionReqCount:I

    if-nez p1, :cond_20

    .line 81
    iget-object p0, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->setUntrustedConnectionAllowed(Z)V

    :cond_20
    return-void
.end method

.method updateSubIdsInCapabilitiesFilter(Ljava/util/Set;)V
    .registers 4

    .line 56
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 57
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    iget-object v1, p0, Lcom/android/server/wifi/UntrustedWifiNetworkFactory;->mCapabilitiesFilter:Landroid/net/NetworkCapabilities;

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 59
    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities$Builder;->setSubscriptionIds(Ljava/util/Set;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setCapabilityFilter(Landroid/net/NetworkCapabilities;)V

    :cond_18
    return-void
.end method
