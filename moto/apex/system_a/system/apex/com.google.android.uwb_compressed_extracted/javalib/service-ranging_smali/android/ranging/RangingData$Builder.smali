.class public final Landroid/ranging/RangingData$Builder;
.super Ljava/lang/Object;
.source "RangingData.java"


# instance fields
.field private mAzimuth:Landroid/ranging/RangingMeasurement;

.field private mDelaySpreadMeters:D

.field private mDetectedAttackLevel:B

.field private mDistance:Landroid/ranging/RangingMeasurement;

.field private mDistanceStdDevMeters:D

.field private mElevation:Landroid/ranging/RangingMeasurement;

.field private mRangingDataExtras:Landroid/ranging/RangingDataExtras;

.field private mRangingTechnology:I

.field private mRssi:I

.field private mTimestamp:J

.field private mVelocityMetersPerSec:D


# direct methods
.method static bridge synthetic -$$Nest$fgetmAzimuth(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingData$Builder;->mAzimuth:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDelaySpreadMeters(Landroid/ranging/RangingData$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/RangingData$Builder;->mDelaySpreadMeters:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmDetectedAttackLevel(Landroid/ranging/RangingData$Builder;)B
    .registers 1

    .line 0
    iget-byte p0, p0, Landroid/ranging/RangingData$Builder;->mDetectedAttackLevel:B

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDistance(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingData$Builder;->mDistance:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDistanceStdDevMeters(Landroid/ranging/RangingData$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/RangingData$Builder;->mDistanceStdDevMeters:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmElevation(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingMeasurement;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingData$Builder;->mElevation:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingDataExtras(Landroid/ranging/RangingData$Builder;)Landroid/ranging/RangingDataExtras;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingData$Builder;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingTechnology(Landroid/ranging/RangingData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/RangingData$Builder;->mRangingTechnology:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRssi(Landroid/ranging/RangingData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/RangingData$Builder;->mRssi:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTimestamp(Landroid/ranging/RangingData$Builder;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/RangingData$Builder;->mTimestamp:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmVelocityMetersPerSec(Landroid/ranging/RangingData$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/RangingData$Builder;->mVelocityMetersPerSec:D

    return-wide v0
.end method

.method public constructor <init>()V
    .registers 7

    .line 347
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x80000000

    .line 348
    iput v0, p0, Landroid/ranging/RangingData$Builder;->mRangingTechnology:I

    const/4 v1, 0x0

    .line 349
    iput-object v1, p0, Landroid/ranging/RangingData$Builder;->mDistance:Landroid/ranging/RangingMeasurement;

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    .line 350
    iput-wide v2, p0, Landroid/ranging/RangingData$Builder;->mDistanceStdDevMeters:D

    .line 351
    iput-object v1, p0, Landroid/ranging/RangingData$Builder;->mAzimuth:Landroid/ranging/RangingMeasurement;

    .line 352
    iput-object v1, p0, Landroid/ranging/RangingData$Builder;->mElevation:Landroid/ranging/RangingMeasurement;

    .line 353
    iput v0, p0, Landroid/ranging/RangingData$Builder;->mRssi:I

    const-wide/high16 v4, -0x8000000000000000L

    .line 354
    iput-wide v4, p0, Landroid/ranging/RangingData$Builder;->mTimestamp:J

    .line 355
    iput-wide v2, p0, Landroid/ranging/RangingData$Builder;->mDelaySpreadMeters:D

    const/4 v0, -0x1

    .line 356
    iput-byte v0, p0, Landroid/ranging/RangingData$Builder;->mDetectedAttackLevel:B

    .line 357
    iput-wide v2, p0, Landroid/ranging/RangingData$Builder;->mVelocityMetersPerSec:D

    .line 358
    iput-object v1, p0, Landroid/ranging/RangingData$Builder;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/RangingData;
    .registers 3

    .line 525
    new-instance v0, Landroid/ranging/RangingData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/RangingData;-><init>(Landroid/ranging/RangingData$Builder;Landroid/ranging/RangingData-IA;)V

    return-object v0
.end method

.method public setAzimuth(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;
    .registers 2

    .line 396
    iput-object p1, p0, Landroid/ranging/RangingData$Builder;->mAzimuth:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method public setDelaySpreadMeters(D)Landroid/ranging/RangingData$Builder;
    .registers 5

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_9

    .line 472
    iput-wide p1, p0, Landroid/ranging/RangingData$Builder;->mDelaySpreadMeters:D

    return-object p0

    .line 470
    :cond_9
    const-string p0, "Delay spread meters must be >= 0"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setDetectedAttackLevel(B)Landroid/ranging/RangingData$Builder;
    .registers 2

    .line 488
    iput-byte p1, p0, Landroid/ranging/RangingData$Builder;->mDetectedAttackLevel:B

    return-object p0
.end method

.method public setDistance(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;
    .registers 2

    .line 382
    iput-object p1, p0, Landroid/ranging/RangingData$Builder;->mDistance:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method public setDistanceStandardDeviation(D)Landroid/ranging/RangingData$Builder;
    .registers 5

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_9

    .line 452
    iput-wide p1, p0, Landroid/ranging/RangingData$Builder;->mDistanceStdDevMeters:D

    return-object p0

    .line 450
    :cond_9
    const-string p0, "Std Dev meters must be >= 0"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setElevation(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;
    .registers 2

    .line 410
    iput-object p1, p0, Landroid/ranging/RangingData$Builder;->mElevation:Landroid/ranging/RangingMeasurement;

    return-object p0
.end method

.method public setRangingDataExtras(Landroid/ranging/RangingDataExtras;)Landroid/ranging/RangingData$Builder;
    .registers 2

    .line 514
    iput-object p1, p0, Landroid/ranging/RangingData$Builder;->mRangingDataExtras:Landroid/ranging/RangingDataExtras;

    return-object p0
.end method

.method public setRangingTechnology(I)Landroid/ranging/RangingData$Builder;
    .registers 2

    .line 368
    iput p1, p0, Landroid/ranging/RangingData$Builder;->mRangingTechnology:I

    return-object p0
.end method

.method public setRssi(I)Landroid/ranging/RangingData$Builder;
    .registers 2

    .line 422
    iput p1, p0, Landroid/ranging/RangingData$Builder;->mRssi:I

    return-object p0
.end method

.method public setTimestampMillis(J)Landroid/ranging/RangingData$Builder;
    .registers 3

    .line 434
    iput-wide p1, p0, Landroid/ranging/RangingData$Builder;->mTimestamp:J

    return-object p0
.end method

.method public setVelocityMetersPerSec(D)Landroid/ranging/RangingData$Builder;
    .registers 3

    .line 502
    iput-wide p1, p0, Landroid/ranging/RangingData$Builder;->mVelocityMetersPerSec:D

    return-object p0
.end method
