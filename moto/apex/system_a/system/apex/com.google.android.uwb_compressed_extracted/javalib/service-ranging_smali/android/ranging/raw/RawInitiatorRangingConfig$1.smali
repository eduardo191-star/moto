.class Landroid/ranging/raw/RawInitiatorRangingConfig$1;
.super Ljava/lang/Object;
.source "RawInitiatorRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/raw/RawInitiatorRangingConfig;
    .registers 3

    .line 67
    new-instance p0, Landroid/ranging/raw/RawInitiatorRangingConfig;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/raw/RawInitiatorRangingConfig;-><init>(Landroid/os/Parcel;Landroid/ranging/raw/RawInitiatorRangingConfig-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 64
    invoke-virtual {p0, p1}, Landroid/ranging/raw/RawInitiatorRangingConfig$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/raw/RawInitiatorRangingConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/raw/RawInitiatorRangingConfig;
    .registers 2

    .line 72
    new-array p0, p1, [Landroid/ranging/raw/RawInitiatorRangingConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 64
    invoke-virtual {p0, p1}, Landroid/ranging/raw/RawInitiatorRangingConfig$1;->newArray(I)[Landroid/ranging/raw/RawInitiatorRangingConfig;

    move-result-object p0

    return-object p0
.end method
