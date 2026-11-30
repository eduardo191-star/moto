.class public Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;
.super Ljava/lang/Object;
.source "BleRssiRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mBluetoothAddress:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getBluetoothAddress()Ljava/lang/String;
    .registers 1

    .line 57
    iget-object p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method public getTechnology()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BleRssiCapabilities{mBluetoothAddress=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 72
    iget-object p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;->mBluetoothAddress:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
