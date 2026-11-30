.class public Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;
.super Ljava/lang/Object;
.source "OsuNetworkConnection.java"


# instance fields
.field private mCallbacks:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

.field private mConnected:Z

.field private mConnectivityCallbacks:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;

.field private mConnectivityManager:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mNetwork:Landroid/net/Network;

.field private mNetworkId:I

.field private mVerboseLoggingEnabled:Z

.field private mWifiEnabled:Z

.field private mWifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallbacks(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mCallbacks:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetwork(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Landroid/net/Network;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkId(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiManager(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)Landroid/net/wifi/WifiManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmConnected(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNetwork(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Landroid/net/Network;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetwork:Landroid/net/Network;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiEnabled(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiEnabled:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x0

    .line 54
    iput-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetwork:Landroid/net/Network;

    .line 55
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnected:Z

    const/4 v1, -0x1

    .line 56
    iput v1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    .line 57
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiEnabled:Z

    .line 92
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public connect(Landroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 169
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnected:Z

    const-string v1, "PasspointOsuNetworkConnection"

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    .line 170
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_10

    .line 172
    const-string p0, "Connect called twice"

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    return v2

    .line 176
    :cond_11
    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiEnabled:Z

    const/4 v3, 0x0

    if-nez v0, :cond_1c

    .line 177
    const-string p0, "Wifi is not enabled"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 180
    :cond_1c
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 181
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 184
    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->noInternetAccessExpected:Z

    .line 187
    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->osu:Z

    .line 190
    iput-boolean v2, v0, Landroid/net/wifi/WifiConfiguration;->ephemeral:Z

    .line 191
    iput-object p3, v0, Landroid/net/wifi/WifiConfiguration;->providerFriendlyName:Ljava/lang/String;

    .line 193
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_39

    .line 194
    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_50

    :cond_39
    const/16 p1, 0xa

    .line 197
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    .line 198
    iget-object p1, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setDomainSuffixMatch(Ljava/lang/String;)V

    .line 199
    iget-object p1, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 p2, 0x7

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setEapMethod(I)V

    .line 200
    iget-object p1, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const-string p2, "/apex/com.android.wifi/etc/security/cacerts_wfa"

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiEnterpriseConfig;->setCaPath(Ljava/lang/String;)V

    .line 202
    :goto_50
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager;->addNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    if-gez p1, :cond_60

    .line 204
    const-string p0, "Unable to add network"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 212
    :cond_60
    new-instance p1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {p1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 213
    invoke-virtual {p1, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p1

    const/16 p2, 0xe

    .line 214
    invoke-virtual {p1, p2}, Landroid/net/NetworkRequest$Builder;->removeCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object p1

    .line 215
    invoke-virtual {p1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object p1

    .line 216
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object p3, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnectivityCallbacks:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;

    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mHandler:Landroid/os/Handler;

    const/16 v4, 0x2710

    invoke-virtual {p2, p1, p3, v0, v4}, Landroid/net/ConnectivityManager;->requestNetwork(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;I)V

    .line 220
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiManager:Landroid/net/wifi/WifiManager;

    iget p2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    invoke-virtual {p1, p2, v2}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    move-result p1

    if-nez p1, :cond_9f

    .line 221
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unable to enable network "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->disconnectIfNeeded()V

    return v3

    .line 226
    :cond_9f
    iget-boolean p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_b6

    .line 227
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Current network ID "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b6
    return v2
.end method

.method public disconnectIfNeeded()V
    .registers 3

    .line 135
    iget v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    if-gez v0, :cond_10

    .line 136
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_f

    .line 137
    const-string p0, "PasspointOsuNetworkConnection"

    const-string v0, "No connection to tear down"

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void

    .line 141
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnectivityCallbacks:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 142
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiManager:Landroid/net/wifi/WifiManager;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->removeNetwork(I)Z

    const/4 v0, -0x1

    .line 143
    iput v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetworkId:I

    const/4 v0, 0x0

    .line 144
    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mNetwork:Landroid/net/Network;

    const/4 v0, 0x0

    .line 145
    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnected:Z

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 238
    iput-boolean p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public init(Landroid/os/Handler;)V
    .registers 6

    .line 100
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 101
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 102
    new-instance v1, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$1;-><init>(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;)V

    .line 120
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mContext:Landroid/content/Context;

    const-string v3, "wifi"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    iput-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 121
    iget-object v2, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v3, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 122
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mWifiEnabled:Z

    .line 123
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mContext:Landroid/content/Context;

    const-string v1, "connectivity"

    .line 124
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 125
    new-instance v0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;

    invoke-direct {v0, p0, v3}, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;-><init>(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;Lcom/android/server/wifi/hotspot2/OsuNetworkConnection-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mConnectivityCallbacks:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$ConnectivityCallbacks;

    .line 126
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public setEventCallback(Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;)V
    .registers 2

    .line 154
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/OsuNetworkConnection;->mCallbacks:Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;

    return-void
.end method
