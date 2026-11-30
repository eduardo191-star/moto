.class Landroid/ranging/uwb/UwbRangingParams$1;
.super Ljava/lang/Object;
.source "UwbRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/uwb/UwbRangingParams;
    .registers 3

    .line 65
    new-instance p0, Landroid/ranging/uwb/UwbRangingParams;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/uwb/UwbRangingParams;-><init>(Landroid/os/Parcel;Landroid/ranging/uwb/UwbRangingParams-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 62
    invoke-virtual {p0, p1}, Landroid/ranging/uwb/UwbRangingParams$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/uwb/UwbRangingParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/uwb/UwbRangingParams;
    .registers 2

    .line 70
    new-array p0, p1, [Landroid/ranging/uwb/UwbRangingParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 62
    invoke-virtual {p0, p1}, Landroid/ranging/uwb/UwbRangingParams$1;->newArray(I)[Landroid/ranging/uwb/UwbRangingParams;

    move-result-object p0

    return-object p0
.end method
