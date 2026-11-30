.class public abstract Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 584
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method checkCallbackPermission(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public notifyRegisterOnBlockedClientConnecting(Landroid/os/RemoteCallbackList;Landroid/net/wifi/WifiClient;I)V
    .registers 9

    .line 704
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_33

    .line 707
    :try_start_7
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->checkCallbackPermission(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_30

    .line 710
    :cond_12
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ISoftApCallback;

    invoke-interface {v2, p2, p3}, Landroid/net/wifi/ISoftApCallback;->onBlockedClientConnecting(Landroid/net/wifi/WifiClient;I)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_1b} :catch_1c

    goto :goto_30

    :catch_1c
    move-exception v2

    .line 712
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onBlockedClientConnecting: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 715
    :cond_33
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method public notifyRegisterOnCapabilityChanged(Landroid/os/RemoteCallbackList;Landroid/net/wifi/SoftApCapability;)V
    .registers 8

    .line 679
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_33

    .line 682
    :try_start_7
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->checkCallbackPermission(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_30

    .line 685
    :cond_12
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ISoftApCallback;

    invoke-interface {v2, p2}, Landroid/net/wifi/ISoftApCallback;->onCapabilityChanged(Landroid/net/wifi/SoftApCapability;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_1b} :catch_1c

    goto :goto_30

    :catch_1c
    move-exception v2

    .line 687
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCapabilityChanged: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 690
    :cond_33
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method public notifyRegisterOnClientsDisconnected(Landroid/os/RemoteCallbackList;Landroid/net/wifi/SoftApInfo;Ljava/util/List;)V
    .registers 9

    .line 728
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_38

    .line 731
    :try_start_7
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->checkCallbackPermission(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_35

    .line 734
    :cond_12
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ISoftApCallback;

    new-instance v3, Landroid/net/wifi/SoftApInfo;

    invoke-direct {v3, p2}, Landroid/net/wifi/SoftApInfo;-><init>(Landroid/net/wifi/SoftApInfo;)V

    invoke-interface {v2, v3, p3}, Landroid/net/wifi/ISoftApCallback;->onClientsDisconnected(Landroid/net/wifi/SoftApInfo;Ljava/util/List;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_20} :catch_21

    goto :goto_35

    :catch_21
    move-exception v2

    .line 737
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onClientsDisconnected: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 740
    :cond_38
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method public notifyRegisterOnConnectedClientsOrInfoChanged(Landroid/os/RemoteCallbackList;Ljava/util/Map;Ljava/util/Map;Z)V
    .registers 11

    .line 655
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_3c

    .line 658
    :try_start_8
    invoke-virtual {p1, v2}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->checkCallbackPermission(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    goto :goto_39

    .line 661
    :cond_13
    invoke-virtual {p1, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ISoftApCallback;

    .line 662
    invoke-static {p2}, Lcom/android/server/wifi/util/ApConfigUtil;->deepCopyForSoftApInfoMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    .line 663
    invoke-static {p3}, Lcom/android/server/wifi/util/ApConfigUtil;->deepCopyForWifiClientListMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    .line 661
    invoke-interface {v3, v4, v5, p4, v1}, Landroid/net/wifi/ISoftApCallback;->onConnectedClientsOrInfoChanged(Ljava/util/Map;Ljava/util/Map;ZZ)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_24} :catch_25

    goto :goto_39

    :catch_25
    move-exception v3

    .line 666
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onConnectedClientsOrInfoChanged: remote exception -- "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiService"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 669
    :cond_3c
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method public notifyRegisterOnStateChanged(Landroid/os/RemoteCallbackList;Landroid/net/wifi/SoftApState;)V
    .registers 8

    .line 633
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_33

    .line 636
    :try_start_7
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->checkCallbackPermission(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_30

    .line 639
    :cond_12
    invoke-virtual {p1, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ISoftApCallback;

    invoke-interface {v2, p2}, Landroid/net/wifi/ISoftApCallback;->onStateChanged(Landroid/net/wifi/SoftApState;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_1b} :catch_1c

    goto :goto_30

    :catch_1c
    move-exception v2

    .line 641
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onStateChanged: remote exception -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 644
    :cond_33
    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method abstract onBlockedClientConnecting(Landroid/net/wifi/WifiClient;I)V
.end method

.method abstract onClientsDisconnected(Landroid/net/wifi/SoftApInfo;Ljava/util/List;)V
.end method

.method abstract onConnectedClientsOrInfoChanged(Ljava/util/Map;Ljava/util/Map;Z)V
.end method

.method abstract onStateChanged(Landroid/net/wifi/SoftApState;)V
.end method
