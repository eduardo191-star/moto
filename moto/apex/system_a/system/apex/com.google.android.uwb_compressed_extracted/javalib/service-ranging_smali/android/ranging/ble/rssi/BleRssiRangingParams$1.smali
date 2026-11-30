.class Landroid/ranging/ble/rssi/BleRssiRangingParams$1;
.super Ljava/lang/Object;
.source "BleRssiRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/rssi/BleRssiRangingParams;
    .registers 3

    .line 70
    new-instance p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/ble/rssi/BleRssiRangingParams;-><init>(Landroid/os/Parcel;Landroid/ranging/ble/rssi/BleRssiRangingParams-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 67
    invoke-virtual {p0, p1}, Landroid/ranging/ble/rssi/BleRssiRangingParams$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/ble/rssi/BleRssiRangingParams;
    .registers 2

    .line 75
    new-array p0, p1, [Landroid/ranging/ble/rssi/BleRssiRangingParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 67
    invoke-virtual {p0, p1}, Landroid/ranging/ble/rssi/BleRssiRangingParams$1;->newArray(I)[Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object p0

    return-object p0
.end method
