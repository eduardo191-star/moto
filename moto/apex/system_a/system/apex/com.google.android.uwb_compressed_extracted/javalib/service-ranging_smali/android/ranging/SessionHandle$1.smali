.class Landroid/ranging/SessionHandle$1;
.super Ljava/lang/Object;
.source "SessionHandle.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/SessionHandle;
    .registers 2

    .line 55
    new-instance p0, Landroid/ranging/SessionHandle;

    invoke-direct {p0, p1}, Landroid/ranging/SessionHandle;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 52
    invoke-virtual {p0, p1}, Landroid/ranging/SessionHandle$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/SessionHandle;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/SessionHandle;
    .registers 2

    .line 60
    new-array p0, p1, [Landroid/ranging/SessionHandle;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 52
    invoke-virtual {p0, p1}, Landroid/ranging/SessionHandle$1;->newArray(I)[Landroid/ranging/SessionHandle;

    move-result-object p0

    return-object p0
.end method
