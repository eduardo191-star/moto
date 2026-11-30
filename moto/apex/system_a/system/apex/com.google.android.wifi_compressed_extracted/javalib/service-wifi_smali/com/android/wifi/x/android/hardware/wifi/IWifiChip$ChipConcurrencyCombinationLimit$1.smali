.class Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit$1;
.super Ljava/lang/Object;
.source "IWifiChip.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3989
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;
    .registers 2

    .line 3992
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;-><init>()V

    .line 3993
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 3989
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;
    .registers 2

    .line 3998
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 3989
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/IWifiChip$ChipConcurrencyCombinationLimit;

    move-result-object p0

    return-object p0
.end method
