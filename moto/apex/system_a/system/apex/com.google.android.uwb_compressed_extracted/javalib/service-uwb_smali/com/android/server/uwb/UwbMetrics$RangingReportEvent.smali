.class Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;
.super Ljava/lang/Object;
.source "UwbMetrics.java"


# instance fields
.field private mAzimuthDegree:I

.field private mAzimuthFom:I

.field private mDistanceCm:I

.field private mElevationDegree:I

.field private mElevationFom:I

.field private mFilteredAzimuthDegree:I

.field private mFilteredAzimuthFom:I

.field private mFilteredDistanceCm:I

.field private mFilteredElevationDegree:I

.field private mFilteredElevationFom:I

.field private mIsStatusOk:Z

.field private mNlos:I

.field private mRangingType:I

.field private mRssiDbm:I

.field private mSessionId:I

.field private mWallClockMillis:J

.field final synthetic this$0:Lcom/android/server/uwb/UwbMetrics;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAzimuthDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthDegree:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAzimuthFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthFom:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDistanceCm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mDistanceCm:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmElevationDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationDegree:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmElevationFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationFom:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilteredAzimuthDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredAzimuthDegree:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilteredAzimuthFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredAzimuthFom:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilteredDistanceCm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredDistanceCm:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilteredElevationDegree(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredElevationDegree:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilteredElevationFom(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredElevationFom:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsStatusOk(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mIsStatusOk:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNlos(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mNlos:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingType(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRangingType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRssiDbm(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRssiDbm:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmSessionId(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mSessionId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$maddFilteredResults(Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;Landroid/uwb/RangingMeasurement;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->addFilteredResults(Landroid/uwb/RangingMeasurement;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;)V
    .registers 5

    .line 321
    iput-object p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0xffff

    .line 294
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mDistanceCm:I

    const/16 v1, -0x80

    .line 299
    iput v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRssiDbm:I

    .line 301
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredDistanceCm:I

    .line 306
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbMetrics;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mWallClockMillis:J

    .line 322
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getNLoS()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$mconvertNlos(Lcom/android/server/uwb/UwbMetrics;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mNlos:I

    .line 323
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaAzimuth()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthDegree:I

    .line 324
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaAzimuthFom()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthFom:I

    .line 325
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaElevation()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationDegree:I

    .line 326
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaElevationFom()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationFom:I

    .line 327
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getRssi()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRssiDbm:I

    const/4 p1, 0x3

    .line 328
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRangingType:I

    .line 329
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getStatus()I

    move-result p1

    if-nez p1, :cond_4f

    const/4 p1, 0x1

    goto :goto_50

    :cond_4f
    const/4 p1, 0x0

    :goto_50
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mIsStatusOk:Z

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V
    .registers 5

    .line 332
    iput-object p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0xffff

    .line 294
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mDistanceCm:I

    const/16 v1, -0x80

    .line 299
    iput v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRssiDbm:I

    .line 301
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredDistanceCm:I

    .line 306
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbMetrics;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mWallClockMillis:J

    .line 333
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getNLoS()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$mconvertNlos(Lcom/android/server/uwb/UwbMetrics;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mNlos:I

    .line 334
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaAzimuth()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthDegree:I

    .line 335
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaAzimuthFom()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthFom:I

    .line 336
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaElevation()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationDegree:I

    .line 337
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaElevationFom()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationFom:I

    const/4 p1, 0x4

    .line 338
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRangingType:I

    .line 339
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getRangingStatus()I

    move-result p1

    if-nez p1, :cond_49

    const/4 p1, 0x1

    goto :goto_4a

    :cond_49
    const/4 p1, 0x0

    :goto_4a
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mIsStatusOk:Z

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/data/UwbTwoWayMeasurement;)V
    .registers 5

    .line 309
    iput-object p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0xffff

    .line 294
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mDistanceCm:I

    const/16 v1, -0x80

    .line 299
    iput v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRssiDbm:I

    .line 301
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredDistanceCm:I

    .line 306
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbMetrics;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mWallClockMillis:J

    .line 310
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getNLoS()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$mconvertNlos(Lcom/android/server/uwb/UwbMetrics;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mNlos:I

    .line 311
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getDistance()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mDistanceCm:I

    .line 312
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaAzimuth()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthDegree:I

    .line 313
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaAzimuthFom()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthFom:I

    .line 314
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaElevation()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationDegree:I

    .line 315
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaElevationFom()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationFom:I

    .line 316
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getRssi()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRssiDbm:I

    const/4 p1, 0x2

    .line 317
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRangingType:I

    .line 318
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->isStatusCodeOk()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mIsStatusOk:Z

    return-void
.end method

.method private addFilteredResults(Landroid/uwb/RangingMeasurement;)V
    .registers 7

    if-nez p1, :cond_3

    goto :goto_63

    .line 346
    :cond_3
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getDistanceMeasurement()Landroid/uwb/DistanceMeasurement;

    move-result-object v0

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    if-eqz v0, :cond_17

    .line 348
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getDistanceMeasurement()Landroid/uwb/DistanceMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/DistanceMeasurement;->getMeters()D

    move-result-wide v3

    mul-double/2addr v3, v1

    double-to-int v0, v3

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredDistanceCm:I

    .line 350
    :cond_17
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v0

    if-eqz v0, :cond_63

    .line 352
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/AngleMeasurement;->getRadians()D

    move-result-wide v3

    .line 351
    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    double-to-int v0, v3

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredAzimuthDegree:I

    .line 354
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v0

    .line 355
    invoke-virtual {v0}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v3

    mul-double/2addr v3, v1

    double-to-int v0, v3

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredAzimuthFom:I

    .line 357
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/AngleMeasurement;->getRadians()D

    move-result-wide v3

    .line 356
    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    double-to-int v0, v3

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredElevationDegree:I

    .line 359
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object p1

    invoke-virtual {p1}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object p1

    .line 360
    invoke-virtual {p1}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v3

    mul-double/2addr v3, v1

    double-to-int p1, v3

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredElevationFom:I

    :cond_63
    :goto_63
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 10

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "time="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 368
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 369
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-static {v1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmLock(Lcom/android/server/uwb/UwbMetrics;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 370
    :try_start_12
    iget-wide v3, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mWallClockMillis:J

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 371
    iget-wide v3, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mWallClockMillis:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_26

    const-string v2, "            <null>"

    goto :goto_35

    :catchall_22
    move-exception v0

    move-object p0, v0

    goto/16 :goto_ca

    .line 372
    :cond_26
    const-string v8, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    move-object v6, v2

    move-object v7, v2

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v8, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 371
    :goto_35
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    const-string v2, ", sessionId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mSessionId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 374
    const-string v2, ", Nlos="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mNlos:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 375
    const-string v2, ", DistanceCm="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mDistanceCm:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 376
    const-string v2, ", AzimuthDegree="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthDegree:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 377
    const-string v2, ", AzimuthFom="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mAzimuthFom:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 378
    const-string v2, ", ElevationDegree="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationDegree:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 379
    const-string v2, ", ElevationFom="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mElevationFom:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 380
    const-string v2, ", RssiDbm="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRssiDbm:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 381
    const-string v2, ", FilteredDistanceCm="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredDistanceCm:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 382
    const-string v2, ", FilteredAzimuthDegree="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredAzimuthDegree:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 383
    const-string v2, ", FilteredAzimuthFom="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredAzimuthFom:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 384
    const-string v2, ", FilteredElevationDegree="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredElevationDegree:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 385
    const-string v2, ", FilteredElevationFom="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mFilteredElevationFom:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 386
    const-string v2, ", RangingType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingReportEvent;->mRangingType:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 387
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 388
    :goto_ca
    monitor-exit v1
    :try_end_cb
    .catchall {:try_start_12 .. :try_end_cb} :catchall_22

    throw p0
.end method
