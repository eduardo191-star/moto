.class public final Landroid/uwb/timesync/Version;
.super Ljava/lang/Object;
.source "Version.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/uwb/timesync/Version;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mMajor:I

.field private blacklist mMinor:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 104
    new-instance v0, Landroid/uwb/timesync/Version$1;

    invoke-direct {v0}, Landroid/uwb/timesync/Version$1;-><init>()V

    sput-object v0, Landroid/uwb/timesync/Version;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(II)V
    .registers 3
    .param p1, "major"    # I
    .param p2, "minor"    # I

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput p1, p0, Landroid/uwb/timesync/Version;->mMajor:I

    .line 39
    iput p2, p0, Landroid/uwb/timesync/Version;->mMinor:I

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist compare(Landroid/uwb/timesync/Version;)I
    .registers 6
    .param p1, "other"    # Landroid/uwb/timesync/Version;

    .line 58
    invoke-virtual {p1}, Landroid/uwb/timesync/Version;->getMajor()I

    move-result v0

    invoke-virtual {p0}, Landroid/uwb/timesync/Version;->getMajor()I

    move-result v1

    const/4 v2, 0x1

    if-le v0, v1, :cond_c

    .line 59
    return v2

    .line 61
    :cond_c
    invoke-virtual {p1}, Landroid/uwb/timesync/Version;->getMajor()I

    move-result v0

    invoke-virtual {p0}, Landroid/uwb/timesync/Version;->getMajor()I

    move-result v1

    const/4 v3, -0x1

    if-ge v0, v1, :cond_18

    .line 62
    return v3

    .line 64
    :cond_18
    invoke-virtual {p1}, Landroid/uwb/timesync/Version;->getMinor()I

    move-result v0

    invoke-virtual {p0}, Landroid/uwb/timesync/Version;->getMinor()I

    move-result v1

    if-le v0, v1, :cond_23

    .line 65
    return v2

    .line 67
    :cond_23
    invoke-virtual {p1}, Landroid/uwb/timesync/Version;->getMinor()I

    move-result v0

    invoke-virtual {p0}, Landroid/uwb/timesync/Version;->getMinor()I

    move-result v1

    if-ge v0, v1, :cond_2e

    .line 68
    return v3

    .line 70
    :cond_2e
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist describeContents()I
    .registers 2

    .line 125
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getMajor()I
    .registers 2

    .line 43
    iget v0, p0, Landroid/uwb/timesync/Version;->mMajor:I

    return v0
.end method

.method public blacklist getMinor()I
    .registers 2

    .line 47
    iget v0, p0, Landroid/uwb/timesync/Version;->mMinor:I

    return v0
.end method

.method public blacklist isEqualTo(Landroid/uwb/timesync/Version;)Z
    .registers 3
    .param p1, "other"    # Landroid/uwb/timesync/Version;

    .line 80
    invoke-virtual {p0, p1}, Landroid/uwb/timesync/Version;->compare(Landroid/uwb/timesync/Version;)I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist isGreaterThan(Landroid/uwb/timesync/Version;)Z
    .registers 3
    .param p1, "other"    # Landroid/uwb/timesync/Version;

    .line 100
    invoke-virtual {p0, p1}, Landroid/uwb/timesync/Version;->compare(Landroid/uwb/timesync/Version;)I

    move-result v0

    if-gez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist isLessThan(Landroid/uwb/timesync/Version;)Z
    .registers 3
    .param p1, "other"    # Landroid/uwb/timesync/Version;

    .line 90
    invoke-virtual {p0, p1}, Landroid/uwb/timesync/Version;->compare(Landroid/uwb/timesync/Version;)I

    move-result v0

    if-lez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 130
    iget v0, p0, Landroid/uwb/timesync/Version;->mMajor:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/uwb/timesync/Version;->mMinor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "v%d.%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 119
    iget v0, p0, Landroid/uwb/timesync/Version;->mMajor:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    iget v0, p0, Landroid/uwb/timesync/Version;->mMinor:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    return-void
.end method
