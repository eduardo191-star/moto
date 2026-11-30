.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig$1;
.super Ljava/lang/Object;
.source "UsdPublishConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;
    .registers 2

    .line 34
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;-><init>()V

    .line 35
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 31
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;
    .registers 2

    .line 40
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 31
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdPublishConfig;

    move-result-object p0

    return-object p0
.end method
