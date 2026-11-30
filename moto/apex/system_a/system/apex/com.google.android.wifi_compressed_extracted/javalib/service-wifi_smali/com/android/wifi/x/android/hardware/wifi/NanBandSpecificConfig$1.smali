.class Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig$1;
.super Ljava/lang/Object;
.source "NanBandSpecificConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;
    .registers 2

    .line 54
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;-><init>()V

    .line 55
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 51
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;
    .registers 2

    .line 60
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 51
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanBandSpecificConfig;

    move-result-object p0

    return-object p0
.end method
