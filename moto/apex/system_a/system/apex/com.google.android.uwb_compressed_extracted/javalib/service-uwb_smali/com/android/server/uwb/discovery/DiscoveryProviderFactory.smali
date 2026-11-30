.class public abstract Lcom/android/server/uwb/discovery/DiscoveryProviderFactory;
.super Ljava/lang/Object;
.source "DiscoveryProviderFactory.java"


# direct methods
.method public static createAdvertiser(Landroid/content/AttributionSource;Landroid/content/Context;Ljava/util/concurrent/Executor;Lcom/android/server/uwb/discovery/info/DiscoveryInfo;Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;)Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider;
    .registers 11

    .line 82
    sget-object v0, Lcom/android/server/uwb/discovery/DiscoveryProviderFactory$1;->$SwitchMap$com$android$server$uwb$discovery$info$DiscoveryInfo$TransportType:[I

    iget-object v1, p3, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;->transportType:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_f

    const/4 p0, 0x0

    return-object p0

    .line 84
    :cond_f
    new-instance v0, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;

    iget-object p3, p3, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;->advertiseInfo:Ljava/util/Optional;

    .line 88
    invoke-virtual {p3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p3

    move-object v4, p3

    check-cast v4, Lcom/android/server/uwb/discovery/info/AdvertiseInfo;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/uwb/discovery/ble/BleDiscoveryAdvertiseProvider;-><init>(Landroid/content/AttributionSource;Landroid/content/Context;Ljava/util/concurrent/Executor;Lcom/android/server/uwb/discovery/info/AdvertiseInfo;Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;)V

    return-object v0
.end method
