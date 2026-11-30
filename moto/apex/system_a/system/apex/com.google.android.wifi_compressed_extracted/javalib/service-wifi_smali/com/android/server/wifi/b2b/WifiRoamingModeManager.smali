.class public Lcom/android/server/wifi/b2b/WifiRoamingModeManager;
.super Ljava/lang/Object;
.source "WifiRoamingModeManager.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private final mWifiRoamingConfigStore:Lcom/android/server/wifi/WifiRoamingConfigStore;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiRoamingConfigStore;)V
    .registers 5

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mVerboseLoggingEnabled:Z

    .line 42
    iput-object p1, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 43
    iput-object p3, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiRoamingConfigStore:Lcom/android/server/wifi/WifiRoamingConfigStore;

    .line 44
    iput-object p2, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-void
.end method

.method private checkAndUpdatePolicy(Ljava/lang/String;)V
    .registers 5

    .line 52
    iget-object v0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_2d

    .line 54
    :cond_11
    iget-object p1, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_2d

    if-eqz p1, :cond_2d

    .line 56
    iget-boolean v1, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_2a

    .line 57
    const-string v1, "WifiRoamingModeManager"

    const-string v2, "Re-applying roaming policy as it updated"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    :cond_2a
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->applyWifiRoamingMode(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    :goto_2d
    return-void
.end method


# virtual methods
.method public applyWifiRoamingMode(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 106
    iget-object v0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiRoamingConfigStore:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/WifiRoamingConfigStore;->getRoamingMode(Ljava/lang/String;)I

    move-result v0

    .line 107
    iget-boolean v1, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mVerboseLoggingEnabled:Z

    const-string v2, "WifiRoamingModeManager"

    if-eqz v1, :cond_25

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Applying roaming policy for network "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " with value "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    :cond_25
    iget-object p2, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p2, p1, v0}, Lcom/android/server/wifi/WifiNative;->setRoamingMode(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_5a

    const/4 p0, 0x2

    if-eq p1, p0, :cond_54

    const/4 p0, 0x6

    if-eq p1, p0, :cond_4e

    const/4 p0, 0x7

    if-eq p1, p0, :cond_3c

    .line 130
    const-string p0, "Failed to set roaming mode due to unknown error."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 126
    :cond_3c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to set roaming mode due to invalid parameter "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 119
    :cond_4e
    const-string p0, "Failed to set roaming mode as WifiStaIfaceAidlImpl instance is not created."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 123
    :cond_54
    const-string p0, "Failed to set roaming mode as interface is invalid."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 114
    :cond_5a
    iget-boolean p0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_6f

    .line 115
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Roaming mode value successfully set to: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6f
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 145
    iget-object p0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiRoamingConfigStore:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiRoamingConfigStore;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 138
    iput-boolean p1, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getPerSsidRoamingModes(Z)Ljava/util/Map;
    .registers 2

    .line 95
    iget-object p0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiRoamingConfigStore:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiRoamingConfigStore;->getPerSsidRoamingModes(Z)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public removePerSsidRoamingMode(Landroid/net/wifi/WifiSsid;Z)V
    .registers 5

    .line 83
    iget-object v0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiRoamingConfigStore:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/android/server/wifi/WifiRoamingConfigStore;->removeRoamingMode(Ljava/lang/String;Z)V

    .line 84
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->checkAndUpdatePolicy(Ljava/lang/String;)V

    return-void
.end method

.method public setPerSsidRoamingMode(Landroid/net/wifi/WifiSsid;IZ)V
    .registers 6

    .line 72
    iget-object v0, p0, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->mWifiRoamingConfigStore:Lcom/android/server/wifi/WifiRoamingConfigStore;

    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2, p3}, Lcom/android/server/wifi/WifiRoamingConfigStore;->addRoamingMode(Ljava/lang/String;IZ)V

    .line 73
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/b2b/WifiRoamingModeManager;->checkAndUpdatePolicy(Ljava/lang/String;)V

    return-void
.end method
