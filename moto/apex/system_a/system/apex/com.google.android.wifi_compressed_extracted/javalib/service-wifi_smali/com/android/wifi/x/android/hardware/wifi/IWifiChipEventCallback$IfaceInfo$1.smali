.class Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo$1;
.super Ljava/lang/Object;
.source "IWifiChipEventCallback.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 580
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;
    .registers 2

    .line 583
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;-><init>()V

    .line 584
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 580
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;
    .registers 2

    .line 589
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 580
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChipEventCallback$IfaceInfo;

    move-result-object p0

    return-object p0
.end method
