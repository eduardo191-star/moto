.class public Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;
.super Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;
.source "CsCapabilitiesAdapter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CsCapabilitiesAdapter"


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
    .registers 4

    .line 96
    invoke-direct {p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;-><init>(Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;)V

    .line 97
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->mContext:Landroid/content/Context;

    .line 99
    invoke-static {p1}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_27

    .line 100
    const-class p2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothManager;

    iput-object p2, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    .line 102
    new-instance p2, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter$BluetoothStateChangeReceiver;

    invoke-direct {p2, p0, v0}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter$BluetoothStateChangeReceiver;-><init>(Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;Lcom/android/server/ranging/cs/CsCapabilitiesAdapter-IA;)V

    .line 103
    new-instance p0, Landroid/content/IntentFilter;

    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p0, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 104
    invoke-virtual {p1, p2, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void

    .line 106
    :cond_27
    iput-object v0, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    return-void
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .registers 2

    .line 55
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.bluetooth_le.channel_sounding"

    .line 56
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 57
    invoke-static {}, Lcom/android/server/ranging/RangingInjector;->getInstance()Lcom/android/server/ranging/RangingInjector;

    move-result-object p0

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->CS:Lcom/android/server/ranging/RangingTechnology;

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

    .line 62
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->mBluetoothManager:Landroid/bluetooth/BluetoothManager;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 64
    :cond_6
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result p0

    const/16 v0, 0xc

    if-ne p0, v0, :cond_14

    const/4 p0, 0x3

    return p0

    :cond_14
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic getCapabilities()Landroid/ranging/RangingCapabilities$TechnologyCapabilities;
    .registers 1

    .line 45
    invoke-virtual {p0}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->getCapabilities()Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getCapabilities()Landroid/ranging/ble/cs/BleCsRangingCapabilities;
    .registers 5

    .line 73
    invoke-virtual {p0}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->getAvailability()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4c

    .line 75
    :try_start_8
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->mContext:Landroid/content/Context;

    const-class v0, Landroid/bluetooth/BluetoothManager;

    .line 76
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    .line 78
    new-instance v0, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;

    invoke-direct {v0}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;-><init>()V

    .line 79
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->setBluetoothAddress(Ljava/lang/String;)Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;

    move-result-object v0

    .line 81
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getDistanceMeasurementManager()Landroid/bluetooth/le/DistanceMeasurementManager;

    move-result-object p0

    .line 82
    invoke-virtual {p0}, Landroid/bluetooth/le/DistanceMeasurementManager;->getChannelSoundingSupportedSecurityLevels()Ljava/util/Set;

    move-result-object p0

    .line 80
    invoke-static {p0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->setSupportedSecurityLevels(Ljava/util/List;)Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;

    move-result-object p0

    .line 83
    invoke-virtual {p0}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$Builder;->build()Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    move-result-object p0
    :try_end_37
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_8 .. :try_end_37} :catch_38

    return-object p0

    :catch_38
    move-exception p0

    .line 85
    sget-object v0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to get channel sounding capabilities: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4c
    return-object v2
.end method
