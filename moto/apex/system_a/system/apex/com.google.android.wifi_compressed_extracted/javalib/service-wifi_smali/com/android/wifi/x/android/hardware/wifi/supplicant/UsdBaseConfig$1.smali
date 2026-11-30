.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig$1;
.super Ljava/lang/Object;
.source "UsdBaseConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;
    .registers 2

    .line 98
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;-><init>()V

    .line 99
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 95
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;
    .registers 2

    .line 104
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 95
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdBaseConfig;

    move-result-object p0

    return-object p0
.end method
