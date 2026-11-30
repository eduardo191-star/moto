.class public final Landroid/ranging/DataNotificationConfig;
.super Ljava/lang/Object;
.source "DataNotificationConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mNotificationConfigType:I

.field private final mProximityFarCm:I

.field private final mProximityNearCm:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 52
    new-instance v0, Landroid/ranging/DataNotificationConfig$1;

    invoke-direct {v0}, Landroid/ranging/DataNotificationConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/DataNotificationConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/DataNotificationConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/DataNotificationConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/DataNotificationConfig$Builder;)V
    .registers 4

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    invoke-static {p1}, Landroid/ranging/DataNotificationConfig$Builder;->-$$Nest$fgetmProximityNearCm(Landroid/ranging/DataNotificationConfig$Builder;)I

    move-result v0

    invoke-static {p1}, Landroid/ranging/DataNotificationConfig$Builder;->-$$Nest$fgetmProximityFarCm(Landroid/ranging/DataNotificationConfig$Builder;)I

    move-result v1

    if-gt v0, v1, :cond_20

    .line 105
    invoke-static {p1}, Landroid/ranging/DataNotificationConfig$Builder;->-$$Nest$fgetmNotificationConfigType(Landroid/ranging/DataNotificationConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    .line 106
    invoke-static {p1}, Landroid/ranging/DataNotificationConfig$Builder;->-$$Nest$fgetmProximityNearCm(Landroid/ranging/DataNotificationConfig$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    .line 107
    invoke-static {p1}, Landroid/ranging/DataNotificationConfig$Builder;->-$$Nest$fgetmProximityFarCm(Landroid/ranging/DataNotificationConfig$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    return-void

    .line 102
    :cond_20
    const-string p0, "Ntf proximity near cannot be greater than Ntf proximity far"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method synthetic constructor <init>(Landroid/ranging/DataNotificationConfig$Builder;Landroid/ranging/DataNotificationConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/DataNotificationConfig;-><init>(Landroid/ranging/DataNotificationConfig$Builder;)V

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
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 217
    :cond_4
    instance-of v1, p1, Landroid/ranging/DataNotificationConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_1e

    check-cast p1, Landroid/ranging/DataNotificationConfig;

    .line 218
    iget v1, p0, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    iget v3, p1, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    if-ne v1, v3, :cond_1e

    iget v1, p0, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    iget v3, p1, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    if-ne v1, v3, :cond_1e

    iget p0, p0, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    iget p1, p1, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    if-ne p0, p1, :cond_1e

    return v0

    :cond_1e
    return v2
.end method

.method public getNotificationConfigType()I
    .registers 1

    .line 118
    iget p0, p0, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    return p0
.end method

.method public getProximityFarCm()I
    .registers 1

    .line 138
    iget p0, p0, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    return p0
.end method

.method public getProximityNearCm()I
    .registers 1

    .line 128
    iget p0, p0, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 228
    iget v0, p0, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DataNotificationConfig{ mNotificationConfigType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mProximityNearCm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mProximityFarCm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 71
    iget p2, p0, Landroid/ranging/DataNotificationConfig;->mNotificationConfigType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    iget p2, p0, Landroid/ranging/DataNotificationConfig;->mProximityNearCm:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 73
    iget p0, p0, Landroid/ranging/DataNotificationConfig;->mProximityFarCm:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
