.class public final Landroid/ranging/RangingDataExtras;
.super Ljava/lang/Object;
.source "RangingDataExtras.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

.field private final mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

.field private final mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Landroid/ranging/RangingDataExtras$1;

    invoke-direct {v0}, Landroid/ranging/RangingDataExtras$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingDataExtras;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    const-class v0, Landroid/ranging/ble/BleSpecificData;

    .line 51
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/ble/BleSpecificData;

    .line 50
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/ble/BleSpecificData;

    iput-object v0, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    .line 52
    const-class v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 53
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 52
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    iput-object v0, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 54
    const-class v0, Landroid/ranging/uwb/UwbSpecificData;

    .line 55
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/UwbSpecificData;

    .line 54
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/uwb/UwbSpecificData;

    iput-object p1, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/RangingDataExtras-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingDataExtras;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/RangingDataExtras$Builder;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-static {p1}, Landroid/ranging/RangingDataExtras$Builder;->-$$Nest$fgetmBleSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/ble/BleSpecificData;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    .line 45
    invoke-static {p1}, Landroid/ranging/RangingDataExtras$Builder;->-$$Nest$fgetmRttSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 46
    invoke-static {p1}, Landroid/ranging/RangingDataExtras$Builder;->-$$Nest$fgetmUwbSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/uwb/UwbSpecificData;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/RangingDataExtras$Builder;Landroid/ranging/RangingDataExtras-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingDataExtras;-><init>(Landroid/ranging/RangingDataExtras$Builder;)V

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

    .line 110
    :cond_4
    instance-of v1, p1, Landroid/ranging/RangingDataExtras;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 111
    :cond_a
    check-cast p1, Landroid/ranging/RangingDataExtras;

    .line 112
    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    iget-object v3, p1, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    iget-object v3, p1, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 113
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object p0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    iget-object p1, p1, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    .line 114
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    return v0

    :cond_2b
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 119
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    iget-object p0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingDataExtras{mBleSpecificData="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mWifiRttSpecificData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mUwbSpecificData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 102
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 103
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 104
    iget-object p0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
