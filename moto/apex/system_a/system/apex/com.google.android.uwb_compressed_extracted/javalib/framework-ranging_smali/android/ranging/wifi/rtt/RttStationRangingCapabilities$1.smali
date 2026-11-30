.class Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;
.super Ljava/lang/Object;
.source "RttStationRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 64
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V

    return-object v0
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
    .registers 3
    .param p1, "size"    # I

    .line 69
    new-array v0, p1, [Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;->newArray(I)[Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p1

    return-object p1
.end method
