.class public Lcom/android/server/wifi/ConnectHelper;
.super Ljava/lang/Object;
.source "ConnectHelper.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiConfigManager;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/server/wifi/ConnectHelper;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 40
    iput-object p2, p0, Lcom/android/server/wifi/ConnectHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    return-void
.end method


# virtual methods
.method public connectToNetwork(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 65
    invoke-virtual {p2}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v0

    .line 66
    iget-object v1, p0, Lcom/android/server/wifi/ConnectHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    if-nez v1, :cond_24

    .line 67
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "connectToNetwork Invalid network Id="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiConnectHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 68
    invoke-virtual {p3, p0}, Lcom/android/server/wifi/util/ActionListenerWrapper;->sendFailure(I)V

    return-void

    .line 71
    :cond_24
    iget-object p0, p0, Lcom/android/server/wifi/ConnectHelper;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    const-string v1, "ATTRIBUTION_TAG_DISALLOW_CONNECT_CHOICE"

    .line 72
    invoke-virtual {v1, p6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 71
    invoke-virtual {p0, v0, p4, p5, v1}, Lcom/android/server/wifi/WifiConfigManager;->updateBeforeConnect(IILjava/lang/String;Z)V

    .line 73
    invoke-interface/range {p1 .. p6}, Lcom/android/server/wifi/ClientMode;->connectNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public connectToNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 51
    iget-object v0, p0, Lcom/android/server/wifi/ConnectHelper;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 52
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v2

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    .line 51
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wifi/ConnectHelper;->connectToNetwork(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
