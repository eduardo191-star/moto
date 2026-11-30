.class Landroid/ranging/RangingDataExtras$1;
.super Ljava/lang/Object;
.source "RangingDataExtras.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingDataExtras;
    .registers 3

    .line 61
    new-instance p0, Landroid/ranging/RangingDataExtras;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/RangingDataExtras;-><init>(Landroid/os/Parcel;Landroid/ranging/RangingDataExtras-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 58
    invoke-virtual {p0, p1}, Landroid/ranging/RangingDataExtras$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingDataExtras;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/RangingDataExtras;
    .registers 2

    .line 66
    new-array p0, p1, [Landroid/ranging/RangingDataExtras;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 58
    invoke-virtual {p0, p1}, Landroid/ranging/RangingDataExtras$1;->newArray(I)[Landroid/ranging/RangingDataExtras;

    move-result-object p0

    return-object p0
.end method
