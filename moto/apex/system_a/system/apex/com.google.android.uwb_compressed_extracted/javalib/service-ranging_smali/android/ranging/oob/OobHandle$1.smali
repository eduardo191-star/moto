.class Landroid/ranging/oob/OobHandle$1;
.super Ljava/lang/Object;
.source "OobHandle.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/oob/OobHandle;
    .registers 2

    .line 35
    new-instance p0, Landroid/ranging/oob/OobHandle;

    invoke-direct {p0, p1}, Landroid/ranging/oob/OobHandle;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 32
    invoke-virtual {p0, p1}, Landroid/ranging/oob/OobHandle$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/oob/OobHandle;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/oob/OobHandle;
    .registers 2

    .line 40
    new-array p0, p1, [Landroid/ranging/oob/OobHandle;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 32
    invoke-virtual {p0, p1}, Landroid/ranging/oob/OobHandle$1;->newArray(I)[Landroid/ranging/oob/OobHandle;

    move-result-object p0

    return-object p0
.end method
