.class public abstract Lcom/android/server/uwb/discovery/TransportProviderFactory;
.super Ljava/lang/Object;
.source "TransportProviderFactory.java"


# direct methods
.method public static createServer(Landroid/content/AttributionSource;Landroid/content/Context;ILcom/android/server/uwb/discovery/info/DiscoveryInfo;Lcom/android/server/uwb/discovery/TransportServerProvider$TransportServerCallback;)Lcom/android/server/uwb/discovery/TransportServerProvider;
    .registers 6

    .line 50
    sget-object v0, Lcom/android/server/uwb/discovery/TransportProviderFactory$1;->$SwitchMap$com$android$server$uwb$discovery$info$DiscoveryInfo$TransportType:[I

    iget-object p3, p3, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;->transportType:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p3, v0, p3

    const/4 v0, 0x1

    if-eq p3, v0, :cond_f

    const/4 p0, 0x0

    return-object p0

    .line 52
    :cond_f
    new-instance p3, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;

    invoke-direct {p3, p0, p1, p2, p4}, Lcom/android/server/uwb/discovery/ble/GattTransportServerProvider;-><init>(Landroid/content/AttributionSource;Landroid/content/Context;ILcom/android/server/uwb/discovery/TransportServerProvider$TransportServerCallback;)V

    return-object p3
.end method
