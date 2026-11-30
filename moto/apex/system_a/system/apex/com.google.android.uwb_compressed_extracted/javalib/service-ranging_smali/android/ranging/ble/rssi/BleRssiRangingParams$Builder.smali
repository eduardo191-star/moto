.class public final Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;
.super Ljava/lang/Object;
.source "BleRssiRangingParams.java"


# instance fields
.field private mPeerBluetoothAddress:Ljava/lang/String;

.field private mRangingUpdateRate:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmPeerBluetoothAddress(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->mPeerBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingUpdateRate(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->mRangingUpdateRate:I

    return p0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 105
    iput v0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->mRangingUpdateRate:I

    .line 123
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    invoke-static {p1}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 128
    iput-object p1, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->mPeerBluetoothAddress:Ljava/lang/String;

    return-void

    .line 125
    :cond_12
    const-string p0, "Bluetooth address is not in 00:11:22:33:AA:BB format"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public build()Landroid/ranging/ble/rssi/BleRssiRangingParams;
    .registers 3

    .line 151
    new-instance v0, Landroid/ranging/ble/rssi/BleRssiRangingParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/ble/rssi/BleRssiRangingParams;-><init>(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;Landroid/ranging/ble/rssi/BleRssiRangingParams-IA;)V

    return-object v0
.end method

.method public setRangingUpdateRate(I)Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;
    .registers 2

    .line 140
    iput p1, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->mRangingUpdateRate:I

    return-object p0
.end method
