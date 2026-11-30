.class public Landroid/net/connectivity/android/net/ip/IpClientManager;
.super Ljava/lang/Object;
.source "IpClientManager.java"


# instance fields
.field private final mIpClient:Landroid/net/connectivity/android/net/ip/IIpClient;

.field private final mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/android/net/ip/IIpClient;Ljava/lang/String;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Landroid/net/connectivity/android/net/ip/IpClientManager;->mIpClient:Landroid/net/connectivity/android/net/ip/IIpClient;

    .line 52
    iput-object p2, p0, Landroid/net/connectivity/android/net/ip/IpClientManager;->mTag:Ljava/lang/String;

    return-void
.end method

.method private log(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 60
    iget-object p0, p0, Landroid/net/connectivity/android/net/ip/IpClientManager;->mTag:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public setHttpProxy(Landroid/net/ProxyInfo;)Z
    .registers 5

    .line 189
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 191
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/android/net/ip/IpClientManager;->mIpClient:Landroid/net/connectivity/android/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/connectivity/android/net/ip/IIpClient;->setHttpProxy(Landroid/net/ProxyInfo;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_10
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 197
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_e
    move-exception p0

    goto :goto_1b

    :catch_10
    move-exception p1

    .line 194
    :try_start_11
    const-string v2, "Error setting IpClient proxy"

    invoke-direct {p0, v2, p1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_e

    .line 197
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_1b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 198
    throw p0
.end method

.method public setTcpBufferSizes(Ljava/lang/String;)Z
    .registers 5

    .line 170
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 172
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/android/net/ip/IpClientManager;->mIpClient:Landroid/net/connectivity/android/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/connectivity/android/net/ip/IIpClient;->setTcpBufferSizes(Ljava/lang/String;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_10
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 178
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_e
    move-exception p0

    goto :goto_1b

    :catch_10
    move-exception p1

    .line 175
    :try_start_11
    const-string v2, "Error setting IpClient TCP buffer sizes"

    invoke-direct {p0, v2, p1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_e

    .line 178
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_1b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 179
    throw p0
.end method

.method public shutdown()Z
    .registers 5

    .line 117
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 119
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/android/net/ip/IpClientManager;->mIpClient:Landroid/net/connectivity/android/net/ip/IIpClient;

    invoke-interface {v2}, Landroid/net/connectivity/android/net/ip/IIpClient;->shutdown()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_10
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 125
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_e
    move-exception p0

    goto :goto_1b

    :catch_10
    move-exception v2

    .line 122
    :try_start_11
    const-string v3, "Error shutting down IpClient"

    invoke-direct {p0, v3, v2}, Landroid/net/connectivity/android/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_e

    .line 125
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_1b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 126
    throw p0
.end method

.method public startProvisioning(Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;)Z
    .registers 5

    .line 133
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 135
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/android/net/ip/IpClientManager;->mIpClient:Landroid/net/connectivity/android/net/ip/IIpClient;

    invoke-virtual {p1}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->toStableParcelable()Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;

    move-result-object p1

    invoke-interface {v2, p1}, Landroid/net/connectivity/android/net/ip/IIpClient;->startProvisioning(Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_14
    .catchall {:try_start_4 .. :try_end_d} :catchall_12

    .line 141
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catchall_12
    move-exception p0

    goto :goto_1f

    :catch_14
    move-exception p1

    .line 138
    :try_start_15
    const-string v2, "Error starting IpClient provisioning"

    invoke-direct {p0, v2, p1}, Landroid/net/connectivity/android/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_12

    .line 141
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_1f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 142
    throw p0
.end method
