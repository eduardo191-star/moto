.class public Lcom/android/ranging/rtt/backend/RttRangingPosition;
.super Ljava/lang/Object;
.source "RttRangingPosition.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "com.android.ranging.rtt.backend.RttRangingPosition"


# instance fields
.field private mDistanceMeters:D

.field private mDistanceStdDevMeters:D

.field private mLci:[B

.field private mMeasurementBandwidth:I

.field private mMeasurementChannelFrequencyMHz:I

.field private mNumAttemptedMeasurements:I

.field private mNumSuccessfulMeasurements:I

.field private mRangingTimestampMillis:J

.field private mRssi:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/rtt/RangingResult;)V
    .registers 6

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getDistanceMm()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mDistanceMeters:D

    .line 47
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getDistanceStdDevMm()I

    move-result v0

    int-to-double v0, v0

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mDistanceStdDevMeters:D

    .line 48
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getNumSuccessfulMeasurements()I

    move-result v0

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mNumSuccessfulMeasurements:I

    .line 49
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getRssi()I

    move-result v0

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mRssi:I

    .line 52
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getRangingTimestampMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mRangingTimestampMillis:J

    .line 53
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getNumAttemptedMeasurements()I

    move-result v0

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mNumAttemptedMeasurements:I

    .line 54
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getMeasurementBandwidth()I

    move-result v0

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mMeasurementBandwidth:I

    .line 55
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getMeasurementChannelFrequencyMHz()I

    move-result v0

    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mMeasurementChannelFrequencyMHz:I

    .line 56
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getLci()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mLci:[B

    return-void
.end method


# virtual methods
.method public getAzimuth()Lcom/android/ranging/rtt/backend/RttRangingPosition$Azimuth;
    .registers 2

    .line 100
    sget-object p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->TAG:Ljava/lang/String;

    const-string v0, "Azimuth feature is not yet supported in WiFi RTT"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getDistanceMeters()D
    .registers 3

    .line 63
    iget-wide v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mDistanceMeters:D

    return-wide v0
.end method

.method public getDistanceStdDevMeters()D
    .registers 3

    .line 70
    iget-wide v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mDistanceStdDevMeters:D

    return-wide v0
.end method

.method public getElevation()Lcom/android/ranging/rtt/backend/RttRangingPosition$Elevation;
    .registers 2

    .line 110
    sget-object p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->TAG:Ljava/lang/String;

    const-string v0, "Elevation feature is not yet supported in WiFi RTT"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLci()[B
    .registers 1

    .line 145
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mLci:[B

    return-object p0
.end method

.method public getMeasurementBandwidth()I
    .registers 1

    .line 133
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mMeasurementBandwidth:I

    return p0
.end method

.method public getMeasurementChannelFrequencyMHz()I
    .registers 1

    .line 141
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mMeasurementChannelFrequencyMHz:I

    return p0
.end method

.method public getNumAttemptedMeasurements()I
    .registers 1

    .line 137
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mNumAttemptedMeasurements:I

    return p0
.end method

.method public getNumSuccessfulMeasurements()I
    .registers 1

    .line 77
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mNumSuccessfulMeasurements:I

    return p0
.end method

.method public getRangingTimestampMillis()J
    .registers 3

    .line 91
    iget-wide v0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mRangingTimestampMillis:J

    return-wide v0
.end method

.method public getRssiDbm()I
    .registers 1

    .line 84
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingPosition;->mRssi:I

    return p0
.end method
