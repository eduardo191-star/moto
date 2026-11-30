.class Landroid/ranging/ble/rssi/BleRssiRangingCapabilities$1;
.super Ljava/lang/Object;
.source "BleRssiRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;
    .registers 2

    .line 47
    new-instance p0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    invoke-direct {p0, p1}, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 44
    invoke-virtual {p0, p1}, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;
    .registers 2

    .line 52
    new-array p0, p1, [Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 44
    invoke-virtual {p0, p1}, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities$1;->newArray(I)[Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    move-result-object p0

    return-object p0
.end method
