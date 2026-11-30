.class Landroid/ranging/DlTdoaMeasurement$RelativeLocation$1;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/DlTdoaMeasurement$RelativeLocation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/ranging/DlTdoaMeasurement$RelativeLocation;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 781
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DlTdoaMeasurement$RelativeLocation;
    .registers 6
    .param p1, "in"    # Landroid/os/Parcel;

    .line 784
    new-instance v0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;-><init>(III)V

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

    .line 781
    invoke-virtual {p0, p1}, Landroid/ranging/DlTdoaMeasurement$RelativeLocation$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/DlTdoaMeasurement$RelativeLocation;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/ranging/DlTdoaMeasurement$RelativeLocation;
    .registers 3
    .param p1, "size"    # I

    .line 789
    new-array v0, p1, [Landroid/ranging/DlTdoaMeasurement$RelativeLocation;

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

    .line 781
    invoke-virtual {p0, p1}, Landroid/ranging/DlTdoaMeasurement$RelativeLocation$1;->newArray(I)[Landroid/ranging/DlTdoaMeasurement$RelativeLocation;

    move-result-object p1

    return-object p1
.end method
