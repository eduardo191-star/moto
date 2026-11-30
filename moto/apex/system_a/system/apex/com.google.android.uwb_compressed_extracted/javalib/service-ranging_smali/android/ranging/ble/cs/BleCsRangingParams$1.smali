.class Landroid/ranging/ble/cs/BleCsRangingParams$1;
.super Ljava/lang/Object;
.source "BleCsRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/cs/BleCsRangingParams;
    .registers 3

    .line 130
    new-instance p0, Landroid/ranging/ble/cs/BleCsRangingParams;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/ble/cs/BleCsRangingParams;-><init>(Landroid/os/Parcel;Landroid/ranging/ble/cs/BleCsRangingParams-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 127
    invoke-virtual {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingParams$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/ble/cs/BleCsRangingParams;
    .registers 2

    .line 135
    new-array p0, p1, [Landroid/ranging/ble/cs/BleCsRangingParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 127
    invoke-virtual {p0, p1}, Landroid/ranging/ble/cs/BleCsRangingParams$1;->newArray(I)[Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object p0

    return-object p0
.end method
