.class public Lcom/android/server/wifi/OemWifiNetworkFactory;
.super Lcom/android/wifi/x/android/net/NetworkFactory;
.source "OemWifiNetworkFactory.java"


# instance fields
.field private mOemPaidConnectionReqCount:I

.field private mOemPrivateConnectionReqCount:I

.field private final mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 6

    .line 43
    const-string v0, "OemPaidWifiNetworkFactory"

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    const/4 p1, 0x0

    .line 38
    iput p1, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPaidConnectionReqCount:I

    .line 39
    iput p1, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPrivateConnectionReqCount:I

    .line 44
    iput-object p4, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    const p1, 0x7fffffff

    .line 46
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/NetworkFactory;->setScoreFilter(I)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 95
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/NetworkFactory;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 96
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "OemPaidWifiNetworkFactory: mOemPaidConnectionReqCount "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPaidConnectionReqCount:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 97
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "OemPaidWifiNetworkFactory: mOemPrivateConnectionReqCount "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPrivateConnectionReqCount:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public hasConnectionRequests()Z
    .registers 2

    .line 104
    iget v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPaidConnectionReqCount:I

    if-gtz v0, :cond_b

    iget p0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPrivateConnectionReqCount:I

    if-lez p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method protected needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 7

    const/16 v0, 0x16

    .line 51
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_22

    .line 52
    iget v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPaidConnectionReqCount:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPaidConnectionReqCount:I

    if-ne v0, v1, :cond_22

    .line 54
    iget-object v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v2, Landroid/os/WorkSource;

    .line 55
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v3

    .line 56
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 54
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->setOemPaidConnectionAllowed(ZLandroid/os/WorkSource;)V

    :cond_22
    const/16 v0, 0x1a

    .line 59
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 60
    iget v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPrivateConnectionReqCount:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPrivateConnectionReqCount:I

    if-ne v0, v1, :cond_43

    .line 62
    iget-object p0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v0, Landroid/os/WorkSource;

    .line 63
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v2

    .line 64
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Landroid/os/WorkSource;-><init>(ILjava/lang/String;)V

    .line 62
    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->setOemPrivateConnectionAllowed(ZLandroid/os/WorkSource;)V

    :cond_43
    return-void
.end method

.method protected releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 7

    const/16 v0, 0x16

    .line 71
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "No valid network request to release"

    const-string v4, "OemPaidWifiNetworkFactory"

    if-eqz v0, :cond_21

    .line 72
    iget v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPaidConnectionReqCount:I

    if-nez v0, :cond_16

    .line 73
    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_16
    add-int/lit8 v0, v0, -0x1

    .line 76
    iput v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPaidConnectionReqCount:I

    if-nez v0, :cond_21

    .line 78
    iget-object v0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->setOemPaidConnectionAllowed(ZLandroid/os/WorkSource;)V

    :cond_21
    const/16 v0, 0x1a

    .line 81
    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_3c

    .line 82
    iget p1, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPrivateConnectionReqCount:I

    if-nez p1, :cond_31

    .line 83
    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_31
    add-int/lit8 p1, p1, -0x1

    .line 86
    iput p1, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mOemPrivateConnectionReqCount:I

    if-nez p1, :cond_3c

    .line 88
    iget-object p0, p0, Lcom/android/server/wifi/OemWifiNetworkFactory;->mWifiConnectivityManager:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {p0, v2, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->setOemPrivateConnectionAllowed(ZLandroid/os/WorkSource;)V

    :cond_3c
    return-void
.end method
