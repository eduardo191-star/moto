.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;
.super Ljava/lang/Object;
.source "IHostapd.java"

# interfaces
.implements Landroid/os/IHwInterface;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 21
    :cond_4
    const-string v1, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 23
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    if-eqz v3, :cond_13

    .line 24
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    return-object v2

    .line 27
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 30
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->interfaceChain()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_21
    if-ge v4, v3, :cond_32

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    .line 31
    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_2f} :catch_32

    if-eqz v5, :cond_21

    return-object v2

    :catch_32
    :cond_32
    return-object v0
.end method

.method public static getService()Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;
    .registers 1

    .line 87
    const-string v0, "default"

    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->getService(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    move-result-object v0

    return-object v0
.end method

.method public static getService(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;
    .registers 2

    .line 77
    const-string v0, "android.hardware.wifi.hostapd@1.0::IHostapd"

    invoke-static {v0, p0}, Landroid/os/HwBinder;->getService(Ljava/lang/String;Ljava/lang/String;)Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract addAccessPoint(Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/IHostapd$NetworkParams;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
.end method

.method public abstract removeAccessPoint(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_0/HostapdStatus;
.end method

.method public abstract terminate()V
.end method
