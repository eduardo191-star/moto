.class public final Landroid/ranging/DlTdoaMeasurement$Wgs84Location;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/DlTdoaMeasurement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Wgs84Location"
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/DlTdoaMeasurement$Wgs84Location;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAltitude:D

.field private final blacklist mLatitude:D

.field private final blacklist mLongitude:D


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 694
    new-instance v0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location$1;

    invoke-direct {v0}, Landroid/ranging/DlTdoaMeasurement$Wgs84Location$1;-><init>()V

    sput-object v0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(DDD)V
    .registers 7
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D
    .param p5, "altitude"    # D

    .line 655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 656
    iput-wide p1, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLatitude:D

    .line 657
    iput-wide p3, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLongitude:D

    .line 658
    iput-wide p5, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mAltitude:D

    .line 659
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 684
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 717
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 718
    :cond_4
    instance-of v1, p1, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 719
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;

    .line 720
    .local v1, "that":Landroid/ranging/DlTdoaMeasurement$Wgs84Location;
    iget-wide v3, v1, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLatitude:D

    iget-wide v5, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLatitude:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_2c

    iget-wide v3, v1, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLongitude:D

    iget-wide v5, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLongitude:D

    .line 721
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_2c

    iget-wide v3, v1, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mAltitude:D

    iget-wide v5, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mAltitude:D

    .line 722
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v2

    .line 720
    :goto_2d
    return v0
.end method

.method public blacklist getAltitude()D
    .registers 3

    .line 679
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mAltitude:D

    return-wide v0
.end method

.method public blacklist getLatitude()D
    .registers 3

    .line 665
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLatitude:D

    return-wide v0
.end method

.method public blacklist getLongitude()D
    .registers 3

    .line 672
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLongitude:D

    return-wide v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 727
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLatitude:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLongitude:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iget-wide v2, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mAltitude:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 708
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Wgs84Location { Latitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLatitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Longitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLongitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Altitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mAltitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 689
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLatitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 690
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mLongitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 691
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;->mAltitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 692
    return-void
.end method
