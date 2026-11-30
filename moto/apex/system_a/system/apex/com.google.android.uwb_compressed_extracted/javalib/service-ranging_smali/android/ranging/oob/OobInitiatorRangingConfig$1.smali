.class Landroid/ranging/oob/OobInitiatorRangingConfig$1;
.super Ljava/lang/Object;
.source "OobInitiatorRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 3

    .line 165
    new-instance p0, Landroid/ranging/oob/OobInitiatorRangingConfig;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;-><init>(Landroid/os/Parcel;Landroid/ranging/oob/OobInitiatorRangingConfig-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 162
    invoke-virtual {p0, p1}, Landroid/ranging/oob/OobInitiatorRangingConfig$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 2

    .line 170
    new-array p0, p1, [Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 162
    invoke-virtual {p0, p1}, Landroid/ranging/oob/OobInitiatorRangingConfig$1;->newArray(I)[Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object p0

    return-object p0
.end method
