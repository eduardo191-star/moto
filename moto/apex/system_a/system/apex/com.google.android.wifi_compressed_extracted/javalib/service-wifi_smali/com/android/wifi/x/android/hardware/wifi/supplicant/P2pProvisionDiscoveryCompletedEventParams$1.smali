.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams$1;
.super Ljava/lang/Object;
.source "P2pProvisionDiscoveryCompletedEventParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;
    .registers 2

    .line 61
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;-><init>()V

    .line 62
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 58
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;
    .registers 2

    .line 67
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 58
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;

    move-result-object p0

    return-object p0
.end method
