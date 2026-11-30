.class public final Landroid/ranging/raw/RawRangingDevice;
.super Ljava/lang/Object;
.source "RawRangingDevice.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

.field private final mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

.field private final mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

.field private final mRangingDevice:Landroid/ranging/RangingDevice;

.field private final mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

.field private final mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

.field private final mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

.field private final mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 172
    new-instance v0, Landroid/ranging/raw/RawRangingDevice$1;

    invoke-direct {v0}, Landroid/ranging/raw/RawRangingDevice$1;-><init>()V

    sput-object v0, Landroid/ranging/raw/RawRangingDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    const-class v0, Landroid/ranging/RangingDevice;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/RangingDevice;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingDevice;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRangingDevice:Landroid/ranging/RangingDevice;

    .line 142
    const-class v0, Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbRangingParams;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    .line 144
    const-class v0, Landroid/ranging/ble/cs/BleCsRangingParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/ble/cs/BleCsRangingParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/ble/cs/BleCsRangingParams;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    .line 147
    const-class v0, Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/rtt/RttRangingParams;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 149
    const-class v0, Landroid/ranging/ble/rssi/BleRssiRangingParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/ble/rssi/BleRssiRangingParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/ble/rssi/BleRssiRangingParams;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    .line 151
    const-class v0, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    .line 153
    const-class v0, Landroid/ranging/wifi/pd/WifiPdRangingParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/wifi/pd/WifiPdRangingParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/pd/WifiPdRangingParams;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 155
    const-class v0, Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/uwb/DlTdoaRangingParams;

    iput-object p1, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/raw/RawRangingDevice-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/raw/RawRangingDevice;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getBleRssiRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;
    .registers 1

    .line 231
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    return-object p0
.end method

.method public getCsRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;
    .registers 1

    .line 211
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    return-object p0
.end method

.method public getDlTdoaRangingParams()Landroid/ranging/uwb/DlTdoaRangingParams;
    .registers 1

    .line 264
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    return-object p0
.end method

.method public getRangingDevice()Landroid/ranging/RangingDevice;
    .registers 1

    .line 191
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method public getRttRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;
    .registers 1

    .line 221
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    return-object p0
.end method

.method public getRttStationRangingParams()Landroid/ranging/wifi/rtt/RttStationRangingParams;
    .registers 1

    .line 242
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    return-object p0
.end method

.method public getUwbRangingParams()Landroid/ranging/uwb/UwbRangingParams;
    .registers 1

    .line 201
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    return-object p0
.end method

.method public getWifiPdRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;
    .registers 1

    .line 253
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RawRangingDevice{ mRangingDevice="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRangingDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUwbRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mBleCsRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRttRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRttStationRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mWifiPdRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDlTdoaRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 161
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRangingDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 162
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 163
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 164
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 165
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 166
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 167
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 168
    iget-object p0, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
