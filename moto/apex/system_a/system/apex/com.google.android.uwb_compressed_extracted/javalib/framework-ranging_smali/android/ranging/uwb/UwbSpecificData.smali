.class public final Landroid/ranging/uwb/UwbSpecificData;
.super Ljava/lang/Object;
.source "UwbSpecificData.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/uwb/UwbSpecificData$Builder;,
        Landroid/ranging/uwb/UwbSpecificData$LineOfSight;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/uwb/UwbSpecificData;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist LOS:I = 0x0

.field public static final blacklist LOS_UNDETERMINED:I = 0xff

.field public static final blacklist NLOS:I = 0x1


# instance fields
.field private final blacklist mNonLineOfSight:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 77
    new-instance v0, Landroid/ranging/uwb/UwbSpecificData$1;

    invoke-direct {v0}, Landroid/ranging/uwb/UwbSpecificData$1;-><init>()V

    sput-object v0, Landroid/ranging/uwb/UwbSpecificData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    .line 74
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/uwb/UwbSpecificData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbSpecificData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/uwb/UwbSpecificData$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/uwb/UwbSpecificData$Builder;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-static {p1}, Landroid/ranging/uwb/UwbSpecificData$Builder;->-$$Nest$fgetmNonLineOfSight(Landroid/ranging/uwb/UwbSpecificData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    .line 70
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/uwb/UwbSpecificData$Builder;Landroid/ranging/uwb/UwbSpecificData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbSpecificData;-><init>(Landroid/ranging/uwb/UwbSpecificData$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 113
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 114
    :cond_4
    instance-of v1, p1, Landroid/ranging/uwb/UwbSpecificData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 115
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/ranging/uwb/UwbSpecificData;

    .line 116
    .local v1, "that":Landroid/ranging/uwb/UwbSpecificData;
    iget v3, p0, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    iget v4, v1, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    if-ne v3, v4, :cond_14

    goto :goto_15

    :cond_14
    move v0, v2

    :goto_15
    return v0
.end method

.method public blacklist getNonLineOfSight()I
    .registers 2

    .line 98
    iget v0, p0, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 121
    iget v0, p0, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UwbSpecificData: NonLineOfSight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 108
    iget v0, p0, Landroid/ranging/uwb/UwbSpecificData;->mNonLineOfSight:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 109
    return-void
.end method
