.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;
.super Ljava/lang/Object;
.source "ISupplicantStaIface.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 22
    :cond_4
    const-string v1, "android.hardware.wifi.supplicant@1.0::ISupplicantStaIface"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 24
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    if-eqz v3, :cond_13

    .line 25
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    return-object v2

    .line 28
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 31
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->interfaceChain()Ljava/util/ArrayList;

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


# virtual methods
.method public abstract addRxFilter(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract disconnect()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract enableAutoReconnect(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract getMacAddress(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface$getMacAddressCallback;)V
.end method

.method public abstract initiateAnqpQuery([BLjava/util/ArrayList;Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract initiateHs20IconQuery([BLjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract initiateTdlsDiscover([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract initiateTdlsSetup([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract initiateTdlsTeardown([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract reassociate()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract reconnect()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract removeRxFilter(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setBtCoexistenceMode(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setBtCoexistenceScanModeEnabled(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setCountryCode([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setExternalSim(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setPowerSave(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract setSuspendModeEnabled(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract startRxFilter()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method

.method public abstract stopRxFilter()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;
.end method
