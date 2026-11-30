.class Landroid/ranging/RangingCapabilities$1;
.super Ljava/lang/Object;
.source "RangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingCapabilities;
    .registers 3

    .line 179
    new-instance p0, Landroid/ranging/RangingCapabilities;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/RangingCapabilities;-><init>(Landroid/os/Parcel;Landroid/ranging/RangingCapabilities-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 176
    invoke-virtual {p0, p1}, Landroid/ranging/RangingCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/RangingCapabilities;
    .registers 2

    .line 184
    new-array p0, p1, [Landroid/ranging/RangingCapabilities;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 176
    invoke-virtual {p0, p1}, Landroid/ranging/RangingCapabilities$1;->newArray(I)[Landroid/ranging/RangingCapabilities;

    move-result-object p0

    return-object p0
.end method
