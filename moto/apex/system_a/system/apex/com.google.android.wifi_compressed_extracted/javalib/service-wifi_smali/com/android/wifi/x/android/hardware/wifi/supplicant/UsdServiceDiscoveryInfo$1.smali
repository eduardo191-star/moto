.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo$1;
.super Ljava/lang/Object;
.source "UsdServiceDiscoveryInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;
    .registers 2

    .line 48
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;-><init>()V

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 45
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;
    .registers 2

    .line 54
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 45
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;

    move-result-object p0

    return-object p0
.end method
