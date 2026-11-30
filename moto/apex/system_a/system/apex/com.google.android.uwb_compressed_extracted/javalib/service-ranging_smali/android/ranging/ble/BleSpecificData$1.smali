.class Landroid/ranging/ble/BleSpecificData$1;
.super Ljava/lang/Object;
.source "BleSpecificData.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/BleSpecificData;
    .registers 3

    .line 60
    new-instance p0, Landroid/ranging/ble/BleSpecificData;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/ble/BleSpecificData;-><init>(Landroid/os/Parcel;Landroid/ranging/ble/BleSpecificData-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 57
    invoke-virtual {p0, p1}, Landroid/ranging/ble/BleSpecificData$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/BleSpecificData;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/ble/BleSpecificData;
    .registers 2

    .line 65
    new-array p0, p1, [Landroid/ranging/ble/BleSpecificData;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 57
    invoke-virtual {p0, p1}, Landroid/ranging/ble/BleSpecificData$1;->newArray(I)[Landroid/ranging/ble/BleSpecificData;

    move-result-object p0

    return-object p0
.end method
