.class Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$1;
.super Ljava/lang/Object;
.source "WifiPdRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
    .registers 3

    .line 129
    new-instance p0, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;-><init>(Landroid/os/Parcel;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 126
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;
    .registers 2

    .line 134
    new-array p0, p1, [Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 126
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingCapabilities$1;->newArray(I)[Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    move-result-object p0

    return-object p0
.end method
