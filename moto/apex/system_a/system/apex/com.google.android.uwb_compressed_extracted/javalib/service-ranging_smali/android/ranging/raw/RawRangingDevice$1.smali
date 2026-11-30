.class Landroid/ranging/raw/RawRangingDevice$1;
.super Ljava/lang/Object;
.source "RawRangingDevice.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/raw/RawRangingDevice;
    .registers 3

    .line 175
    new-instance p0, Landroid/ranging/raw/RawRangingDevice;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/raw/RawRangingDevice;-><init>(Landroid/os/Parcel;Landroid/ranging/raw/RawRangingDevice-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 172
    invoke-virtual {p0, p1}, Landroid/ranging/raw/RawRangingDevice$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/raw/RawRangingDevice;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/raw/RawRangingDevice;
    .registers 2

    .line 180
    new-array p0, p1, [Landroid/ranging/raw/RawRangingDevice;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 172
    invoke-virtual {p0, p1}, Landroid/ranging/raw/RawRangingDevice$1;->newArray(I)[Landroid/ranging/raw/RawRangingDevice;

    move-result-object p0

    return-object p0
.end method
