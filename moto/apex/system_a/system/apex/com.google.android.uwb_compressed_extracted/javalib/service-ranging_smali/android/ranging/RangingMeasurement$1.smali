.class Landroid/ranging/RangingMeasurement$1;
.super Ljava/lang/Object;
.source "RangingMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingMeasurement;
    .registers 3

    .line 91
    new-instance p0, Landroid/ranging/RangingMeasurement;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/RangingMeasurement;-><init>(Landroid/os/Parcel;Landroid/ranging/RangingMeasurement-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 88
    invoke-virtual {p0, p1}, Landroid/ranging/RangingMeasurement$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingMeasurement;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/RangingMeasurement;
    .registers 2

    .line 96
    new-array p0, p1, [Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 88
    invoke-virtual {p0, p1}, Landroid/ranging/RangingMeasurement$1;->newArray(I)[Landroid/ranging/RangingMeasurement;

    move-result-object p0

    return-object p0
.end method
