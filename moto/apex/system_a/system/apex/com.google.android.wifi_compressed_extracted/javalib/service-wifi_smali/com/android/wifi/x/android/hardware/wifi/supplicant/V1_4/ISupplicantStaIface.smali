.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;
.super Ljava/lang/Object;
.source "ISupplicantStaIface.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;


# direct methods
.method public static asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 22
    :cond_4
    const-string v1, "android.hardware.wifi.supplicant@1.4::ISupplicantStaIface"

    invoke-interface {p0, v1}, Landroid/os/IHwBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IHwInterface;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 24
    instance-of v3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    if-eqz v3, :cond_13

    .line 25
    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    return-object v2

    .line 28
    :cond_13
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$Proxy;

    invoke-direct {v2, p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$Proxy;-><init>(Landroid/os/IHwBinder;)V

    .line 31
    :try_start_18
    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->interfaceChain()Ljava/util/ArrayList;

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
.method public abstract generateDppBootstrapInfoForResponder([BLjava/lang/String;ILcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$generateDppBootstrapInfoForResponderCallback;)V
.end method

.method public abstract getConnectionCapabilities_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$getConnectionCapabilities_1_4Callback;)V
.end method

.method public abstract getWpaDriverCapabilities_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$getWpaDriverCapabilities_1_4Callback;)V
.end method

.method public abstract initiateVenueUrlAnqpQuery([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;
.end method

.method public abstract interfaceChain()Ljava/util/ArrayList;
.end method

.method public abstract registerCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;
.end method

.method public abstract startDppEnrolleeResponder(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;
.end method

.method public abstract stopDppResponder(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;
.end method
