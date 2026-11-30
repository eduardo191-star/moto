.class public Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;
.super Ljava/lang/Object;
.source "WifiNetworkSelector.java"


# instance fields
.field public final connected:Z

.field public final disconnected:Z

.field public final ifaceName:Ljava/lang/String;

.field public final ipProvisioningTimedOut:Z

.field public final role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

.field public final wifiInfo:Landroid/net/wifi/WifiInfo;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 3

    .line 958
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 959
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    .line 960
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    .line 961
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->isDisconnected()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->disconnected:Z

    .line 962
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->isIpProvisioningTimedOut()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ipProvisioningTimedOut:Z

    .line 963
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 964
    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;ZZLandroid/net/wifi/WifiInfo;ZLcom/android/server/wifi/ActiveModeManager$ClientRole;)V
    .registers 7

    .line 979
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 980
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    .line 981
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    .line 982
    iput-boolean p3, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->disconnected:Z

    .line 983
    iput-object p4, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 984
    iput-boolean p5, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ipProvisioningTimedOut:Z

    .line 985
    iput-object p6, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 991
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 992
    :cond_a
    check-cast p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;

    .line 993
    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    if-ne v1, v3, :cond_4d

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->disconnected:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->disconnected:Z

    if-ne v1, v3, :cond_4d

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne v1, v3, :cond_4d

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 998
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 999
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p0

    iget-object p1, p1, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    return v0

    :cond_4d
    return v2
.end method

.method public hashCode()I
    .registers 7

    .line 1004
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->disconnected:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    .line 1005
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p0

    .line 1004
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1010
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClientModeManagerState: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->ifaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", role:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", connection state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1013
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->connected:Z

    if-eqz v1, :cond_22

    const-string v1, " connected"

    goto :goto_2b

    :cond_22
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->disconnected:Z

    if-eqz v1, :cond_29

    const-string v1, " disconnected"

    goto :goto_2b

    :cond_29
    const-string v1, "unknown"

    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", WifiInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSelector$ClientModeManagerState;->wifiInfo:Landroid/net/wifi/WifiInfo;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
