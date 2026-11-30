.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;
.super Ljava/lang/Object;
.source "IWifiNanIface.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 24
    :cond_4
    const-string v1, "android.hardware.wifi@1.0::IWifiNanIface"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 26
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    if-eqz v3, :cond_13

    .line 27
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;

    return-object v2

    .line 30
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 33
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;->interfaceChain()Ljava/util/ArrayList;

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

    .line 34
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


# virtual methods
.method public abstract configRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract createDataInterfaceRequest(SLjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract deleteDataInterfaceRequest(SLjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract disableRequest(S)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract enableRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract getCapabilitiesRequest(S)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract initiateDataPathRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanInitiateDataPathRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIfaceEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract respondToDataPathIndicationRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanRespondToDataPathIndicationRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract startPublishRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract startSubscribeRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract stopPublishRequest(SB)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract stopSubscribeRequest(SB)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract terminateDataPathRequest(SI)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method

.method public abstract transmitFollowupRequest(SLcom/android/wifi/x/android/hardware/wifi/V1_0/NanTransmitFollowupRequest;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;
.end method
