.class public final Landroid/ranging/raw/RawRangingDevice;
.super Ljava/lang/Object;
.source "RawRangingDevice.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/raw/RawRangingDevice$Builder;,
        Landroid/ranging/raw/RawRangingDevice$RangingUpdateRate;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/raw/RawRangingDevice;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist UPDATE_RATE_FREQUENT:I = 0x3

.field public static final whitelist UPDATE_RATE_INFREQUENT:I = 0x2

.field public static final whitelist UPDATE_RATE_NORMAL:I = 0x1


# instance fields
.field private final blacklist mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

.field private final blacklist mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

.field private final blacklist mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

.field private final blacklist mRangingDevice:Landroid/ranging/RangingDevice;

.field private final blacklist mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

.field private final blacklist mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

.field private final blacklist mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

.field private final blacklist mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 172
    new-instance v0, Landroid/ranging/raw/RawRangingDevice$1;

    invoke-direct {v0}, Landroid/ranging/raw/RawRangingDevice$1;-><init>()V

    sput-object v0, Landroid/ranging/raw/RawRangingDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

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

    move-result-object v0

    check-cast v0, Landroid/ranging/uwb/DlTdoaRangingParams;

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    .line 157
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/raw/RawRangingDevice-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/raw/RawRangingDevice;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/raw/RawRangingDevice$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/raw/RawRangingDevice$Builder;

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmRangingDevice(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/RangingDevice;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRangingDevice:Landroid/ranging/RangingDevice;

    .line 129
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmUwbRangingParams(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/uwb/UwbRangingParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    .line 130
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmBleCsRangingParams(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    .line 131
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmRttRangingParams(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/wifi/rtt/RttRangingParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 132
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmBleRssiRangingParams(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    .line 133
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmRttStationRangingParams(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/wifi/rtt/RttStationRangingParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    .line 134
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmWifiPdRangingParams(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 135
    invoke-static {p1}, Landroid/ranging/raw/RawRangingDevice$Builder;->-$$Nest$fgetmDlTdoaRangingParams(Landroid/ranging/raw/RawRangingDevice$Builder;)Landroid/ranging/uwb/DlTdoaRangingParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    .line 136
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/raw/RawRangingDevice$Builder;Landroid/ranging/raw/RawRangingDevice-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/raw/RawRangingDevice;-><init>(Landroid/ranging/raw/RawRangingDevice$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 332
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getBleRssiRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;
    .registers 2

    .line 231
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    return-object v0
.end method

.method public whitelist getCsRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;
    .registers 2

    .line 211
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    return-object v0
.end method

.method public blacklist getDlTdoaRangingParams()Landroid/ranging/uwb/DlTdoaRangingParams;
    .registers 2

    .line 264
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    return-object v0
.end method

.method public whitelist getRangingDevice()Landroid/ranging/RangingDevice;
    .registers 2

    .line 191
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-object v0
.end method

.method public whitelist getRangingIntervalValues()Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/time/Duration;",
            ">;"
        }
    .end annotation

    .line 281
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 283
    .local v0, "map":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Ljava/time/Duration;>;"
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    const/4 v2, 0x0

    .line 286
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 283
    if-eqz v1, :cond_27

    .line 284
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {v1}, Landroid/ranging/uwb/UwbRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 285
    .local v1, "uwbUpdateRate":I
    iget-object v3, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {v3}, Landroid/ranging/uwb/UwbRangingParams;->getConfigId()I

    move-result v3

    .line 286
    .local v3, "uwbConfigId":I
    nop

    .line 287
    invoke-static {v3, v1}, Landroid/ranging/uwb/UwbConstants;->getIntervalMs(II)I

    move-result v4

    int-to-long v4, v4

    .line 286
    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    .end local v1    # "uwbUpdateRate":I
    .end local v3    # "uwbConfigId":I
    :cond_27
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    const/4 v3, 0x1

    if-eqz v1, :cond_42

    .line 291
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    invoke-virtual {v1}, Landroid/ranging/ble/cs/BleCsRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 292
    .local v1, "bleCsUpdateRate":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 293
    invoke-static {v1}, Landroid/ranging/ble/cs/BleCsConstants;->getIntervalInMs(I)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v5

    .line 292
    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    .end local v1    # "bleCsUpdateRate":I
    :cond_42
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    if-eqz v1, :cond_63

    .line 297
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 298
    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttRangingParams;->getRangingUpdateRate()I

    move-result v1

    iget-object v4, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 299
    invoke-virtual {v4}, Landroid/ranging/wifi/rtt/RttRangingParams;->isPeriodicRangingHwFeatureEnabled()Z

    move-result v4

    .line 297
    invoke-static {v1, v4}, Landroid/ranging/wifi/rtt/WifiRttConstants;->getIntervalMs(IZ)I

    move-result v1

    .line 300
    .local v1, "wifiNanRttUpdateRateMs":I
    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    int-to-long v5, v1

    invoke-static {v5, v6}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    .end local v1    # "wifiNanRttUpdateRateMs":I
    :cond_63
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    if-eqz v1, :cond_7e

    .line 304
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    invoke-virtual {v1}, Landroid/ranging/ble/rssi/BleRssiRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 305
    .local v1, "bleRssiUpdateRate":I
    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 306
    invoke-static {v1}, Landroid/ranging/ble/rssi/BleRssiConstants;->getIntervalInMs(I)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v5

    .line 305
    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    .end local v1    # "bleRssiUpdateRate":I
    :cond_7e
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    if-eqz v1, :cond_90

    .line 310
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {v1}, Landroid/ranging/uwb/DlTdoaRangingParams;->getRangingIntervalMillis()I

    move-result v1

    .line 311
    .local v1, "dlTdoaUpdateRate":I
    int-to-long v4, v1

    .line 312
    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v4

    .line 311
    invoke-virtual {v0, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    .end local v1    # "dlTdoaUpdateRate":I
    :cond_90
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    if-eqz v1, :cond_ab

    .line 316
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    .line 317
    invoke-virtual {v1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 316
    invoke-static {v1, v3}, Landroid/ranging/wifi/rtt/WifiRttConstants;->getIntervalMs(IZ)I

    move-result v1

    .line 318
    .local v1, "wifiStaRttUpdateRateMs":I
    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    int-to-long v3, v1

    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    .end local v1    # "wifiStaRttUpdateRateMs":I
    :cond_ab
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    if-eqz v1, :cond_c6

    .line 322
    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    .line 323
    invoke-virtual {v1}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 322
    invoke-static {v1}, Landroid/ranging/wifi/pd/WifiPdConstants;->getIntervalInMs(I)I

    move-result v1

    .line 324
    .local v1, "wifiPdUpdateRateMs":I
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    int-to-long v3, v1

    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    .end local v1    # "wifiPdUpdateRateMs":I
    :cond_c6
    return-object v0
.end method

.method public whitelist getRttRangingParams()Landroid/ranging/wifi/rtt/RttRangingParams;
    .registers 2

    .line 221
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    return-object v0
.end method

.method public whitelist getRttStationRangingParams()Landroid/ranging/wifi/rtt/RttStationRangingParams;
    .registers 2

    .line 242
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    return-object v0
.end method

.method public whitelist getUwbRangingParams()Landroid/ranging/uwb/UwbRangingParams;
    .registers 2

    .line 201
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    return-object v0
.end method

.method public blacklist getWifiPdRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;
    .registers 2

    .line 253
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RawRangingDevice{ mRangingDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRangingDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUwbRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mUwbRangingParams:Landroid/ranging/uwb/UwbRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mBleCsRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleCsRangingParams:Landroid/ranging/ble/cs/BleCsRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRttRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttRangingParams:Landroid/ranging/wifi/rtt/RttRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mBleRssiRangingParams:Landroid/ranging/ble/rssi/BleRssiRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRttStationRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mRttStationRangingParams:Landroid/ranging/wifi/rtt/RttStationRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mWifiPdRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mWifiPdRangingParams:Landroid/ranging/wifi/pd/WifiPdRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDlTdoaRangingParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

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
    iget-object v0, p0, Landroid/ranging/raw/RawRangingDevice;->mDlTdoaRangingParams:Landroid/ranging/uwb/DlTdoaRangingParams;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 169
    return-void
.end method
