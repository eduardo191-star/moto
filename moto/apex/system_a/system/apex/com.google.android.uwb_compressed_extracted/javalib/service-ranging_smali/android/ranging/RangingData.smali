.class public final Landroid/ranging/RangingData;
.super Ljava/lang/Object;
.source "RangingData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mAzimuth:Landroid/ranging/RangingMeasurement;

.field private final mDelaySpreadMeters:D

.field private final mDetectedAttackLevel:B

.field private final mDistance:Landroid/ranging/RangingMeasurement;

.field private final mDistanceStdDevMeters:D

.field private final mElevation:Landroid/ranging/RangingMeasurement;

.field private final mRangingDataExtras:Landroid/ranging/RangingDataExtras;

.field private final mRangingTechnology:I

.field private final mRssi:I

.field private final mTimestamp:J

.field private final mVelocityMetersPerSec:D


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 95
    new-instance v0, Landroid/ranging/RangingData$1;

    invoke-direct {v0}, Landroid/ranging/RangingData$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    .line 78
    const-class v0, Landroid/ranging/RangingMeasurement;

    .line 79
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/RangingMeasurement;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingMeasurement;

    .line 78
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/ranging/RangingMeasurement;

    iput-object v0, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    .line 82
    const-class v0, Landroid/ranging/RangingMeasurement;

    .line 83
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/RangingMeasurement;

    .line 82
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingMeasurement;

    iput-object v0, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    .line 84
    const-class v0, Landroid/ranging/RangingMeasurement;

    .line 85
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/RangingMeasurement;

    .line 84
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingMeasurement;

    iput-object v0, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/RangingData;->mRssi:I

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mTimestamp:J

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    iput-byte v0, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    .line 91
    const-class v0, Landroid/ranging/RangingDataExtras;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/RangingDataExtras;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/RangingDataExtras;

    iput-object p1, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/RangingData-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/RangingData$Builder;)V
    .registers 6

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmDistance(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;

    move-result-object v0

    if-eqz v0, :cond_6c

    .line 57
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmTimestamp(Landroid/ranging/RangingData$Builder;)J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-eqz v0, :cond_65

    .line 60
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmRangingTechnology(Landroid/ranging/RangingData$Builder;)I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_5e

    .line 63
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmRangingTechnology(Landroid/ranging/RangingData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    .line 64
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmDistance(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    .line 65
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmDistanceStdDevMeters(Landroid/ranging/RangingData$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    .line 66
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmAzimuth(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    .line 67
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmElevation(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    .line 68
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmRssi(Landroid/ranging/RangingData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/RangingData;->mRssi:I

    .line 69
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmTimestamp(Landroid/ranging/RangingData$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mTimestamp:J

    .line 70
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmDelaySpreadMeters(Landroid/ranging/RangingData$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    .line 71
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmDetectedAttackLevel(Landroid/ranging/RangingData$Builder;)B

    move-result v0

    iput-byte v0, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    .line 72
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmVelocityMetersPerSec(Landroid/ranging/RangingData$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    .line 73
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmRangingDataExtras(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingDataExtras;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    return-void

    .line 61
    :cond_5e
    const-string p0, "Missing required parameter: rangingTechnology"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 58
    :cond_65
    const-string p0, "Missing required parameter: timestamp"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 55
    :cond_6c
    const-string p0, "Missing required parameter: distance"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method synthetic constructor <init>(Landroid/ranging/RangingData$Builder;Landroid/ranging/RangingData-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/RangingData;-><init>(Landroid/ranging/RangingData$Builder;)V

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
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_73

    .line 320
    const-class v2, Landroid/ranging/RangingData;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_73

    .line 321
    :cond_10
    check-cast p1, Landroid/ranging/RangingData;

    .line 322
    iget v2, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    iget v3, p1, Landroid/ranging/RangingData;->mRangingTechnology:I

    if-ne v2, v3, :cond_73

    iget-wide v2, p1, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    iget-wide v4, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    .line 323
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result v2

    if-nez v2, :cond_73

    iget v2, p0, Landroid/ranging/RangingData;->mRssi:I

    iget v3, p1, Landroid/ranging/RangingData;->mRssi:I

    if-ne v2, v3, :cond_73

    iget-wide v2, p0, Landroid/ranging/RangingData;->mTimestamp:J

    iget-wide v4, p1, Landroid/ranging/RangingData;->mTimestamp:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_73

    iget-wide v2, p1, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    iget-wide v4, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    .line 326
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result v2

    if-nez v2, :cond_73

    iget-byte v2, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    iget-byte v3, p1, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    if-ne v2, v3, :cond_73

    iget-wide v2, p1, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    iget-wide v4, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    .line 328
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result v2

    if-nez v2, :cond_73

    iget-object v2, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    iget-object v3, p1, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    .line 329
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    iget-object v2, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    iget-object v3, p1, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    .line 330
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    iget-object v2, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    iget-object v3, p1, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    .line 331
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    iget-object p0, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    iget-object p1, p1, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    .line 332
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_73

    return v0

    :cond_73
    :goto_73
    return v1
.end method

.method public getAzimuth()Landroid/ranging/RangingMeasurement;
    .registers 1

    .line 133
    iget-object p0, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method public getDelaySpreadMeters()D
    .registers 3

    .line 214
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    return-wide v0
.end method

.method public getDistance()Landroid/ranging/RangingMeasurement;
    .registers 1

    .line 123
    iget-object p0, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method public getElevation()Landroid/ranging/RangingMeasurement;
    .registers 1

    .line 143
    iget-object p0, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method public getRangingTechnology()I
    .registers 1

    .line 113
    iget p0, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    return p0
.end method

.method public getRssi()I
    .registers 2

    .line 162
    invoke-virtual {p0}, Landroid/ranging/RangingData;->hasRssi()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 165
    iget p0, p0, Landroid/ranging/RangingData;->mRssi:I

    return p0

    .line 163
    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "rssi is not set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getTimestampMillis()J
    .registers 3

    .line 266
    iget-wide v0, p0, Landroid/ranging/RangingData;->mTimestamp:J

    return-wide v0
.end method

.method public hasDelaySpread()Z
    .registers 3

    .line 201
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hasRssi()Z
    .registers 2

    .line 152
    iget p0, p0, Landroid/ranging/RangingData;->mRssi:I

    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 13

    .line 337
    iget v0, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    iget-wide v3, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    iget-object v4, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    iget-object v5, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    iget v0, p0, Landroid/ranging/RangingData;->mRssi:I

    .line 338
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-wide v7, p0, Landroid/ranging/RangingData;->mTimestamp:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget-wide v8, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    iget-byte v0, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v9

    iget-wide v10, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    .line 339
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    iget-object v11, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    filled-new-array/range {v1 .. v11}, [Ljava/lang/Object;

    move-result-object p0

    .line 337
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingData{mRangingTechnology="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDistance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mDistanceStdDevMeters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", mAzimuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mElevation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/RangingData;->mRssi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/RangingData;->mTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mDelaySpreadMeters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", mDetectedAttackLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mVelocityMetersPerSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingDataExtras="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 287
    iget v0, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 288
    iget-object v0, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 289
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 290
    iget-object v0, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 291
    iget-object v0, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 292
    iget v0, p0, Landroid/ranging/RangingData;->mRssi:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 293
    iget-wide v0, p0, Landroid/ranging/RangingData;->mTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 294
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 295
    iget-byte v0, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 296
    iget-wide v0, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 297
    iget-object p0, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
