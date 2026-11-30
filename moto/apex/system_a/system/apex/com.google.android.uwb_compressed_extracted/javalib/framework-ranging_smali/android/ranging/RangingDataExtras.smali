.class public final Landroid/ranging/RangingDataExtras;
.super Ljava/lang/Object;
.source "RangingDataExtras.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/RangingDataExtras$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/RangingDataExtras;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

.field private final blacklist mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

.field private final blacklist mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Landroid/ranging/RangingDataExtras$1;

    invoke-direct {v0}, Landroid/ranging/RangingDataExtras$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingDataExtras;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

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

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbSpecificData;

    iput-object v0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    .line 56
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/RangingDataExtras-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/RangingDataExtras;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/RangingDataExtras$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/RangingDataExtras$Builder;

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

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    .line 47
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/RangingDataExtras$Builder;Landroid/ranging/RangingDataExtras-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/RangingDataExtras;-><init>(Landroid/ranging/RangingDataExtras$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 97
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 109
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
    move-object v1, p1

    check-cast v1, Landroid/ranging/RangingDataExtras;

    .line 112
    .local v1, "that":Landroid/ranging/RangingDataExtras;
    iget-object v3, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    iget-object v4, v1, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    iget-object v4, v1, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 113
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    iget-object v4, v1, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    .line 114
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v2

    .line 112
    :goto_2d
    return v0
.end method

.method public blacklist getBleSpecificData()Landroid/ranging/ble/BleSpecificData;
    .registers 2

    .line 75
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    return-object v0
.end method

.method public blacklist getUwbSpecificData()Landroid/ranging/uwb/UwbSpecificData;
    .registers 2

    .line 92
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    return-object v0
.end method

.method public blacklist getWifiRttSpecificData()Landroid/ranging/wifi/rtt/WifiRttSpecificData;
    .registers 2

    .line 84
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 119
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    iget-object v2, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RangingDataExtras{mBleSpecificData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mWifiRttSpecificData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUwbSpecificData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 102
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 103
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mWifiRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 104
    iget-object v0, p0, Landroid/ranging/RangingDataExtras;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 105
    return-void
.end method
