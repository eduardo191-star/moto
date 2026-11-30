.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams$1;
.super Ljava/lang/Object;
.source "P2pProvisionDiscoveryParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;
    .registers 2

    .line 32
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;-><init>()V

    .line 33
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;
    .registers 2

    .line 38
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryParams;

    move-result-object p0

    return-object p0
.end method
