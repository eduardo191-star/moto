.class public Lcom/android/server/ranging/blerssi/BleRssiConfig;
.super Ljava/lang/Object;
.source "BleRssiConfig.java"

# interfaces
.implements Lcom/android/server/ranging/session/ConfigurationManager$UnicastTechnologyConfig;


# static fields
.field public static final BLE_RSSI_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;


# instance fields
.field private final mDeviceRole:I

.field private final mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

.field private final mPeerDevice:Landroid/ranging/RangingDevice;

.field private final mRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

.field private final mSessionConfig:Landroid/ranging/SessionConfig;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/4 v0, 0x1

    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide/16 v2, 0x1

    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    const/4 v0, 0x2

    .line 47
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/16 v4, 0x3

    invoke-static {v4, v5}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v4

    const/4 v0, 0x3

    .line 48
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-wide/16 v6, 0x1f4

    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v6

    .line 45
    invoke-static/range {v1 .. v6}, Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->BLE_RSSI_UPDATE_RATE_DURATIONS:Lcom/android/x/ranging/com/google/common/collect/ImmutableMap;

    return-void
.end method

.method public constructor <init>(ILandroid/ranging/ble/rssi/BleRssiRangingParams;Landroid/ranging/SessionConfig;Landroid/ranging/RangingDevice;Landroid/bluetooth/BluetoothDevice;)V
    .registers 6

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput p1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mDeviceRole:I

    .line 65
    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    .line 66
    iput-object p3, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    .line 67
    iput-object p4, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 68
    iput-object p5, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 127
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_30

    check-cast p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;

    .line 128
    iget v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mDeviceRole:I

    iget v3, p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mDeviceRole:I

    if-ne v1, v3, :cond_30

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v3, p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    iget-object v3, p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    .line 129
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    iget-object p1, p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 130
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    return v0

    :cond_30
    return v2
.end method

.method public getDeviceRole()I
    .registers 1

    .line 100
    iget p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mDeviceRole:I

    return p0
.end method

.method public getPeerBluetoothDevice()Landroid/bluetooth/BluetoothDevice;
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method public getPeerDevice()Landroid/ranging/RangingDevice;
    .registers 1

    .line 105
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method public getRangingInterval()Ljava/time/Duration;
    .registers 3

    .line 90
    invoke-virtual {p0}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/ble/rssi/BleRssiRangingParams;->getRangingUpdateRate()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_27

    const/4 v0, 0x2

    if-eq p0, v0, :cond_20

    const/4 v0, 0x3

    if-ne p0, v0, :cond_18

    const-wide/16 v0, 0x1f4

    .line 93
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    .line 94
    :cond_18
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown update rate"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_20
    const-wide/16 v0, 0x3

    .line 92
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0

    :cond_27
    const-wide/16 v0, 0x1

    .line 91
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public getRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;
    .registers 1

    .line 81
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    return-object p0
.end method

.method public getSessionConfig()Landroid/ranging/SessionConfig;
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    return-object p0
.end method

.method public getTechnology()Lcom/android/server/ranging/RangingTechnology;
    .registers 1

    .line 73
    sget-object p0, Lcom/android/server/ranging/RangingTechnology;->RSSI:Lcom/android/server/ranging/RangingTechnology;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 135
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    iget-object v2, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    iget p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mDeviceRole:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BleRssiConfig{ mSessionConfig="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mSessionConfig:Landroid/ranging/SessionConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeviceRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mDeviceRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPeerDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPeerBluetoothDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiConfig;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
