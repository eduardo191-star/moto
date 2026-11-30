.class Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;
.super Ljava/lang/Object;
.source "RttStationRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 3

    .line 64
    new-instance p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 2

    .line 69
    new-array p0, p1, [Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;->newArray(I)[Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p0

    return-object p0
.end method
