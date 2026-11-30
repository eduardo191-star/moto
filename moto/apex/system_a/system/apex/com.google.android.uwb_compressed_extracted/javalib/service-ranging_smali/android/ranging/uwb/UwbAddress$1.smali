.class Landroid/ranging/uwb/UwbAddress$1;
.super Ljava/lang/Object;
.source "UwbAddress.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/uwb/UwbAddress;
    .registers 2

    .line 166
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p0

    new-array p0, p0, [B

    .line 167
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->readByteArray([B)V

    .line 168
    invoke-static {p0}, Landroid/ranging/uwb/UwbAddress;->fromBytes([B)Landroid/ranging/uwb/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 163
    invoke-virtual {p0, p1}, Landroid/ranging/uwb/UwbAddress$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/uwb/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/uwb/UwbAddress;
    .registers 2

    .line 173
    new-array p0, p1, [Landroid/ranging/uwb/UwbAddress;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 163
    invoke-virtual {p0, p1}, Landroid/ranging/uwb/UwbAddress$1;->newArray(I)[Landroid/ranging/uwb/UwbAddress;

    move-result-object p0

    return-object p0
.end method
