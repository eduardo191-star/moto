.class Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination$1;
.super Ljava/lang/Object;
.source "WifiRadioCombination.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;
    .registers 2

    .line 20
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;-><init>()V

    .line 21
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 17
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;
    .registers 2

    .line 26
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 17
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/WifiRadioCombination;

    move-result-object p0

    return-object p0
.end method
