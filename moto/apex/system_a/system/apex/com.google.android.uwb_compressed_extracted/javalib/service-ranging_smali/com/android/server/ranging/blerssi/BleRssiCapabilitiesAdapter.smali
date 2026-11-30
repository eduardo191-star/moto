.class public Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;
.super Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
.source "BleRssiCapabilitiesAdapter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BleRssiCapabilitiesAdapter"


# instance fields
.field private final mBluetoothManager:Landroid/bluetooth/BluetoothManager;

.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V
    .registers 3

    .line 48
    invoke-direct {p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;-><init>(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    .line 49
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->mContext:Landroid/content/Context;

    .line 50
    invoke-static {p1}, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 51
    const-class p2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothManager;

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    return-void

    :cond_16
    const/4 p1, 0x0

    .line 53
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    return-void
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .registers 2

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.bluetooth_le"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 59
    invoke-static {}, Lcom/android/server/ranging/RangingInjector;->getInstance()Lcom/android/server/ranging/RangingInjector;

    move-result-object p0

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->RSSI:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {p0, v0}, Lcom/android/server/ranging/RangingInjector;->isRangingTechnologyEnabled(Lcom/android/server/ranging/RangingTechnology;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getAvailability()I
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 66
    :cond_6
    invoke-virtual {p0}, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->isAvailable()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x3

    return p0

    :cond_e
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic getCapabilities()Landroid/ranging/RangingCapabilities$TechnologyCapabilities;
    .registers 1

    .line 38
    invoke-virtual {p0}, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->getCapabilities()Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilities()Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;
    .registers 5

    .line 80
    invoke-virtual {p0}, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->getAvailability()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-eq v0, v1, :cond_9

    return-object v2

    .line 83
    :cond_9
    :try_start_9
    new-instance v0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->mContext:Landroid/content/Context;

    const-class v1, Landroid/bluetooth/BluetoothManager;

    .line 84
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/bluetooth/BluetoothManager;

    .line 85
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    .line 86
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getAddress()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;-><init>(Ljava/lang/String;)V
    :try_end_20
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_9 .. :try_end_20} :catch_21

    return-object v0

    :catch_21
    move-exception p0

    .line 88
    sget-object v0, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to get ble rssi capabilities: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method public isAvailable()Z
    .registers 2

    .line 74
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiCapabilitiesAdapter;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result p0

    const/16 v0, 0xc

    if-ne p0, v0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method
