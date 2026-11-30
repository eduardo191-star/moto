.class public final Landroid/ranging/RangingData;
.super Ljava/lang/Object;
.source "RangingData.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/RangingData$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/RangingData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAzimuth:Landroid/ranging/RangingMeasurement;

.field private final blacklist mDelaySpreadMeters:D

.field private final blacklist mDetectedAttackLevel:B

.field private final blacklist mDistance:Landroid/ranging/RangingMeasurement;

.field private final blacklist mDistanceStdDevMeters:D

.field private final blacklist mElevation:Landroid/ranging/RangingMeasurement;

.field private final blacklist mRangingDataExtras:Landroid/ranging/RangingDataExtras;

.field private final blacklist mRangingTechnology:I

.field private final blacklist mRssi:I

.field private final blacklist mTimestamp:J

.field private final blacklist mVelocityMetersPerSec:D


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 95
    new-instance v0, Landroid/ranging/RangingData$1;

    invoke-direct {v0}, Landroid/ranging/RangingData$1;-><init>()V

    sput-object v0, Landroid/ranging/RangingData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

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

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingMeasurement;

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

    move-result-object v0

    check-cast v0, Landroid/ranging/RangingDataExtras;

    iput-object v0, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    .line 93
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/RangingData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/RangingData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/RangingData$Builder;)V
    .registers 6
    .param p1, "builder"    # Landroid/ranging/RangingData$Builder;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmDistance(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;

    move-result-object v0

    if-eqz v0, :cond_6e

    .line 57
    invoke-static {p1}, Landroid/ranging/RangingData$Builder;->-$$Nest$fgetmTimestamp(Landroid/ranging/RangingData$Builder;)J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-eqz v0, :cond_66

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

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    .line 74
    return-void

    .line 61
    :cond_5e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Missing required parameter: rangingTechnology"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :cond_66
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Missing required parameter: timestamp"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 55
    :cond_6e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Missing required parameter: distance"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/RangingData$Builder;Landroid/ranging/RangingData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/RangingData;-><init>(Landroid/ranging/RangingData$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 282
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 319
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 320
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_78

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_78

    .line 321
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/ranging/RangingData;

    .line 322
    .local v2, "that":Landroid/ranging/RangingData;
    iget v3, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    iget v4, v2, Landroid/ranging/RangingData;->mRangingTechnology:I

    if-ne v3, v4, :cond_76

    iget-wide v3, v2, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    iget-wide v5, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    .line 323
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_76

    iget v3, p0, Landroid/ranging/RangingData;->mRssi:I

    iget v4, v2, Landroid/ranging/RangingData;->mRssi:I

    if-ne v3, v4, :cond_76

    iget-wide v3, p0, Landroid/ranging/RangingData;->mTimestamp:J

    iget-wide v5, v2, Landroid/ranging/RangingData;->mTimestamp:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_76

    iget-wide v3, v2, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    iget-wide v5, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    .line 326
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_76

    iget-byte v3, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    iget-byte v4, v2, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    if-ne v3, v4, :cond_76

    iget-wide v3, v2, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    iget-wide v5, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    .line 328
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_76

    iget-object v3, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    iget-object v4, v2, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    .line 329
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_76

    iget-object v3, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    iget-object v4, v2, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    .line 330
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_76

    iget-object v3, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    iget-object v4, v2, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    .line 331
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_76

    iget-object v3, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    iget-object v4, v2, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    .line 332
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_76

    goto :goto_77

    :cond_76
    move v0, v1

    .line 322
    :goto_77
    return v0

    .line 320
    .end local v2    # "that":Landroid/ranging/RangingData;
    :cond_78
    :goto_78
    return v1
.end method

.method public whitelist getAzimuth()Landroid/ranging/RangingMeasurement;
    .registers 2

    .line 133
    iget-object v0, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    return-object v0
.end method

.method public blacklist getDelaySpreadMeters()D
    .registers 3

    .line 214
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    return-wide v0
.end method

.method public blacklist getDetectedAttackLevel()B
    .registers 2

    .line 235
    iget-byte v0, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    return v0
.end method

.method public whitelist getDistance()Landroid/ranging/RangingMeasurement;
    .registers 2

    .line 123
    iget-object v0, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    return-object v0
.end method

.method public whitelist getDistanceStandardDeviationMeters()D
    .registers 3

    .line 188
    invoke-virtual {p0}, Landroid/ranging/RangingData;->hasDistanceStandardDeviation()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 191
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    return-wide v0

    .line 189
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Distance Standard Deviation is not set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getElevation()Landroid/ranging/RangingMeasurement;
    .registers 2

    .line 143
    iget-object v0, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    return-object v0
.end method

.method public blacklist getRangingDataExtras()Landroid/ranging/RangingDataExtras;
    .registers 2

    .line 277
    iget-object v0, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    return-object v0
.end method

.method public whitelist getRangingTechnology()I
    .registers 2

    .line 113
    iget v0, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    return v0
.end method

.method public whitelist getRssi()I
    .registers 3

    .line 162
    invoke-virtual {p0}, Landroid/ranging/RangingData;->hasRssi()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 165
    iget v0, p0, Landroid/ranging/RangingData;->mRssi:I

    return v0

    .line 163
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "rssi is not set"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getTimestampMillis()J
    .registers 3

    .line 266
    iget-wide v0, p0, Landroid/ranging/RangingData;->mTimestamp:J

    return-wide v0
.end method

.method public blacklist getVelocityMetersPerSec()D
    .registers 3

    .line 256
    iget-wide v0, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    return-wide v0
.end method

.method public blacklist hasDelaySpread()Z
    .registers 3

    .line 201
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public blacklist hasDetectedAttackLevel()Z
    .registers 3

    .line 224
    iget-byte v0, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Byte;->compareUnsigned(BB)I

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public whitelist hasDistanceStandardDeviation()Z
    .registers 3

    .line 175
    iget-wide v0, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public whitelist hasRssi()Z
    .registers 3

    .line 152
    iget v0, p0, Landroid/ranging/RangingData;->mRssi:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasVelocity()Z
    .registers 3

    .line 245
    iget-wide v0, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public whitelist test-api hashCode()I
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

    move-result-object v0

    .line 337
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RangingData{mRangingTechnology="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/RangingData;->mRangingTechnology:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDistance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/RangingData;->mDistance:Landroid/ranging/RangingMeasurement;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDistanceStdDevMeters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/RangingData;->mDistanceStdDevMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAzimuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/RangingData;->mAzimuth:Landroid/ranging/RangingMeasurement;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mElevation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/RangingData;->mElevation:Landroid/ranging/RangingMeasurement;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/RangingData;->mRssi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/RangingData;->mTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDelaySpreadMeters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/RangingData;->mDelaySpreadMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDetectedAttackLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-byte v1, p0, Landroid/ranging/RangingData;->mDetectedAttackLevel:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mVelocityMetersPerSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/RangingData;->mVelocityMetersPerSec:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRangingDataExtras="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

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
    iget-object v0, p0, Landroid/ranging/RangingData;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 298
    return-void
.end method
