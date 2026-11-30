.class Landroid/ranging/raw/RawDtTagRangingConfig$1;
.super Ljava/lang/Object;
.source "RawDtTagRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/raw/RawDtTagRangingConfig;
    .registers 3

    .line 68
    new-instance p0, Landroid/ranging/raw/RawDtTagRangingConfig;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/raw/RawDtTagRangingConfig;-><init>(Landroid/os/Parcel;Landroid/ranging/raw/RawDtTagRangingConfig-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 65
    invoke-virtual {p0, p1}, Landroid/ranging/raw/RawDtTagRangingConfig$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/raw/RawDtTagRangingConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/raw/RawDtTagRangingConfig;
    .registers 2

    .line 73
    new-array p0, p1, [Landroid/ranging/raw/RawDtTagRangingConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 65
    invoke-virtual {p0, p1}, Landroid/ranging/raw/RawDtTagRangingConfig$1;->newArray(I)[Landroid/ranging/raw/RawDtTagRangingConfig;

    move-result-object p0

    return-object p0
.end method
