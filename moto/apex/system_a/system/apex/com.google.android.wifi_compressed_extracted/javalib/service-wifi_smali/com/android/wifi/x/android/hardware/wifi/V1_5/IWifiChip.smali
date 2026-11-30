.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 21
    :cond_4
    const-string v1, "android.hardware.wifi@1.5::IWifiChip"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 23
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    if-eqz v3, :cond_13

    .line 24
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    return-object v2

    .line 27
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 30
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->interfaceChain()Ljava/util/ArrayList;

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

.method public static castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_4
    invoke-interface {p0}, Landroid/os/IHwInterface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract createBridgedApIface(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$createBridgedApIfaceCallback;)V
.end method

.method public abstract getCapabilities_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getCapabilities_1_5Callback;)V
.end method

.method public abstract getUsableChannels(IIILcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getUsableChannelsCallback;)V
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract setCoexUnsafeChannels(Ljava/util/ArrayList;I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract setCountryCode([B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract setMultiStaPrimaryConnection(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract setMultiStaUseCase(B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract triggerSubsystemRestart()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method
