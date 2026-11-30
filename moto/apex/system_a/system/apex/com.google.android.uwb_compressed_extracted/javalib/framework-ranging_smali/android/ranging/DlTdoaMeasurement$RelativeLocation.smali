.class public final Landroid/ranging/DlTdoaMeasurement$RelativeLocation;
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
    name = "RelativeLocation"
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/DlTdoaMeasurement$RelativeLocation;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mX:I

.field private final blacklist mY:I

.field private final blacklist mZ:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 780
    new-instance v0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation$1;

    invoke-direct {v0}, Landroid/ranging/DlTdoaMeasurement$RelativeLocation$1;-><init>()V

    sput-object v0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(III)V
    .registers 4
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "z"    # I

    .line 741
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 742
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mX:I

    .line 743
    iput p2, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mY:I

    .line 744
    iput p3, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mZ:I

    .line 745
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 770
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 804
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 805
    :cond_4
    instance-of v1, p1, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 806
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;

    .line 807
    .local v1, "that":Landroid/ranging/DlTdoaMeasurement$RelativeLocation;
    iget v3, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mX:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mX:I

    if-ne v3, v4, :cond_20

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mY:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mY:I

    if-ne v3, v4, :cond_20

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mZ:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mZ:I

    if-ne v3, v4, :cond_20

    goto :goto_21

    :cond_20
    move v0, v2

    :goto_21
    return v0
.end method

.method public blacklist getX()I
    .registers 2

    .line 751
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mX:I

    return v0
.end method

.method public blacklist getY()I
    .registers 2

    .line 758
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mY:I

    return v0
.end method

.method public blacklist getZ()I
    .registers 2

    .line 765
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mZ:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 814
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mX:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mY:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mZ:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 795
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RelativeLocation { X="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Z="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mZ:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 775
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mX:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 776
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mY:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 777
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;->mZ:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 778
    return-void
.end method
