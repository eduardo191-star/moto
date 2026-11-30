.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress$1;
.super Ljava/lang/Object;
.source "MacAddress.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;
    .registers 2

    .line 25
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;-><init>()V

    .line 26
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 22
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;
    .registers 2

    .line 31
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 22
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/MacAddress;

    move-result-object p0

    return-object p0
.end method
