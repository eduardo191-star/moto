.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;
.super Ljava/lang/Object;
.source "ISupplicantStaNetwork.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaNetwork;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 22
    :cond_4
    const-string v1, "android.hardware.wifi.supplicant@1.3::ISupplicantStaNetwork"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 24
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    if-eqz v3, :cond_13

    .line 25
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    return-object v2

    .line 28
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 31
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->interfaceChain()Ljava/util/ArrayList;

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

    .line 32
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

.method public static castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 46
    :cond_4
    invoke-interface {p0}, Landroid/os/IHwInterface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract getKeyMgmt_1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$getKeyMgmt_1_3Callback;)V
.end method

.method public abstract getOcsp(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$getOcspCallback;)V
.end method

.method public abstract getWapiCertSuite(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaNetwork$getWapiCertSuiteCallback;)V
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract setAuthAlg_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setEapErp(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setGroupCipher_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setKeyMgmt_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setOcsp(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setPairwiseCipher_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setPmkCache(Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setProto_1_3(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setWapiCertSuite(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method
