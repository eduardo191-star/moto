.class Landroid/ranging/ble/cs/BleCsRangingCapabilities$1;
.super Ljava/lang/Object;
.source "BleCsRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/cs/BleCsRangingCapabilities;
    .registers 3

    .line 100
    new-instance p0, Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/ble/cs/BleCsRangingCapabilities;-><init>(Landroid/os/Parcel;Landroid/ranging/ble/cs/BleCsRangingCapabilities-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 97
    invoke-virtual {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/ble/cs/BleCsRangingCapabilities;
    .registers 2

    .line 105
    new-array p0, p1, [Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 97
    invoke-virtual {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingCapabilities$1;->newArray(I)[Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    move-result-object p0

    return-object p0
.end method
