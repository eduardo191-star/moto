.class Landroid/ranging/RangingData$1;
.super Ljava/lang/Object;
.source "RangingData.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingData;
    .registers 3

    .line 98
    new-instance p0, Landroid/ranging/RangingData;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/RangingData;-><init>(Landroid/os/Parcel;Landroid/ranging/RangingData-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 95
    invoke-virtual {p0, p1}, Landroid/ranging/RangingData$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingData;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/RangingData;
    .registers 2

    .line 103
    new-array p0, p1, [Landroid/ranging/RangingData;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 95
    invoke-virtual {p0, p1}, Landroid/ranging/RangingData$1;->newArray(I)[Landroid/ranging/RangingData;

    move-result-object p0

    return-object p0
.end method
