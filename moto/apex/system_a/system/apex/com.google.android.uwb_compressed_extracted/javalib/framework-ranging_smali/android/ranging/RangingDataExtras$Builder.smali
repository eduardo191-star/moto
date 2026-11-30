.class public final Landroid/ranging/RangingDataExtras$Builder;
.super Ljava/lang/Object;
.source "RangingDataExtras.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/RangingDataExtras;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

.field private blacklist mRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

.field private blacklist mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmBleSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/ble/BleSpecificData;
    .registers 1

    iget-object p0, p0, Landroid/ranging/RangingDataExtras$Builder;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRttSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/wifi/rtt/WifiRttSpecificData;
    .registers 1

    iget-object p0, p0, Landroid/ranging/RangingDataExtras$Builder;->mRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUwbSpecificData(Landroid/ranging/RangingDataExtras$Builder;)Landroid/ranging/uwb/UwbSpecificData;
    .registers 1

    iget-object p0, p0, Landroid/ranging/RangingDataExtras$Builder;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    return-object p0
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/RangingDataExtras;
    .registers 3

    .line 178
    new-instance v0, Landroid/ranging/RangingDataExtras;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/RangingDataExtras;-><init>(Landroid/ranging/RangingDataExtras$Builder;Landroid/ranging/RangingDataExtras-IA;)V

    return-object v0
.end method

.method public blacklist setBleSpecificData(Landroid/ranging/ble/BleSpecificData;)Landroid/ranging/RangingDataExtras$Builder;
    .registers 2
    .param p1, "bleCsSpecificData"    # Landroid/ranging/ble/BleSpecificData;

    .line 141
    iput-object p1, p0, Landroid/ranging/RangingDataExtras$Builder;->mBleSpecificData:Landroid/ranging/ble/BleSpecificData;

    .line 142
    return-object p0
.end method

.method public blacklist setRttSpecificData(Landroid/ranging/wifi/rtt/WifiRttSpecificData;)Landroid/ranging/RangingDataExtras$Builder;
    .registers 2
    .param p1, "wifiRttSpecificData"    # Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 154
    iput-object p1, p0, Landroid/ranging/RangingDataExtras$Builder;->mRttSpecificData:Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 155
    return-object p0
.end method

.method public blacklist setUwbSpecificData(Landroid/ranging/uwb/UwbSpecificData;)Landroid/ranging/RangingDataExtras$Builder;
    .registers 2
    .param p1, "uwbSpecificData"    # Landroid/ranging/uwb/UwbSpecificData;

    .line 167
    iput-object p1, p0, Landroid/ranging/RangingDataExtras$Builder;->mUwbSpecificData:Landroid/ranging/uwb/UwbSpecificData;

    .line 168
    return-object p0
.end method
