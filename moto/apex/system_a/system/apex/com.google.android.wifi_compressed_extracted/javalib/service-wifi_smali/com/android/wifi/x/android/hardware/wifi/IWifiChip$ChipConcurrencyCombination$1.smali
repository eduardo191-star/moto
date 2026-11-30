.class Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination$1;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4064
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;
    .registers 2

    .line 4067
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;-><init>()V

    .line 4068
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 4064
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;
    .registers 2

    .line 4073
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 4064
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombination;

    move-result-object p0

    return-object p0
.end method
