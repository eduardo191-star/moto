.class Landroid/ranging/RangingPreference$1;
.super Ljava/lang/Object;
.source "RangingPreference.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingPreference;
    .registers 3

    .line 89
    new-instance p0, Landroid/ranging/RangingPreference;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/RangingPreference;-><init>(Landroid/os/Parcel;Landroid/ranging/RangingPreference-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 86
    invoke-virtual {p0, p1}, Landroid/ranging/RangingPreference$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/RangingPreference;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/RangingPreference;
    .registers 2

    .line 94
    new-array p0, p1, [Landroid/ranging/RangingPreference;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 86
    invoke-virtual {p0, p1}, Landroid/ranging/RangingPreference$1;->newArray(I)[Landroid/ranging/RangingPreference;

    move-result-object p0

    return-object p0
.end method
