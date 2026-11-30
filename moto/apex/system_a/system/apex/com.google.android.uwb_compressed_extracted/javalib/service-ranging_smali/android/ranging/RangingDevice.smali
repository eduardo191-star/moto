.class public final Landroid/ranging/RangingDevice;
.super Ljava/lang/Object;
.source "RangingDevice.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mId:Ljava/util/UUID;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 62
    new-instance v0, Landroid/ranging/RangingDevice$1;

    invoke-direct {v0}, Landroid/ranging/RangingDevice$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 6

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 47
    new-instance p1, Ljava/util/UUID;

    invoke-direct {p1, v0, v1, v2, v3}, Ljava/util/UUID;-><init>(JJ)V

    iput-object p1, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/RangingDevice-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingDevice;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/RangingDevice$Builder;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-static {p1}, Landroid/ranging/RangingDevice$Builder;->-$$Nest$fgetmId(Landroid/ranging/RangingDevice$Builder;)Ljava/util/UUID;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/RangingDevice$Builder;Landroid/ranging/RangingDevice-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingDevice;-><init>(Landroid/ranging/RangingDevice$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 91
    instance-of v0, p1, Landroid/ranging/RangingDevice;

    if-eqz v0, :cond_11

    check-cast p1, Landroid/ranging/RangingDevice;

    .line 92
    iget-object p0, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    invoke-virtual {p1}, Landroid/ranging/RangingDevice;->getUuid()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public getUuid()Ljava/util/UUID;
    .registers 1

    .line 81
    iget-object p0, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 86
    iget-object p0, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingDevice{ "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 52
    iget-object p2, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    invoke-virtual {p2}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 53
    iget-object p0, p0, Landroid/ranging/RangingDevice;->mId:Ljava/util/UUID;

    invoke-virtual {p0}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    return-void
.end method
