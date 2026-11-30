.class Landroid/ranging/oob/OobResponderRangingConfig$1;
.super Ljava/lang/Object;
.source "OobResponderRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/oob/OobResponderRangingConfig;
    .registers 3

    .line 62
    new-instance p0, Landroid/ranging/oob/OobResponderRangingConfig;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/oob/OobResponderRangingConfig;-><init>(Landroid/os/Parcel;Landroid/ranging/oob/OobResponderRangingConfig-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 59
    invoke-virtual {p0, p1}, Landroid/ranging/oob/OobResponderRangingConfig$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/oob/OobResponderRangingConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/oob/OobResponderRangingConfig;
    .registers 2

    .line 67
    new-array p0, p1, [Landroid/ranging/oob/OobResponderRangingConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 59
    invoke-virtual {p0, p1}, Landroid/ranging/oob/OobResponderRangingConfig$1;->newArray(I)[Landroid/ranging/oob/OobResponderRangingConfig;

    move-result-object p0

    return-object p0
.end method
