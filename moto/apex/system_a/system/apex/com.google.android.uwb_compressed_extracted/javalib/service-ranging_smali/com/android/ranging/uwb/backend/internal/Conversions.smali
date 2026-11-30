.class abstract Lcom/android/ranging/uwb/backend/internal/Conversions;
.super Ljava/lang/Object;
.source "Conversions.java"


# direct methods
.method static convertAdapterStateReason(I)I
    .registers 3

    .line 0
    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    const/4 v1, 0x5

    if-eq p0, v1, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    return v0

    :cond_9
    const/4 p0, 0x1

    return p0
.end method

.method static convertToPosition(Landroid/uwb/RangingMeasurement;)Lcom/android/ranging/uwb/backend/internal/RangingPosition;
    .registers 24

    .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_64

    .line 72
    invoke-static/range {p0 .. p0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->isDlTdoaMeasurement(Landroid/uwb/RangingMeasurement;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 75
    invoke-virtual/range {p0 .. p0}, Landroid/uwb/RangingMeasurement;->getRangingMeasurementMetadata()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 74
    invoke-static {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getMessageControl()I

    move-result v1

    if-nez v1, :cond_1d

    return-object v3

    .line 80
    :cond_1d
    new-instance v4, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;

    .line 81
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getMessageType()I

    move-result v5

    .line 82
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getMessageControl()I

    move-result v6

    .line 83
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getBlockIndex()I

    move-result v7

    .line 84
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getRoundIndex()I

    move-result v8

    .line 85
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getNLoS()I

    move-result v9

    .line 86
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getTxTimestamp()J

    move-result-wide v10

    .line 87
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getRxTimestamp()J

    move-result-wide v12

    .line 88
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getAnchorCfo()F

    move-result v14

    .line 89
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getCfo()F

    move-result v15

    .line 90
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getInitiatorReplyTime()J

    move-result-wide v16

    .line 91
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getResponderReplyTime()J

    move-result-wide v18

    .line 92
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getInitiatorResponderTof()I

    move-result v20

    .line 93
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getAnchorLocation()[B

    move-result-object v21

    .line 94
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->getActiveRangingRounds()[B

    move-result-object v22

    invoke-direct/range {v4 .. v22}, Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;-><init>(IIIIIJJFFJJI[B[B)V

    const/4 v0, 0x0

    const-wide/16 v5, 0x0

    .line 97
    invoke-static {v5, v6, v5, v6, v0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->createMeasurement(DDZ)Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v0

    move-object v8, v4

    :goto_62
    move-object v5, v0

    goto :goto_79

    .line 99
    :cond_64
    invoke-virtual/range {p0 .. p0}, Landroid/uwb/RangingMeasurement;->getDistanceMeasurement()Landroid/uwb/DistanceMeasurement;

    move-result-object v0

    if-nez v0, :cond_6b

    return-object v3

    .line 104
    :cond_6b
    invoke-virtual {v0}, Landroid/uwb/DistanceMeasurement;->getMeters()D

    move-result-wide v4

    .line 105
    invoke-virtual {v0}, Landroid/uwb/DistanceMeasurement;->getConfidenceLevel()D

    move-result-wide v0

    .line 103
    invoke-static {v4, v5, v0, v1, v2}, Lcom/android/ranging/uwb/backend/internal/Conversions;->createMeasurement(DDZ)Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v0

    move-object v8, v3

    goto :goto_62

    .line 108
    :goto_79
    invoke-virtual/range {p0 .. p0}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v0

    if-eqz v0, :cond_b4

    .line 113
    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v1

    if-eqz v1, :cond_98

    .line 114
    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->isMeasurementAllZero(Landroid/uwb/AngleMeasurement;)Z

    move-result v4

    if-nez v4, :cond_98

    .line 117
    invoke-virtual {v1}, Landroid/uwb/AngleMeasurement;->getRadians()D

    move-result-wide v6

    .line 118
    invoke-virtual {v1}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v9

    .line 116
    invoke-static {v6, v7, v9, v10, v2}, Lcom/android/ranging/uwb/backend/internal/Conversions;->createMeasurement(DDZ)Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v1

    goto :goto_99

    :cond_98
    move-object v1, v3

    .line 121
    :goto_99
    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v0

    if-eqz v0, :cond_b1

    .line 122
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->isMeasurementAllZero(Landroid/uwb/AngleMeasurement;)Z

    move-result v4

    if-nez v4, :cond_b1

    .line 125
    invoke-virtual {v0}, Landroid/uwb/AngleMeasurement;->getRadians()D

    move-result-wide v3

    .line 126
    invoke-virtual {v0}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v6

    .line 124
    invoke-static {v3, v4, v6, v7, v2}, Lcom/android/ranging/uwb/backend/internal/Conversions;->createMeasurement(DDZ)Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    move-result-object v3

    :cond_b1
    move-object v6, v1

    move-object v7, v3

    goto :goto_b6

    :cond_b4
    move-object v6, v3

    move-object v7, v6

    .line 131
    :goto_b6
    new-instance v4, Lcom/android/ranging/uwb/backend/internal/RangingPosition;

    .line 136
    invoke-virtual/range {p0 .. p0}, Landroid/uwb/RangingMeasurement;->getElapsedRealtimeNanos()J

    move-result-wide v9

    .line 137
    invoke-virtual/range {p0 .. p0}, Landroid/uwb/RangingMeasurement;->getRssiDbm()I

    move-result v11

    .line 138
    invoke-virtual/range {p0 .. p0}, Landroid/uwb/RangingMeasurement;->getLineOfSight()I

    move-result v12

    invoke-direct/range {v4 .. v12}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;JII)V

    return-object v4
.end method

.method static convertUwbAddress(Lcom/android/ranging/uwb/backend/internal/UwbAddress;Z)Landroid/uwb/UwbAddress;
    .registers 2

    if-eqz p1, :cond_f

    .line 200
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->getReverseBytes([B)[B

    move-result-object p0

    invoke-static {p0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    return-object p0

    .line 201
    :cond_f
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method static convertUwbAddressList([Lcom/android/ranging/uwb/backend/internal/UwbAddress;Z)Ljava/util/List;
    .registers 6

    .line 206
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 207
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    aget-object v3, p0, v2

    .line 208
    invoke-static {v3, p1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->convertUwbAddress(Lcom/android/ranging/uwb/backend/internal/UwbAddress;Z)Landroid/uwb/UwbAddress;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_15
    return-object v0
.end method

.method private static createMeasurement(DDZ)Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;
    .registers 7

    const-wide v0, 0x3feccccccccccccdL    # 0.9

    cmpl-double v0, p2, v0

    if-lez v0, :cond_b

    const/4 p2, 0x2

    goto :goto_14

    :cond_b
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    cmpl-double p2, p2, v0

    if-lez p2, :cond_13

    const/4 p2, 0x1

    goto :goto_14

    :cond_13
    const/4 p2, 0x0

    .line 51
    :goto_14
    new-instance p3, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;

    double-to-float p0, p0

    invoke-direct {p3, p2, p0, p4}, Lcom/android/ranging/uwb/backend/internal/RangingMeasurement;-><init>(IFZ)V

    return-object p3
.end method

.method static getReverseBytes([B)[B
    .registers 4

    .line 214
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 215
    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_12

    .line 216
    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, v1

    aget-byte v2, p0, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_12
    return-object v0
.end method

.method public static isDlTdoaMeasurement(Landroid/uwb/RangingMeasurement;)Z
    .registers 4

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-gt v0, v1, :cond_8

    return v2

    .line 60
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Landroid/uwb/RangingMeasurement;->getRangingMeasurementMetadata()Landroid/os/PersistableBundle;

    move-result-object p0

    .line 59
    invoke-static {p0}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->isDlTDoAMeasurement(Landroid/os/PersistableBundle;)Z

    move-result p0
    :try_end_10
    .catch Ljava/lang/NoSuchMethodError; {:try_start_8 .. :try_end_10} :catch_11

    return p0

    :catch_11
    return v2
.end method

.method private static isMeasurementAllZero(Landroid/uwb/AngleMeasurement;)Z
    .registers 5

    .line 145
    invoke-virtual {p0}, Landroid/uwb/AngleMeasurement;->getRadians()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_1c

    .line 146
    invoke-virtual {p0}, Landroid/uwb/AngleMeasurement;->getErrorRadians()D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_1c

    .line 147
    invoke-virtual {p0}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v0

    cmpl-double p0, v0, v2

    if-nez p0, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method static toPeerDisconnectedReason(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    const/4 p0, 0x2

    return p0
.end method

.method static toRangingSuspendedReason(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    const/4 v1, 0x3

    if-ne p0, v1, :cond_5

    return v0

    :cond_5
    if-ne p0, v0, :cond_9

    const/4 p0, 0x4

    return p0

    :cond_9
    const/4 v0, 0x2

    if-ne p0, v0, :cond_d

    return v1

    :cond_d
    const/4 v1, 0x5

    if-ne p0, v1, :cond_11

    return v0

    :cond_11
    const/4 v0, 0x7

    if-ne p0, v0, :cond_15

    return v1

    :cond_15
    const/4 v0, 0x6

    if-ne p0, v0, :cond_19

    return v0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method
