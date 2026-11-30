.class public final Landroid/ranging/RangingDataExtras$Builder;
.super Ljava/lang/Object;
.source "RangingDataExtras.java"


# instance fields
.field private mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

.field private mRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

.field private mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBleSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/ble/BleSpecificData;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingDataExtras$Builder;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/wifi/rtt/WifiRttSpecificData;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingDataExtras$Builder;->mRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUwbSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/uwb/UwbSpecificData;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingDataExtras$Builder;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/RangingDataExtras;
    .registers 3

    .line 178
    new-instance v0, Landroid/ranging/RangingDataExtras;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/RangingDataExtras;-><init>(Landroid/ranging/RangingDataExtras$Builder;Landroid/ranging/RangingDataExtras-IA;)V

    return-object v0
.end method

.method public setBleSpecificData(Landroid/ranging/ble/BleSpecificData;)Landroid/ranging/RangingDataExtras$Builder;
    .registers 2

    .line 141
    iput-object p1, p0, Landroid/ranging/RangingDataExtras$Builder;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    return-object p0
.end method

.method public setRttSpecificData(Landroid/ranging/wifi/rtt/WifiRttSpecificData;)Landroid/ranging/RangingDataExtras$Builder;
    .registers 2

    .line 154
    iput-object p1, p0, Landroid/ranging/RangingDataExtras$Builder;->mRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    return-object p0
.end method

.method public setUwbSpecificData(Landroid/ranging/uwb/UwbSpecificData;)Landroid/ranging/RangingDataExtras$Builder;
    .registers 2

    .line 167
    iput-object p1, p0, Landroid/ranging/RangingDataExtras$Builder;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    return-object p0
.end method
