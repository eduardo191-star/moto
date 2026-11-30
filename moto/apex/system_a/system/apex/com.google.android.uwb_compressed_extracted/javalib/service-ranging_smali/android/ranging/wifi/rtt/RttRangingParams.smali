.class public final Landroid/ranging/wifi/rtt/RttRangingParams;
.super Ljava/lang/Object;
.source "RttRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mMatchFilter:[B

.field private final mPeriodicRangingHwFeatureEnabled:Z

.field private final mRangingUpdateRate:I

.field private final mServiceName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    new-instance v0, Landroid/ranging/wifi/rtt/RttRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/RttRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    iput-boolean p1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttRangingParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)V
    .registers 3

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->-$$Nest$fgetmServiceName(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    .line 132
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->-$$Nest$fgetmMatchFilter(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    .line 133
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->-$$Nest$fgetmRangingUpdateRate(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    .line 134
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->-$$Nest$fgetmPeriodicRangingHwFeatureEnabled(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;Landroid/ranging/wifi/rtt/RttRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttRangingParams;-><init>(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)V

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

    .line 236
    :cond_4
    instance-of v1, p1, Landroid/ranging/wifi/rtt/RttRangingParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    check-cast p1, Landroid/ranging/wifi/rtt/RttRangingParams;

    .line 237
    iget v1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    iget v3, p1, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    if-ne v1, v3, :cond_2c

    iget-boolean v1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    iget-boolean v3, p1, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    if-ne v1, v3, :cond_2c

    iget-object v1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    iget-object v3, p1, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    .line 239
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-object p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    iget-object p1, p1, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    .line 240
    invoke-static {p0, p1}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    return v0

    :cond_2c
    return v2
.end method

.method public getMatchFilter()[B
    .registers 1

    .line 103
    iget-object p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    return-object p0
.end method

.method public getRangingUpdateRate()I
    .registers 1

    .line 117
    iget p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    return p0
.end method

.method public getServiceName()Ljava/lang/String;
    .registers 1

    .line 91
    iget-object p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 248
    iget-object v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    iget-object v1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    .line 249
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 248
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isPeriodicRangingHwFeatureEnabled()Z
    .registers 1

    .line 127
    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttRangingParams{ mServiceName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mMatchFilter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    .line 222
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingUpdateRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPeriodicRangingHwFeatureEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 67
    iget-object p2, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mServiceName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 68
    iget-object p2, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mMatchFilter:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 69
    iget p2, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams;->mPeriodicRangingHwFeatureEnabled:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    return-void
.end method
