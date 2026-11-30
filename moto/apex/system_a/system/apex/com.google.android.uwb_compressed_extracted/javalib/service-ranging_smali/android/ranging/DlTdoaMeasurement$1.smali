.class Landroid/ranging/DlTdoaMeasurement$1;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 572
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DlTdoaMeasurement;
    .registers 3

    .line 575
    new-instance p0, Landroid/ranging/DlTdoaMeasurement;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/ranging/DlTdoaMeasurement;-><init>(Landroid/os/Parcel;Landroid/ranging/DlTdoaMeasurement-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 572
    invoke-virtual {p0, p1}, Landroid/ranging/DlTdoaMeasurement$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DlTdoaMeasurement;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/ranging/DlTdoaMeasurement;
    .registers 2

    .line 580
    new-array p0, p1, [Landroid/ranging/DlTdoaMeasurement;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 572
    invoke-virtual {p0, p1}, Landroid/ranging/DlTdoaMeasurement$1;->newArray(I)[Landroid/ranging/DlTdoaMeasurement;

    move-result-object p0

    return-object p0
.end method
