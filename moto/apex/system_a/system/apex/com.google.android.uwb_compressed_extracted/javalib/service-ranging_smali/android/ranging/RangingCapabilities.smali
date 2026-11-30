.class public final Landroid/ranging/RangingCapabilities;
.super Ljava/lang/Object;
.source "RangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mAvailabilities:Ljava/util/Map;

.field private final mBleRssiCapabilities:Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

.field private final mCsCapabilities:Landroid/ranging/ble/cs/BleCsRangingCapabilities;

.field private final mRttRangingCapabilities:Landroid/ranging/wifi/rtt/RttRangingCapabilities;

.field private final mRttStationRangingCapabilities:Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

.field private final mUwbCapabilities:Landroid/ranging/uwb/UwbRangingCapabilities;

.field private final mWifiPdRangingCapabilities:Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 175
    new-instance v0, Landroid/ranging/RangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/RangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 7

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    const-class v0, Landroid/ranging/uwb/UwbRangingCapabilities;

    .line 149
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/uwb/UwbRangingCapabilities;

    .line 148
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mUwbCapabilities:Landroid/ranging/uwb/UwbRangingCapabilities;

    .line 151
    const-class v0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mRttRangingCapabilities:Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    .line 153
    const-class v0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    .line 154
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    .line 153
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mCsCapabilities:Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    .line 155
    const-class v0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    .line 156
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    .line 155
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mBleRssiCapabilities:Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    .line 158
    const-class v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    .line 159
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    .line 158
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mRttStationRangingCapabilities:Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    .line 161
    const-class v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    .line 162
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    .line 161
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mWifiPdRangingCapabilities:Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    .line 165
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 166
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object v1, p0, Landroid/ranging/RangingCapabilities;->mAvailabilities:Ljava/util/Map;

    const/4 v1, 0x0

    :goto_6f
    if-ge v1, v0, :cond_89

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 169
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 170
    iget-object v4, p0, Landroid/ranging/RangingCapabilities;->mAvailabilities:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6f

    :cond_89
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/RangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/RangingCapabilities$Builder;)V
    .registers 4

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    invoke-static {p1}, Landroid/ranging/RangingCapabilities$Builder;->-$$Nest$fgetmCapabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v1, 0x0

    .line 131
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/UwbRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mUwbCapabilities:Landroid/ranging/uwb/UwbRangingCapabilities;

    .line 132
    invoke-static {p1}, Landroid/ranging/RangingCapabilities$Builder;->-$$Nest$fgetmCapabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v1, 0x2

    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 132
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mRttRangingCapabilities:Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    .line 134
    invoke-static {p1}, Landroid/ranging/RangingCapabilities$Builder;->-$$Nest$fgetmCapabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v1, 0x1

    .line 135
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 134
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mCsCapabilities:Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    .line 136
    invoke-static {p1}, Landroid/ranging/RangingCapabilities$Builder;->-$$Nest$fgetmCapabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v1, 0x3

    .line 137
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 136
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mBleRssiCapabilities:Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    .line 138
    invoke-static {p1}, Landroid/ranging/RangingCapabilities$Builder;->-$$Nest$fgetmCapabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v1, 0x4

    .line 140
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 139
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mRttStationRangingCapabilities:Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    .line 141
    invoke-static {p1}, Landroid/ranging/RangingCapabilities$Builder;->-$$Nest$fgetmCapabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;

    move-result-object v0

    const/4 v1, 0x5

    .line 143
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 142
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    iput-object v0, p0, Landroid/ranging/RangingCapabilities;->mWifiPdRangingCapabilities:Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    .line 144
    invoke-static {p1}, Landroid/ranging/RangingCapabilities$Builder;->-$$Nest$fgetmAvailabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/RangingCapabilities;->mAvailabilities:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/RangingCapabilities$Builder;Landroid/ranging/RangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingCapabilities;-><init>(Landroid/ranging/RangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getBleRssiCapabilities()Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;
    .registers 1

    .line 241
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mBleRssiCapabilities:Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    return-object p0
.end method

.method public getCsCapabilities()Landroid/ranging/ble/cs/BleCsRangingCapabilities;
    .registers 1

    .line 230
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mCsCapabilities:Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    return-object p0
.end method

.method public getRttRangingCapabilities()Landroid/ranging/wifi/rtt/RttRangingCapabilities;
    .registers 1

    .line 220
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mRttRangingCapabilities:Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    return-object p0
.end method

.method public getRttStationRangingCapabilities()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 1

    .line 252
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mRttStationRangingCapabilities:Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    return-object p0
.end method

.method public getTechnologyAvailability()Ljava/util/Map;
    .registers 1

    .line 200
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mAvailabilities:Ljava/util/Map;

    return-object p0
.end method

.method public getUwbCapabilities()Landroid/ranging/uwb/UwbRangingCapabilities;
    .registers 1

    .line 210
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mUwbCapabilities:Landroid/ranging/uwb/UwbRangingCapabilities;

    return-object p0
.end method

.method public getWifiPdRangingCapabilities()Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
    .registers 1

    .line 264
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mWifiPdRangingCapabilities:Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingCapabilities{ mUwbCapabilities="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/RangingCapabilities;->mUwbCapabilities:Landroid/ranging/uwb/UwbRangingCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRttRangingCapabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingCapabilities;->mRttRangingCapabilities:Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mCsCapabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingCapabilities;->mCsCapabilities:Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mBleRssiCapabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingCapabilities;->mBleRssiCapabilities:Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mWifiPdRangingCapabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingCapabilities;->mWifiPdRangingCapabilities:Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAvailabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mAvailabilities:Ljava/util/Map;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 274
    iget-object v0, p0, Landroid/ranging/RangingCapabilities;->mUwbCapabilities:Landroid/ranging/uwb/UwbRangingCapabilities;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 275
    iget-object v0, p0, Landroid/ranging/RangingCapabilities;->mRttRangingCapabilities:Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 276
    iget-object v0, p0, Landroid/ranging/RangingCapabilities;->mCsCapabilities:Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 277
    iget-object v0, p0, Landroid/ranging/RangingCapabilities;->mBleRssiCapabilities:Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 278
    iget-object v0, p0, Landroid/ranging/RangingCapabilities;->mRttStationRangingCapabilities:Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 279
    iget-object v0, p0, Landroid/ranging/RangingCapabilities;->mWifiPdRangingCapabilities:Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 280
    iget-object p2, p0, Landroid/ranging/RangingCapabilities;->mAvailabilities:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 281
    iget-object p0, p0, Landroid/ranging/RangingCapabilities;->mAvailabilities:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_31
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_58

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 282
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 283
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_31

    :cond_58
    return-void
.end method
