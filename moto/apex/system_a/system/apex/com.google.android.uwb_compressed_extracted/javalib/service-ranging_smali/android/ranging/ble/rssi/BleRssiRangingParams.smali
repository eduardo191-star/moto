.class public final Landroid/ranging/ble/rssi/BleRssiRangingParams;
.super Ljava/lang/Object;
.source "BleRssiRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mPeerBluetoothAddress:Ljava/lang/String;

.field private final mRangingUpdateRate:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 66
    new-instance v0, Landroid/ranging/ble/rssi/BleRssiRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/ble/rssi/BleRssiRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mRangingUpdateRate:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/ble/rssi/BleRssiRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/rssi/BleRssiRangingParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {p1}, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->-$$Nest$fgetmPeerBluetoothAddress(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    .line 46
    invoke-static {p1}, Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;->-$$Nest$fgetmRangingUpdateRate(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mRangingUpdateRate:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;Landroid/ranging/ble/rssi/BleRssiRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/rssi/BleRssiRangingParams;-><init>(Landroid/ranging/ble/rssi/BleRssiRangingParams$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 161
    :cond_4
    instance-of v1, p1, Landroid/ranging/ble/rssi/BleRssiRangingParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    check-cast p1, Landroid/ranging/ble/rssi/BleRssiRangingParams;

    .line 162
    iget v1, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mRangingUpdateRate:I

    iget v3, p1, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mRangingUpdateRate:I

    if-ne v1, v3, :cond_1c

    iget-object p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    iget-object p1, p1, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    return v0

    :cond_1c
    return v2
.end method

.method public getPeerBluetoothAddress()Ljava/lang/String;
    .registers 1

    .line 86
    iget-object p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    return-object p0
.end method

.method public getRangingUpdateRate()I
    .registers 1

    .line 96
    iget p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mRangingUpdateRate:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 171
    iget-object v0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    iget p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mRangingUpdateRate:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 56
    iget-object p2, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mPeerBluetoothAddress:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 57
    iget p0, p0, Landroid/ranging/ble/rssi/BleRssiRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
