.class public Lcom/android/ranging/uwb/backend/internal/RangingPosition;
.super Ljava/lang/Object;
.source "RangingPosition.java"


# instance fields
.field private final mAzimuth:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

.field private final mDistance:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

.field private final mDlTdoaMeasurement:Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;

.field private final mElapsedRealtimeNanos:J

.field private final mElevation:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

.field private final mNlos:I

.field private final mRssi:I


# direct methods
.method public constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;JII)V
    .registers 9

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mDistance:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    .line 64
    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mAzimuth:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    .line 65
    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mElevation:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    .line 66
    iput-object p4, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mDlTdoaMeasurement:Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;

    .line 67
    iput-wide p5, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mElapsedRealtimeNanos:J

    .line 68
    iput p7, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mRssi:I

    .line 69
    iput p8, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mNlos:I

    return-void
.end method


# virtual methods
.method public getAzimuth()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;
    .registers 1

    .line 82
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mAzimuth:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    return-object p0
.end method

.method public getDistance()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;
    .registers 1

    .line 74
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mDistance:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    return-object p0
.end method

.method public getDlTdoaMeasurement()Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;
    .registers 1

    .line 109
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mDlTdoaMeasurement:Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;

    return-object p0
.end method

.method public getElapsedRealtimeNanos()J
    .registers 3

    .line 95
    iget-wide v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mElapsedRealtimeNanos:J

    return-wide v0
.end method

.method public getElevation()Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mElevation:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    return-object p0
.end method

.method public getNlos()I
    .registers 1

    .line 113
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mNlos:I

    return p0
.end method

.method public getRssiDbm()I
    .registers 1

    .line 101
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mRssi:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 118
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mElapsedRealtimeNanos:J

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    .line 122
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mDistance:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    .line 123
    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->getValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 119
    const-string v2, "elapsedRealtime (ms) %d | distance (m) %f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 124
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mAzimuth:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    if-eqz v2, :cond_3a

    .line 125
    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->getValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | azimuth: %f"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 127
    :cond_3a
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mElevation:Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    if-eqz v2, :cond_54

    .line 128
    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;->getValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | elevation: %f"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 130
    :cond_54
    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mRssi:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " | rssi: %d"

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 131
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mDlTdoaMeasurement:Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;

    if-eqz v2, :cond_7a

    .line 132
    const-string v3, " | dlTdoa: %s"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 134
    :cond_7a
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->mNlos:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, " | nLos: %d"

    invoke-static {v0, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
