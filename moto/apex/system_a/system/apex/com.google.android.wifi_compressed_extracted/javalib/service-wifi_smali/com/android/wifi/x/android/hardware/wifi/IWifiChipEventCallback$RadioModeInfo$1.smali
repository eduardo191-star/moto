.class Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo$1;
.super Ljava/lang/Object;
.source "IWifiChipEventCallback.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;
    .registers 2

    .line 658
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;-><init>()V

    .line 659
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 655
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;
    .registers 2

    .line 664
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 655
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$RadioModeInfo;

    move-result-object p0

    return-object p0
.end method
