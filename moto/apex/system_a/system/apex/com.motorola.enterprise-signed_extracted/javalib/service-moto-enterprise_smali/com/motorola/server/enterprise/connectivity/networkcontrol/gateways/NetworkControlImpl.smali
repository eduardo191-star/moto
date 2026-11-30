.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;
.super Ljava/lang/Object;
.source "NetworkControlImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method private disallowWifiChange(Z)V
    .registers 4

    .line 72
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    .line 74
    :try_start_4
    const-string v0, "no_change_wifi_state"

    const-string v1, "network_control"

    invoke-virtual {p0, v0, p1, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_b} :catch_c

    goto :goto_14

    :catch_c
    move-exception p0

    .line 78
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Network Control:Wi-Fi - Error setting Wi-Fi change restriction"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_14
    return-void
.end method


# virtual methods
.method public disableWifiChange()V
    .registers 2

    const/4 v0, 0x1

    .line 67
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;->disallowWifiChange(Z)V

    return-void
.end method

.method public enableWifiChange()V
    .registers 2

    const/4 v0, 0x0

    .line 62
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;->disallowWifiChange(Z)V

    return-void
.end method

.method public isMobileDataEnabled()Z
    .registers 2

    .line 96
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;->mContext:Landroid/content/Context;

    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 97
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->isDataEnabled()Z

    move-result p0

    return p0
.end method

.method public isWifiEnabled()Z
    .registers 5

    .line 30
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 34
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;->mContext:Landroid/content/Context;

    const-string v2, "wifi"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 35
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result p0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_12} :catch_18
    .catchall {:try_start_4 .. :try_end_12} :catchall_16

    .line 39
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_24

    :catchall_16
    move-exception p0

    goto :goto_25

    :catch_18
    move-exception p0

    .line 37
    :try_start_19
    sget-object v2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Network Control:Wi-Fi - Error getting Wi-Fi state"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_16

    .line 39
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    :goto_24
    return p0

    :goto_25
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 40
    throw p0
.end method

.method public resetWifiChange()V
    .registers 3

    .line 85
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    .line 87
    :try_start_4
    const-string v0, "no_change_wifi_state"

    invoke-virtual {p0, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_a

    goto :goto_12

    :catch_a
    move-exception p0

    .line 90
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Network Control:Wi-Fi - Error resetting Wi-Fi change restriction"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_12
    return-void
.end method

.method public setMobileDataState(Z)V
    .registers 5

    .line 102
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 105
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;->mContext:Landroid/content/Context;

    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_18

    .line 107
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->enableDataConnectivity()Z

    goto :goto_1b

    :catchall_14
    move-exception p0

    goto :goto_27

    :catch_16
    move-exception p0

    goto :goto_1f

    .line 109
    :cond_18
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->disableDataConnectivity()Z
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1b} :catch_16
    .catchall {:try_start_4 .. :try_end_1b} :catchall_14

    .line 115
    :goto_1b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 112
    :goto_1f
    :try_start_1f
    new-instance p1, Ljava/lang/Exception;

    const-string v2, "Network Control:Mobile Data - Error changing Mobile Data statein TelephonyManager."

    invoke-direct {p1, v2, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_27
    .catchall {:try_start_1f .. :try_end_27} :catchall_14

    .line 115
    :goto_27
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 116
    throw p0
.end method

.method public setWifiState(Z)V
    .registers 5

    .line 47
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 50
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;->mContext:Landroid/content/Context;

    const-string v2, "wifi"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 51
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_11} :catch_17
    .catchall {:try_start_4 .. :try_end_11} :catchall_15

    .line 56
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_15
    move-exception p0

    goto :goto_20

    :catch_17
    move-exception p0

    .line 53
    :try_start_18
    new-instance p1, Ljava/lang/Exception;

    const-string v2, "Network Control:Wi-Fi - Error changing Wi-Fi state in WifiManager."

    invoke-direct {p1, v2, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_15

    .line 56
    :goto_20
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 57
    throw p0
.end method
