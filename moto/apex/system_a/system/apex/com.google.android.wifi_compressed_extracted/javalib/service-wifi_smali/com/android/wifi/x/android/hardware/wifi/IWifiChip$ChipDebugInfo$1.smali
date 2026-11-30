.class Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo$1;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;
    .registers 2

    .line 4138
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;-><init>()V

    .line 4139
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 4135
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;
    .registers 2

    .line 4144
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 4135
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipDebugInfo;

    move-result-object p0

    return-object p0
.end method
