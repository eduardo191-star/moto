.class interface abstract Lcom/android/server/wifi/IHostapdHal;
.super Ljava/lang/Object;
.source "IHostapdHal.java"


# virtual methods
.method public abstract addAccessPoint(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZZLjava/util/List;Ljava/lang/Runnable;)Z
.end method

.method public abstract deregisterDeathHandler()Z
.end method

.method public abstract dump(Ljava/io/PrintWriter;)V
.end method

.method public abstract enableVerboseLogging(ZZ)V
.end method

.method public abstract forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z
.end method

.method public abstract initialize()Z
.end method

.method public abstract isApInfoCallbackSupported()Z
.end method

.method public abstract isInitializationComplete()Z
.end method

.method public abstract isInitializationStarted()Z
.end method

.method public abstract registerApCallback(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)Z
.end method

.method public abstract registerDeathHandler(Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;)Z
.end method

.method public abstract removeAccessPoint(Ljava/lang/String;)Z
.end method

.method public removeLinkFromMultipleLinkBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    return-void
.end method

.method public abstract startDaemon()Z
.end method

.method public abstract terminate()V
.end method
