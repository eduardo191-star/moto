.class Landroid/ranging/DlTdoaMeasurement$Wgs84Location$1;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/DlTdoaMeasurement$Wgs84Location;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/ranging/DlTdoaMeasurement$Wgs84Location;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 695
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DlTdoaMeasurement$Wgs84Location;
    .registers 9
    .param p1, "in"    # Landroid/os/Parcel;

    .line 698
    new-instance v0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;

    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v3

    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;-><init>(DDD)V

    return-object v0
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 695
    invoke-virtual {p0, p1}, Landroid/ranging/DlTdoaMeasurement$Wgs84Location$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DlTdoaMeasurement$Wgs84Location;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/ranging/DlTdoaMeasurement$Wgs84Location;
    .registers 3
    .param p1, "size"    # I

    .line 703
    new-array v0, p1, [Landroid/ranging/DlTdoaMeasurement$Wgs84Location;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 695
    invoke-virtual {p0, p1}, Landroid/ranging/DlTdoaMeasurement$Wgs84Location$1;->newArray(I)[Landroid/ranging/DlTdoaMeasurement$Wgs84Location;

    move-result-object p1

    return-object p1
.end method
