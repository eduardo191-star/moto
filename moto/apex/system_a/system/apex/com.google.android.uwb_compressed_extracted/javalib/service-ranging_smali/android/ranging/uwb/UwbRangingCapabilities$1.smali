.class Landroid/ranging/uwb/UwbRangingCapabilities$1;
.super Ljava/lang/Object;
.source "UwbRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/uwb/UwbRangingCapabilities;
    .registers 3

    .line 108
    new-instance p0, Landroid/ranging/uwb/UwbRangingCapabilities;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/uwb/UwbRangingCapabilities;-><init>(Landroid/os/Parcel;Landroid/ranging/uwb/UwbRangingCapabilities-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 105
    invoke-virtual {p0, p1}, Landroid/ranging/uwb/UwbRangingCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/uwb/UwbRangingCapabilities;
    .registers 2

    .line 113
    new-array p0, p1, [Landroid/ranging/uwb/UwbRangingCapabilities;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 105
    invoke-virtual {p0, p1}, Landroid/ranging/uwb/UwbRangingCapabilities$1;->newArray(I)[Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object p0

    return-object p0
.end method
