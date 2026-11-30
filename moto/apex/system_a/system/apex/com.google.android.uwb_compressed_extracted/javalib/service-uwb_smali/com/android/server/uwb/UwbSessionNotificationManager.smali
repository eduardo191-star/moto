.class public Lcom/android/server/uwb/UwbSessionNotificationManager;
.super Ljava/lang/Object;
.source "UwbSessionNotificationManager.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private static buildDistanceMeasurement(I)Landroid/uwb/DistanceMeasurement;
    .registers 6

    .line 1059
    new-instance v0, Landroid/uwb/DistanceMeasurement$Builder;

    invoke-direct {v0}, Landroid/uwb/DistanceMeasurement$Builder;-><init>()V

    int-to-double v1, p0

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    div-double/2addr v1, v3

    .line 1060
    invoke-virtual {v0, v1, v2}, Landroid/uwb/DistanceMeasurement$Builder;->setMeters(D)Landroid/uwb/DistanceMeasurement$Builder;

    move-result-object p0

    const-wide/16 v0, 0x0

    .line 1061
    invoke-virtual {p0, v0, v1}, Landroid/uwb/DistanceMeasurement$Builder;->setErrorMeters(D)Landroid/uwb/DistanceMeasurement$Builder;

    move-result-object p0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 1063
    invoke-virtual {p0, v0, v1}, Landroid/uwb/DistanceMeasurement$Builder;->setConfidenceLevel(D)Landroid/uwb/DistanceMeasurement$Builder;

    move-result-object p0

    .line 1064
    invoke-virtual {p0}, Landroid/uwb/DistanceMeasurement$Builder;->build()Landroid/uwb/DistanceMeasurement;

    move-result-object p0

    return-object p0
.end method

.method private static buildRangingMeasurement([BIJI)Landroid/uwb/RangingMeasurement$Builder;
    .registers 6

    .line 1051
    new-instance v0, Landroid/uwb/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/uwb/RangingMeasurement$Builder;-><init>()V

    .line 1052
    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->getComputedMacAddress([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/uwb/RangingMeasurement$Builder;->setRemoteDeviceAddress(Landroid/uwb/UwbAddress;)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object p0

    .line 1053
    invoke-virtual {p0, p1}, Landroid/uwb/RangingMeasurement$Builder;->setStatus(I)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object p0

    .line 1054
    invoke-virtual {p0, p2, p3}, Landroid/uwb/RangingMeasurement$Builder;->setElapsedRealtimeNanos(J)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object p0

    .line 1055
    invoke-virtual {p0, p4}, Landroid/uwb/RangingMeasurement$Builder;->setLineOfSight(I)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object p0

    return-object p0
.end method

.method private static computeAngleOfArrivalMeasurement(ZZFIFI)Landroid/uwb/AngleOfArrivalMeasurement;
    .registers 16

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    if-eqz p0, :cond_1a

    .line 1035
    new-instance v2, Landroid/uwb/AngleMeasurement;

    invoke-static {p2}, Lcom/android/server/uwb/util/UwbUtil;->degreeToRadian(F)F

    move-result p0

    float-to-double v3, p0

    int-to-double p2, p3

    div-double v7, p2, v0

    const-wide/16 v5, 0x0

    invoke-direct/range {v2 .. v8}, Landroid/uwb/AngleMeasurement;-><init>(DDD)V

    goto :goto_26

    .line 1037
    :cond_1a
    new-instance v3, Landroid/uwb/AngleMeasurement;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v4, 0x0

    invoke-direct/range {v3 .. v9}, Landroid/uwb/AngleMeasurement;-><init>(DDD)V

    move-object v2, v3

    .line 1038
    :goto_26
    new-instance p0, Landroid/uwb/AngleOfArrivalMeasurement$Builder;

    invoke-direct {p0, v2}, Landroid/uwb/AngleOfArrivalMeasurement$Builder;-><init>(Landroid/uwb/AngleMeasurement;)V

    if-eqz p1, :cond_3f

    .line 1041
    new-instance v3, Landroid/uwb/AngleMeasurement;

    .line 1042
    invoke-static {p4}, Lcom/android/server/uwb/util/UwbUtil;->degreeToRadian(F)F

    move-result p1

    float-to-double v4, p1

    int-to-double p1, p5

    div-double v8, p1, v0

    const-wide/16 v6, 0x0

    invoke-direct/range {v3 .. v9}, Landroid/uwb/AngleMeasurement;-><init>(DDD)V

    .line 1043
    invoke-virtual {p0, v3}, Landroid/uwb/AngleOfArrivalMeasurement$Builder;->setAltitude(Landroid/uwb/AngleMeasurement;)Landroid/uwb/AngleOfArrivalMeasurement$Builder;

    .line 1046
    :cond_3f
    invoke-virtual {p0}, Landroid/uwb/AngleOfArrivalMeasurement$Builder;->build()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object p0

    return-object p0
.end method

.method private static getComputedMacAddress([B)Landroid/uwb/UwbAddress;
    .registers 2

    .line 1068
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_f

    .line 1069
    invoke-static {p0}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object p0

    invoke-static {p0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    return-object p0

    .line 1071
    :cond_f
    invoke-static {p0}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method private static getRadarData(Lcom/android/server/uwb/data/UwbRadarData;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;
    .registers 8

    .line 797
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;-><init>()V

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->statusCode:I

    .line 799
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarDataType:I

    .line 800
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->setRadarDataType(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->samplesPerSweep:I

    .line 801
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->bitsPerSample:I

    .line 802
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->sweepOffset:I

    .line 803
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;

    move-result-object v0

    .line 804
    iget v1, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarDataType:I

    if-nez v1, :cond_56

    .line 805
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbRadarData;->radarSweepData:[Lcom/android/server/uwb/data/UwbRadarSweepData;

    array-length v1, p0

    const/4 v2, 0x0

    :goto_2b
    if-ge v2, v1, :cond_56

    aget-object v3, p0, v2

    .line 806
    new-instance v4, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;

    invoke-direct {v4}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;-><init>()V

    iget-wide v5, v3, Lcom/android/server/uwb/data/UwbRadarSweepData;->sequenceNumber:J

    .line 808
    invoke-virtual {v4, v5, v6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->setSequenceNumber(J)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;

    move-result-object v4

    iget-wide v5, v3, Lcom/android/server/uwb/data/UwbRadarSweepData;->timestamp:J

    .line 809
    invoke-virtual {v4, v5, v6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->setTimestamp(J)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;

    move-result-object v4

    iget-object v5, v3, Lcom/android/server/uwb/data/UwbRadarSweepData;->vendorSpecificData:[B

    .line 810
    invoke-virtual {v4, v5}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->setVendorSpecificData([B)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;

    move-result-object v4

    iget-object v3, v3, Lcom/android/server/uwb/data/UwbRadarSweepData;->sampleData:[B

    .line 811
    invoke-virtual {v4, v3}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->setSampleData([B)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;

    move-result-object v3

    .line 812
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;

    move-result-object v3

    .line 806
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->addSweepData(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 815
    :cond_56
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;

    move-result-object p0

    return-object p0
.end method

.method private static getRangingReport(Lcom/android/server/uwb/data/UwbRangingData;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;JLcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/uwb/RangingReport;
    .registers 24

    move-object/from16 v0, p1

    move-wide/from16 v1, p3

    .line 821
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x3

    const/4 v6, 0x1

    if-eq v3, v6, :cond_1b

    .line 822
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v3

    if-eq v3, v5, :cond_1b

    .line 824
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v3

    if-eq v3, v4, :cond_1b

    const/4 v0, 0x0

    return-object v0

    .line 835
    :cond_1b
    const-string v3, "fira"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v7, 0x0

    if-eqz v3, :cond_6b

    .line 836
    move-object/from16 v0, p2

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 837
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionId()I

    move-result v3

    int-to-long v8, v3

    .line 838
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getAoaResultRequest()I

    move-result v3

    if-eqz v3, :cond_4e

    if-eq v3, v6, :cond_4b

    if-eq v3, v4, :cond_48

    if-eq v3, v5, :cond_45

    const/16 v10, 0xf0

    if-ne v3, v10, :cond_3e

    goto :goto_4b

    .line 857
    :cond_3e
    const-string v0, "Invalid AOA result req"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    :cond_45
    move v10, v6

    move v3, v7

    goto :goto_50

    :cond_48
    move v3, v6

    move v10, v7

    goto :goto_50

    :cond_4b
    :goto_4b
    move v3, v6

    :goto_4c
    move v10, v3

    goto :goto_50

    :cond_4e
    move v3, v7

    goto :goto_4c

    .line 859
    :goto_50
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasRangingResultReportMessage()Z

    move-result v11

    if-eqz v11, :cond_64

    .line 860
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasAngleOfArrivalAzimuthReport()Z

    move-result v11

    .line 863
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasAngleOfArrivalElevationReport()Z

    move-result v0

    if-eqz v0, :cond_62

    move v0, v6

    goto :goto_66

    :cond_62
    move v0, v7

    goto :goto_66

    :cond_64
    move v0, v7

    move v11, v0

    :goto_66
    move v12, v3

    move v13, v10

    move v10, v11

    move v11, v0

    goto :goto_95

    .line 867
    :cond_6b
    const-string v3, "ccc"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_81

    .line 868
    move-object/from16 v0, p2

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    .line 869
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getSessionId()I

    move-result v0

    :goto_7b
    int-to-long v8, v0

    :goto_7c
    move v12, v6

    move v13, v12

    move v10, v7

    move v11, v10

    goto :goto_95

    .line 870
    :cond_81
    const-string v3, "aliro"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_92

    .line 871
    move-object/from16 v0, p2

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    .line 872
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getSessionId()I

    move-result v0

    goto :goto_7b

    :cond_92
    const-wide/16 v8, 0x0

    goto :goto_7c

    .line 877
    :goto_95
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;-><init>()V

    .line 878
    invoke-virtual {v0, v8, v9}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;

    move-result-object v0

    .line 879
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRawNtfData()[B

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;->setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;

    move-result-object v0

    .line 880
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;

    move-result-object v0

    .line 881
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RangingReportMetadata;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 882
    new-instance v3, Landroid/uwb/RangingReport$Builder;

    invoke-direct {v3}, Landroid/uwb/RangingReport$Builder;-><init>()V

    .line 883
    invoke-virtual {v3, v0}, Landroid/uwb/RangingReport$Builder;->addRangingReportMetadata(Landroid/os/PersistableBundle;)Landroid/uwb/RangingReport$Builder;

    move-result-object v0

    .line 885
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v3

    if-ne v3, v6, :cond_17f

    .line 887
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 888
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingTwoWayMeasures()[Lcom/android/server/uwb/data/UwbTwoWayMeasurement;

    move-result-object v4

    .line 889
    :goto_c6
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getNoOfRangingMeasures()I

    move-result v5

    if-ge v7, v5, :cond_17a

    .line 890
    aget-object v5, v4, v7

    invoke-virtual {v5}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->convertStatusCode()I

    move-result v5

    .line 892
    aget-object v6, v4, v7

    .line 893
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getMacAddress()[B

    move-result-object v6

    aget-object v8, v4, v7

    .line 894
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getNLoS()I

    move-result v8

    .line 892
    invoke-static {v6, v5, v1, v2, v8}, Lcom/android/server/uwb/UwbSessionNotificationManager;->buildRangingMeasurement([BIJI)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object v5

    .line 895
    aget-object v6, v4, v7

    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getRssi()I

    move-result v6

    if-gez v6, :cond_ed

    .line 897
    invoke-virtual {v5, v6}, Landroid/uwb/RangingMeasurement$Builder;->setRssiDbm(I)Landroid/uwb/RangingMeasurement$Builder;

    .line 901
    :cond_ed
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getHusPrimarySessionId()J

    move-result-wide v8

    .line 900
    invoke-virtual {v5, v8, v9}, Landroid/uwb/RangingMeasurement$Builder;->setHusPrimarySessionId(J)Landroid/uwb/RangingMeasurement$Builder;

    .line 902
    aget-object v6, v4, v7

    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->isStatusCodeOk()Z

    move-result v6

    if-eqz v6, :cond_14e

    .line 904
    aget-object v6, v4, v7

    .line 905
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getDistance()I

    move-result v6

    invoke-static {v6}, Lcom/android/server/uwb/UwbSessionNotificationManager;->buildDistanceMeasurement(I)Landroid/uwb/DistanceMeasurement;

    move-result-object v6

    .line 904
    invoke-virtual {v5, v6}, Landroid/uwb/RangingMeasurement$Builder;->setDistanceMeasurement(Landroid/uwb/DistanceMeasurement;)Landroid/uwb/RangingMeasurement$Builder;

    .line 908
    aget-object v6, v4, v7

    .line 911
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaAzimuth()F

    move-result v14

    aget-object v6, v4, v7

    .line 912
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaAzimuthFom()I

    move-result v15

    aget-object v6, v4, v7

    .line 913
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaElevation()F

    move-result v16

    aget-object v6, v4, v7

    .line 914
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaElevationFom()I

    move-result v17

    .line 909
    invoke-static/range {v12 .. v17}, Lcom/android/server/uwb/UwbSessionNotificationManager;->computeAngleOfArrivalMeasurement(ZZFIFI)Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v6

    move v8, v12

    move v9, v13

    if-eqz v6, :cond_12c

    .line 916
    invoke-virtual {v5, v6}, Landroid/uwb/RangingMeasurement$Builder;->setAngleOfArrivalMeasurement(Landroid/uwb/AngleOfArrivalMeasurement;)Landroid/uwb/RangingMeasurement$Builder;

    .line 921
    :cond_12c
    aget-object v6, v4, v7

    .line 924
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaDestAzimuth()F

    move-result v12

    aget-object v6, v4, v7

    .line 925
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaDestAzimuthFom()I

    move-result v13

    aget-object v6, v4, v7

    .line 926
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaDestElevation()F

    move-result v14

    aget-object v6, v4, v7

    .line 927
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getAoaDestElevationFom()I

    move-result v15

    .line 922
    invoke-static/range {v10 .. v15}, Lcom/android/server/uwb/UwbSessionNotificationManager;->computeAngleOfArrivalMeasurement(ZZFIFI)Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v6

    if-eqz v6, :cond_150

    .line 929
    invoke-virtual {v5, v6}, Landroid/uwb/RangingMeasurement$Builder;->setDestinationAngleOfArrivalMeasurement(Landroid/uwb/AngleOfArrivalMeasurement;)Landroid/uwb/RangingMeasurement$Builder;

    goto :goto_150

    :cond_14e
    move v8, v12

    move v9, v13

    .line 935
    :cond_150
    :goto_150
    new-instance v6, Landroid/os/PersistableBundle;

    invoke-direct {v6}, Landroid/os/PersistableBundle;-><init>()V

    .line 936
    invoke-virtual {v5, v6}, Landroid/uwb/RangingMeasurement$Builder;->setRangingMeasurementMetadata(Landroid/os/PersistableBundle;)Landroid/uwb/RangingMeasurement$Builder;

    .line 938
    aget-object v6, v4, v7

    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbTwoWayMeasurement;->getMacAddress()[B

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/uwb/UwbSessionNotificationManager;->getComputedMacAddress([B)Landroid/uwb/UwbAddress;

    move-result-object v6

    move-object/from16 v12, p5

    .line 939
    invoke-virtual {v12, v6}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getControlee(Landroid/uwb/UwbAddress;)Lcom/android/server/uwb/UwbControlee;

    move-result-object v6

    if-eqz v6, :cond_16d

    .line 941
    invoke-virtual {v6, v5}, Lcom/android/server/uwb/UwbControlee;->filterMeasurement(Landroid/uwb/RangingMeasurement$Builder;)V

    .line 944
    :cond_16d
    invoke-virtual {v5}, Landroid/uwb/RangingMeasurement$Builder;->build()Landroid/uwb/RangingMeasurement;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    move v12, v8

    move v13, v9

    goto/16 :goto_c6

    .line 947
    :cond_17a
    invoke-virtual {v0, v3}, Landroid/uwb/RangingReport$Builder;->addMeasurements(Ljava/util/List;)Landroid/uwb/RangingReport$Builder;

    goto/16 :goto_2d0

    :cond_17f
    move v8, v12

    move v9, v13

    .line 948
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v3

    if-ne v3, v5, :cond_1cb

    .line 950
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingOwrAoaMeasure()Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;

    move-result-object v3

    .line 952
    invoke-virtual {v3}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getRangingStatus()I

    move-result v4

    .line 954
    invoke-virtual {v3}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getMacAddress()[B

    move-result-object v5

    .line 955
    invoke-virtual {v3}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getNLoS()I

    move-result v6

    .line 953
    invoke-static {v5, v4, v1, v2, v6}, Lcom/android/server/uwb/UwbSessionNotificationManager;->buildRangingMeasurement([BIJI)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object v1

    if-nez v4, :cond_1c2

    .line 962
    invoke-virtual {v3}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaAzimuth()F

    move-result v2

    .line 963
    invoke-virtual {v3}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaAzimuthFom()I

    move-result v4

    .line 964
    invoke-virtual {v3}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaElevation()F

    move-result v5

    .line 965
    invoke-virtual {v3}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaElevationFom()I

    move-result v3

    move/from16 p2, v2

    move/from16 p5, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p0, v8

    move/from16 p1, v9

    .line 960
    invoke-static/range {p0 .. p5}, Lcom/android/server/uwb/UwbSessionNotificationManager;->computeAngleOfArrivalMeasurement(ZZFIFI)Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v2

    if-eqz v2, :cond_1c2

    .line 967
    invoke-virtual {v1, v2}, Landroid/uwb/RangingMeasurement$Builder;->setAngleOfArrivalMeasurement(Landroid/uwb/AngleOfArrivalMeasurement;)Landroid/uwb/RangingMeasurement$Builder;

    .line 972
    :cond_1c2
    invoke-virtual {v1}, Landroid/uwb/RangingMeasurement$Builder;->build()Landroid/uwb/RangingMeasurement;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/uwb/RangingReport$Builder;->addMeasurement(Landroid/uwb/RangingMeasurement;)Landroid/uwb/RangingReport$Builder;

    goto/16 :goto_2d0

    :cond_1cb
    move v12, v8

    move v13, v9

    .line 973
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getRangingMeasuresType()I

    move-result v3

    if-ne v3, v4, :cond_2d0

    .line 975
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 976
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getUwbDlTDoAMeasurements()[Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;

    move-result-object v4

    .line 977
    :goto_1dc
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/uwb/data/UwbRangingData;->getNoOfRangingMeasures()I

    move-result v5

    if-ge v7, v5, :cond_2cd

    .line 978
    aget-object v5, v4, v7

    invoke-virtual {v5}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getStatus()I

    move-result v5

    .line 980
    aget-object v6, v4, v7

    .line 981
    invoke-virtual {v6}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getMacAddress()[B

    move-result-object v6

    aget-object v8, v4, v7

    .line 982
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getNLoS()I

    move-result v8

    .line 980
    invoke-static {v6, v5, v1, v2, v8}, Lcom/android/server/uwb/UwbSessionNotificationManager;->buildRangingMeasurement([BIJI)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object v6

    .line 983
    aget-object v8, v4, v7

    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getRssi()I

    move-result v8

    if-gez v8, :cond_203

    .line 985
    invoke-virtual {v6, v8}, Landroid/uwb/RangingMeasurement$Builder;->setRssiDbm(I)Landroid/uwb/RangingMeasurement$Builder;

    :cond_203
    if-nez v5, :cond_226

    .line 988
    aget-object v5, v4, v7

    .line 991
    invoke-virtual {v5}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaAzimuth()F

    move-result v14

    aget-object v5, v4, v7

    .line 992
    invoke-virtual {v5}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaAzimuthFom()I

    move-result v15

    aget-object v5, v4, v7

    .line 993
    invoke-virtual {v5}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaElevation()F

    move-result v16

    aget-object v5, v4, v7

    .line 994
    invoke-virtual {v5}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAoaElevationFom()I

    move-result v17

    .line 989
    invoke-static/range {v12 .. v17}, Lcom/android/server/uwb/UwbSessionNotificationManager;->computeAngleOfArrivalMeasurement(ZZFIFI)Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v5

    if-eqz v5, :cond_226

    .line 996
    invoke-virtual {v6, v5}, Landroid/uwb/RangingMeasurement$Builder;->setAngleOfArrivalMeasurement(Landroid/uwb/AngleOfArrivalMeasurement;)Landroid/uwb/RangingMeasurement$Builder;

    .line 1000
    :cond_226
    new-instance v5, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    invoke-direct {v5}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;-><init>()V

    aget-object v8, v4, v7

    .line 1001
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getMessageType()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setMessageType(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1002
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getMessageControl()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setMessageControl(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1003
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getBlockIndex()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setBlockIndex(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1004
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getNLoS()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setNLoS(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1005
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getTxTimestamp()J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setTxTimestamp(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1006
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getRxTimestamp()J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setRxTimestamp(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1007
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAnchorCfo()F

    move-result v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setAnchorCfo(F)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1008
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getCfo()F

    move-result v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setCfo(F)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1009
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getInitiatorReplyTime()J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setInitiatorReplyTime(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1010
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getResponderReplyTime()J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setResponderReplyTime(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1012
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getInitiatorResponderTof()I

    move-result v8

    .line 1011
    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setInitiatorResponderTof(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1013
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getAnchorLocation()[B

    move-result-object v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setAnchorLocation([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1014
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getActiveRangingRounds()[B

    move-result-object v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setActiveRangingRounds([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    aget-object v8, v4, v7

    .line 1015
    invoke-virtual {v8}, Lcom/android/server/uwb/data/UwbDlTDoAMeasurement;->getRoundIndex()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->setRoundIndex(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;

    move-result-object v5

    .line 1016
    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;

    move-result-object v5

    .line 1018
    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoAMeasurement;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v5

    .line 1017
    invoke-virtual {v6, v5}, Landroid/uwb/RangingMeasurement$Builder;->setRangingMeasurementMetadata(Landroid/os/PersistableBundle;)Landroid/uwb/RangingMeasurement$Builder;

    .line 1020
    invoke-virtual {v6}, Landroid/uwb/RangingMeasurement$Builder;->build()Landroid/uwb/RangingMeasurement;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1dc

    .line 1023
    :cond_2cd
    invoke-virtual {v0, v3}, Landroid/uwb/RangingReport$Builder;->addMeasurements(Ljava/util/List;)Landroid/uwb/RangingReport$Builder;

    .line 1025
    :cond_2d0
    :goto_2d0
    invoke-virtual {v0}, Landroid/uwb/RangingReport$Builder;->build()Landroid/uwb/RangingReport;

    move-result-object v0

    return-object v0
.end method

.method private onRangingStoppedInternal(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILandroid/os/PersistableBundle;)V
    .registers 9

    .line 219
    const-string v0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v1

    .line 220
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v2

    .line 221
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "rftest"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    .line 222
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 223
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v3

    .line 222
    invoke-virtual {p0, v3}, Lcom/android/server/uwb/UwbInjector;->finishUwbRangingPermissionForDataDelivery(Landroid/content/AttributionSource;)V

    const/4 p0, 0x1

    .line 224
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setDataDeliveryPermissionCheckNeeded(Z)V

    .line 227
    :cond_23
    :try_start_23
    invoke-interface {v2, v1, p2, p3}, Landroid/uwb/IUwbRangingCallbacks;->onRangingStopped(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 228
    const-string p0, "IUwbRangingCallbacks - onRangingStopped"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2b} :catch_2c

    return-void

    :catch_2c
    move-exception p0

    .line 230
    const-string p1, "IUwbRangingCallbacks - onRangingStopped : Failed"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public onControleeAddFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V
    .registers 6

    .line 326
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 327
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 329
    :try_start_a
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    invoke-direct {v1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;-><init>(Landroid/uwb/UwbAddress;)V

    const/4 p2, 0x2

    .line 332
    invoke-virtual {v1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->setReason(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    move-result-object p2

    .line 333
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    .line 329
    invoke-interface {p1, v0, p3, p2}, Landroid/uwb/IUwbRangingCallbacks;->onControleeAddFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 334
    const-string p1, "IUwbRangingCallbacks - onControleeAddFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception p1

    .line 336
    const-string p2, "IUwbRangingCallbacks - onControleeAddFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onControleeAdded(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V
    .registers 5

    .line 310
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 311
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 313
    :try_start_a
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    invoke-direct {v1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;-><init>(Landroid/uwb/UwbAddress;)V

    const/4 p2, 0x2

    .line 315
    invoke-virtual {v1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->setReason(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    move-result-object p2

    .line 316
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    .line 313
    invoke-interface {p1, v0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onControleeAdded(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 317
    const-string p1, "IUwbRangingCallbacks - onControleeAdded"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception p1

    .line 319
    const-string p2, "IUwbRangingCallbacks - onControleeAdded: Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onControleeRemoveFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;II)V
    .registers 7

    .line 358
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 359
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 361
    :try_start_a
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    invoke-direct {v1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;-><init>(Landroid/uwb/UwbAddress;)V

    .line 363
    invoke-virtual {v1, p4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->setReason(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    move-result-object p2

    .line 364
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    .line 361
    invoke-interface {p1, v0, p3, p2}, Landroid/uwb/IUwbRangingCallbacks;->onControleeRemoveFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 365
    const-string p1, "IUwbRangingCallbacks - onControleeRemoveFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p1

    .line 367
    const-string p2, "IUwbRangingCallbacks - onControleeRemoveFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onControleeRemoved(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V
    .registers 6

    .line 343
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 344
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 346
    :try_start_a
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    invoke-direct {v1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;-><init>(Landroid/uwb/UwbAddress;)V

    .line 347
    invoke-virtual {v1, p3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->setReason(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;

    move-result-object p2

    .line 348
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOnControleeAddRemoveParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    .line 346
    invoke-interface {p1, v0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onControleeRemoved(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 349
    const-string p1, "IUwbRangingCallbacks - onControleeRemoved"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p1

    .line 351
    const-string p2, "IUwbRangingCallbacks - onControleeRemoved: Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onControleeRoleChanged(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 4

    .line 688
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 689
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 691
    :try_start_a
    invoke-interface {p1, v0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onControleeRoleChanged(Landroid/uwb/SessionHandle;I)V

    .line 692
    const-string p1, "IUwbRangingCallbacks - onControleeRoleChanged"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    .line 694
    :catch_13
    const-string p1, "IUwbRangingCallbacks - onControleeRoleChanged : Failed"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDataReceived(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 6

    .line 461
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 462
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 464
    :try_start_a
    invoke-interface {p1, v0, p2, p3, p4}, Landroid/uwb/IUwbRangingCallbacks;->onDataReceived(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    .line 466
    const-string p1, "IUwbRangingCallbacks - onDataReceived"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 468
    const-string p2, "IUwbRangingCallbacks - onDataReceived : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onDataSendFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 6

    .line 508
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 509
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 513
    :try_start_a
    invoke-static {p3}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertDataTransferNotificationStatusCodeToApiReasonCode(I)I

    move-result p3

    .line 511
    invoke-interface {p1, v0, p2, p3, p4}, Landroid/uwb/IUwbRangingCallbacks;->onDataSendFailed(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    .line 515
    const-string p1, "IUwbRangingCallbacks - onDataSendFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p1

    .line 517
    const-string p2, "IUwbRangingCallbacks - onDataSendFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onDataSent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V
    .registers 5

    .line 492
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 493
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 495
    :try_start_a
    invoke-interface {p1, v0, p2, p3}, Landroid/uwb/IUwbRangingCallbacks;->onDataSent(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V

    .line 497
    const-string p1, "IUwbRangingCallbacks - onDataSent"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 499
    const-string p2, "IUwbRangingCallbacks - onDataSent : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onDataTransferPhaseConfigFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 543
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 544
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 546
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertDataTransferPhaseConfigStatusToApiReasonCode(I)I

    move-result v1

    .line 548
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;

    invoke-direct {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;-><init>()V

    .line 550
    invoke-virtual {v2, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;->setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode;

    move-result-object p2

    .line 553
    :try_start_1b
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    .line 552
    invoke-interface {p1, v0, v1, p2}, Landroid/uwb/IUwbRangingCallbacks;->onDataTransferPhaseConfigFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 554
    const-string p1, "IUwbRangingCallbacks - onDataTransferPhaseConfigFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_27} :catch_28

    return-void

    :catch_28
    move-exception p1

    .line 556
    const-string p2, "IUwbRangingCallbacks - onDataTransferPhaseConfigFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onDataTransferPhaseConfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    .line 525
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 526
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 527
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;-><init>()V

    .line 529
    invoke-virtual {v1, p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;->setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode;

    move-result-object p2

    .line 532
    :try_start_17
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraDataTransferPhaseConfigStatusCode;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    .line 531
    invoke-interface {p1, v0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onDataTransferPhaseConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 533
    const-string p1, "IUwbRangingCallbacks - onDataTransferPhaseConfigured"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p1

    .line 535
    const-string p2, "IUwbRangingCallbacks - onDataTransferPhaseConfigured : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onHybridSessionControleeConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 625
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 626
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 629
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v2

    .line 631
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 630
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 628
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onHybridSessionControleeConfigurationFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 632
    const-string p1, "IUwbRangingCallbacks - onHybridSessionControleeConfigurationFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 634
    const-string p2, "IUwbRangingCallbacks - onHybridSessionControleeConfigurationFailed :Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onHybridSessionControleeConfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    .line 610
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 611
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 615
    :try_start_a
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 614
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 613
    invoke-interface {v1, v0, p1}, Landroid/uwb/IUwbRangingCallbacks;->onHybridSessionControleeConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 616
    const-string p1, "IUwbRangingCallbacks - onHybridSessionControleeConfigured"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    move-exception p1

    .line 618
    const-string p2, "IUwbRangingCallbacks - onHybridSessionControleeConfigured: Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onHybridSessionControllerConfigurationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 593
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 594
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 597
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v2

    .line 599
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 598
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 596
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onHybridSessionControllerConfigurationFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 600
    const-string p1, "IUwbRangingCallbacks - onHybridSessionControllerConfigurationFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 602
    const-string p2, "IUwbRangingCallbacks - onHybridSessionControllerConfigurationFailed :Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onHybridSessionControllerConfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    .line 578
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 579
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 583
    :try_start_a
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 582
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 581
    invoke-interface {v1, v0, p1}, Landroid/uwb/IUwbRangingCallbacks;->onHybridSessionControllerConfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 584
    const-string p1, "IUwbRangingCallbacks - onHybridSessionControllerConfigured"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    move-exception p1

    .line 586
    const-string p2, "IUwbRangingCallbacks - onHybridSessionControllerConfigured: Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onLogicalLinkClosed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;II)V
    .registers 5

    .line 758
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 759
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 761
    :try_start_a
    invoke-interface {p1, v0, p2, p3}, Landroid/uwb/IUwbRangingCallbacks;->onLogicalLinkClosed(Landroid/uwb/SessionHandle;II)V

    .line 762
    const-string p1, "IUwbRangingCallbacks - onLogicalLinkClosed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 764
    const-string p2, "IUwbRangingCallbacks - onLogicalLinkClosed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onLogicalLinkClosureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;II)V
    .registers 5

    .line 770
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 771
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 773
    :try_start_a
    invoke-interface {p1, v0, p2, p3}, Landroid/uwb/IUwbRangingCallbacks;->onLogicalLinkClosureFailed(Landroid/uwb/SessionHandle;II)V

    .line 774
    const-string p1, "IUwbRangingCallbacks - onLogicalLinkClosureFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 776
    const-string p2, "IUwbRangingCallbacks - onLogicalLinkClosureFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onLogicalLinkCreated(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 5

    .line 745
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 746
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 749
    :try_start_a
    invoke-interface {p1, v0, p2, p3}, Landroid/uwb/IUwbRangingCallbacks;->onLogicalLinkCreated(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;I)V

    .line 750
    const-string p1, "IUwbRangingCallbacks - onLogicalLinkCreated"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 752
    const-string p2, "IUwbRangingCallbacks - onLogicalLinkCreated : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onLogicalLinkCreationFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 5

    .line 731
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 732
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 735
    :try_start_a
    invoke-interface {p1, v0, p2, p3}, Landroid/uwb/IUwbRangingCallbacks;->onLogicalLinkCreationFailed(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;I)V

    .line 736
    const-string p1, "IUwbRangingCallbacks - onLogicalLinkCreationFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 738
    const-string p2, "IUwbRangingCallbacks - onLogicalLinkCreationFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRadarDataMessageReceived(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbRadarData;)V
    .registers 9

    .line 700
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 701
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 702
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->isDataDeliveryPermissionCheckNeeded()Z

    move-result v2

    const-string v3, "UwbSessionNotiManager"

    const/4 v4, 0x0

    if-eqz v2, :cond_34

    .line 703
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 705
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    const-string v5, "uwb radar data"

    .line 704
    invoke-virtual {p0, v2, v5}, Lcom/android/server/uwb/UwbInjector;->checkUwbRangingPermissionForStartDataDelivery(Landroid/content/AttributionSource;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_31

    .line 707
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Not delivering uwb radar data because of permission denial"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 713
    :cond_31
    invoke-virtual {p1, v4}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setDataDeliveryPermissionCheckNeeded(Z)V

    .line 715
    :cond_34
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->getRadarData(Lcom/android/server/uwb/data/UwbRadarData;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p0

    const/4 p1, 0x2

    .line 719
    :try_start_3d
    new-array p1, p1, [B

    fill-array-data p1, :array_5c

    .line 720
    invoke-static {p1}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object p1

    new-array p2, v4, [B

    .line 719
    invoke-interface {v1, v0, p1, p0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onDataReceived(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    .line 722
    const-string p0, "IUwbRangingCallbacks - onDataReceived with radar data"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_50} :catch_51

    return-void

    :catch_51
    move-exception p0

    .line 724
    const-string p1, "IUwbRangingCallbacks - onDataReceived with radar data: Failed"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void

    nop

    :array_5c
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method public onRangingClosed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 429
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 430
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 433
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v2

    .line 436
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 435
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 432
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingClosed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 437
    const-string p1, "IUwbRangingCallbacks - onRangingClosed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 439
    const-string p2, "IUwbRangingCallbacks - onRangingClosed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingClosedWithApiReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    .line 446
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 447
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 449
    :try_start_a
    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    invoke-interface {p1, v0, p2, v1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingClosed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 450
    const-string p1, "IUwbRangingCallbacks - onRangingClosed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p1

    .line 452
    const-string p2, "IUwbRangingCallbacks - onRangingClosed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingOpenFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 145
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 146
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 150
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v2

    .line 152
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 151
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 149
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpenFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 153
    const-string p1, "IUwbRangingCallbacks - onRangingOpenFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 155
    const-string p2, "IUwbRangingCallbacks - onRangingOpenFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingOpened(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 3

    .line 133
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 134
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 136
    :try_start_a
    invoke-interface {p1, v0}, Landroid/uwb/IUwbRangingCallbacks;->onRangingOpened(Landroid/uwb/SessionHandle;)V

    .line 137
    const-string p1, "IUwbRangingCallbacks - onRangingOpened"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 139
    const-string v0, "IUwbRangingCallbacks - onRangingOpened : Failed"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingPauseFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 385
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 386
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 389
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v2

    .line 392
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 391
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 388
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingPauseFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 393
    const-string p1, "IUwbRangingCallbacks - onRangingPauseFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 395
    const-string p2, "IUwbRangingCallbacks - onRangingPauseFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingPaused(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 4

    .line 373
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 374
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 376
    :try_start_a
    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    invoke-interface {p1, v0, v1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingPaused(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 377
    const-string p1, "IUwbRangingCallbacks - onRangingPaused"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p1

    .line 379
    const-string v0, "IUwbRangingCallbacks - onRangingPaused: Failed"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingReconfigureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 294
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 295
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 298
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertMulticastListUpdateStatusToApiReasonCode(I)I

    move-result v2

    .line 301
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 300
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 297
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingReconfigureFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 302
    const-string p1, "IUwbRangingCallbacks - onRangingReconfigureFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 304
    const-string p2, "IUwbRangingCallbacks - onRangingReconfigureFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingReconfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 6

    .line 271
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 272
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 274
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ccc"

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 276
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    invoke-direct {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;-><init>()V

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    goto :goto_43

    .line 277
    :cond_24
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "aliro"

    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 279
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams$Builder;

    invoke-direct {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams$Builder;-><init>()V

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingReconfiguredParams;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    goto :goto_43

    .line 282
    :cond_3e
    new-instance p1, Landroid/os/PersistableBundle;

    invoke-direct {p1}, Landroid/os/PersistableBundle;-><init>()V

    .line 285
    :goto_43
    :try_start_43
    invoke-interface {v1, v0, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingReconfigured(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 286
    const-string p1, "IUwbRangingCallbacks - onRangingReconfigured"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_4b} :catch_4c

    return-void

    :catch_4c
    move-exception p1

    .line 288
    const-string v0, "IUwbRangingCallbacks - onRangingReconfigured : Failed"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingResult(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbRangingData;)V
    .registers 14

    .line 80
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v1

    .line 81
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v2

    .line 82
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->isDataDeliveryPermissionCheckNeeded()Z

    move-result v0

    const/4 v3, 0x0

    const-string v4, "UwbSessionNotiManager"

    if-eqz v0, :cond_34

    .line 83
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 84
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v5

    const-string v6, "uwb ranging result"

    .line 83
    invoke-virtual {v0, v5, v6}, Lcom/android/server/uwb/UwbInjector;->checkUwbRangingPermissionForStartDataDelivery(Landroid/content/AttributionSource;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 86
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Not delivering ranging result because of permission denial"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 90
    :cond_31
    invoke-virtual {p1, v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setDataDeliveryPermissionCheckNeeded(Z)V

    .line 94
    :cond_34
    :try_start_34
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v6

    .line 95
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v7

    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootNanos()J

    move-result-wide v8
    :try_end_42
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_42} :catch_4c

    move-object v10, p1

    move-object v5, p2

    .line 94
    :try_start_44
    invoke-static/range {v5 .. v10}, Lcom/android/server/uwb/UwbSessionNotificationManager;->getRangingReport(Lcom/android/server/uwb/data/UwbRangingData;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/Params;JLcom/android/server/uwb/UwbSessionManager$UwbSession;)Landroid/uwb/RangingReport;

    move-result-object p1
    :try_end_48
    .catch Ljava/lang/IllegalArgumentException; {:try_start_44 .. :try_end_48} :catch_49

    goto :goto_59

    :catch_49
    move-exception v0

    :goto_4a
    move-object p1, v0

    goto :goto_50

    :catch_4c
    move-exception v0

    move-object v10, p1

    move-object v5, p2

    goto :goto_4a

    .line 97
    :goto_50
    const-string p2, "getRangingReport Failed."

    invoke-static {v4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    const/4 p1, 0x0

    :goto_59
    if-nez p1, :cond_61

    .line 101
    const-string p0, "Generated ranging report is null"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 106
    :cond_61
    :try_start_61
    invoke-virtual {p1}, Landroid/uwb/RangingReport;->getMeasurements()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/uwb/RangingMeasurement;

    .line 107
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbMetrics()Lcom/android/server/uwb/UwbMetrics;

    move-result-object v0

    invoke-virtual {v0, v10, v5, p2}, Lcom/android/server/uwb/UwbMetrics;->logRangingResult(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbRangingData;Landroid/uwb/RangingMeasurement;)V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_74} :catch_75

    goto :goto_7f

    :catch_75
    move-exception v0

    move-object p2, v0

    .line 110
    const-string v0, "logRangingResult Failed."

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 114
    :goto_7f
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p2}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/uwb/UwbServiceCore;->isOemExtensionCbRegistered()Z

    move-result p2

    if-eqz p2, :cond_a4

    .line 116
    :try_start_8b
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getOemExtensionCallback()Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object p0

    .line 117
    invoke-interface {p0, p1}, Landroid/uwb/IUwbOemExtensionCallback;->onRangingReportReceived(Landroid/uwb/RangingReport;)Landroid/uwb/RangingReport;

    move-result-object p1
    :try_end_99
    .catch Landroid/os/RemoteException; {:try_start_8b .. :try_end_99} :catch_9a

    goto :goto_a4

    :catch_9a
    move-exception v0

    move-object p0, v0

    .line 119
    const-string p2, "UwbInjector - onRangingReportReceived : Failed."

    invoke-static {v4, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    invoke-virtual {p0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 124
    :cond_a4
    :goto_a4
    :try_start_a4
    invoke-interface {v2, v1, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingResult(Landroid/uwb/SessionHandle;Landroid/uwb/RangingReport;)V

    .line 125
    const-string p0, "IUwbRangingCallbacks - onRangingResult"

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_ac} :catch_ad

    goto :goto_b7

    :catch_ad
    move-exception v0

    move-object p0, v0

    .line 127
    const-string p1, "IUwbRangingCallbacks - onRangingResult : Failed"

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_b7
    return-void
.end method

.method public onRangingResumeFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 413
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 414
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 417
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v2

    .line 420
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 419
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 416
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingResumeFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 421
    const-string p1, "IUwbRangingCallbacks - onRangingResumeFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 423
    const-string p2, "IUwbRangingCallbacks - onRangingResumeFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingResumed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 4

    .line 401
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 402
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 404
    :try_start_a
    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    invoke-interface {p1, v0, v1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingResumed(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 405
    const-string p1, "IUwbRangingCallbacks - onRangingResumed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p1

    .line 407
    const-string v0, "IUwbRangingCallbacks - onRangingResumed: Failed"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingRoundsUpdateStatus(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/os/PersistableBundle;)V
    .registers 4

    .line 564
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 565
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 567
    :try_start_a
    invoke-interface {p1, v0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onRangingRoundsUpdateDtTagStatus(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 569
    const-string p1, "IUwbRangingCallbacks - onRangingRoundsUpdateDtTagStatus"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 571
    const-string p2, "IUwbRangingCallbacks - onRangingRoundsUpdateDtTagStatus : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 8

    .line 173
    const-string v0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v1

    .line 174
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v2

    .line 176
    :try_start_a
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "rftest"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    .line 178
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v3

    .line 180
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v4

    .line 179
    invoke-static {v4, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p2

    .line 177
    invoke-interface {v2, v1, v3, p2}, Landroid/uwb/IUwbRangingCallbacks;->onRangingStartFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    goto :goto_4c

    :catch_26
    move-exception p2

    goto :goto_52

    .line 182
    :cond_28
    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;

    invoke-direct {v3}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;-><init>()V

    .line 184
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getRfTestStartSessionParams()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->getRfTestOperationType()I

    move-result v4

    .line 183
    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->setRfTestOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;

    move-result-object v3

    .line 185
    invoke-virtual {v3, p2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;

    move-result-object v3

    .line 188
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result p2

    .line 189
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v3

    .line 187
    invoke-interface {v2, v1, p2, v3}, Landroid/uwb/IUwbRangingCallbacks;->onRangingStartFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 191
    :goto_4c
    const-string p2, "IUwbRangingCallbacks - onRangingStartFailed"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_51} :catch_26

    goto :goto_5a

    .line 193
    :goto_52
    const-string v1, "IUwbRangingCallbacks - onRangingStartFailed : Failed"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 196
    :goto_5a
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    iget p1, p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChannel:I

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->updateChannelUsageOnRangingStopped(I)V

    return-void
.end method

.method public onRangingStartFailedWithUciReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 201
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 202
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 205
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciReasonCodeToUciStatusCode(I)I

    move-result v2

    .line 207
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciReasonCodeToApiReasonCode(I)I

    move-result p2

    .line 209
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 208
    invoke-static {p1, v2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 206
    invoke-interface {v1, v0, p2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingStartFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 210
    const-string p1, "IUwbRangingCallbacks - onRangingStartFailedWithUciReasonCode"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_22} :catch_23

    return-void

    :catch_23
    move-exception p1

    .line 212
    const-string p2, "IUwbRangingCallbacks - onRangingStartFailedWithUciReasonCode : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingStarted(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V
    .registers 4

    .line 161
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 162
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 164
    :try_start_a
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onRangingStarted(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 165
    const-string p1, "IUwbRangingCallbacks - onRangingStarted"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p1

    .line 167
    const-string p2, "IUwbRangingCallbacks - onRangingStarted : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 6

    .line 255
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 256
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object v1

    .line 259
    :try_start_a
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v2

    .line 262
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p1

    .line 261
    invoke-static {p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p1

    .line 258
    invoke-interface {v1, v0, v2, p1}, Landroid/uwb/IUwbRangingCallbacks;->onRangingStopFailed(Landroid/uwb/SessionHandle;ILandroid/os/PersistableBundle;)V

    .line 263
    const-string p1, "IUwbRangingCallbacks - onRangingStopFailed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception p1

    .line 265
    const-string p2, "IUwbRangingCallbacks - onRangingStopFailed : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRangingStopped(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 5

    .line 248
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToApiReasonCode(I)I

    move-result v0

    .line 251
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v1

    .line 250
    invoke-static {v1, p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciStatusToParam(Ljava/lang/String;I)Landroid/os/PersistableBundle;

    move-result-object p2

    .line 247
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStoppedInternal(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public onRangingStoppedWithApiReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILandroid/os/PersistableBundle;)V
    .registers 4

    .line 243
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStoppedInternal(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public onRangingStoppedWithUciReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V
    .registers 4

    .line 237
    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciReasonCodeToApiReasonCode(I)I

    move-result p2

    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 236
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStoppedInternal(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public onRemoteLogicalLinkRequested(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/LogicalLinkConnectionRequest;)V
    .registers 4

    .line 783
    const-string p0, "UwbSessionNotiManager"

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v0

    .line 784
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    .line 786
    :try_start_a
    invoke-interface {p1, v0, p2}, Landroid/uwb/IUwbRangingCallbacks;->onRemoteLogicalLinkRequested(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkConnectionRequest;)V

    .line 787
    const-string p1, "IUwbRangingCallbacks - onRemoteLogicalLinkRequested"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    .line 789
    const-string p2, "IUwbRangingCallbacks - onRemoteLogicalLinkRequested : Failed"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onRfTestNotificationReceived(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/rftest/RfNotificationEvent;)V
    .registers 11

    .line 642
    const-string v0, "RF Notification received for "

    const-string v1, "UwbSessionNotiManager"

    if-eqz p1, :cond_ac

    if-nez p2, :cond_a

    goto/16 :goto_ac

    .line 647
    :cond_a
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionHandle()Landroid/uwb/SessionHandle;

    move-result-object v2

    .line 648
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getIUwbRangingCallbacks()Landroid/uwb/IUwbRangingCallbacks;

    move-result-object p1

    const/4 v3, 0x2

    .line 651
    new-array v3, v3, [B

    fill-array-data v3, :array_b2

    .line 652
    invoke-interface {p2}, Lcom/android/server/uwb/rftest/RfNotificationEvent;->getStatus()I

    move-result v4

    const-wide/16 v5, 0x1

    const/4 v7, 0x0

    .line 651
    invoke-static {v3, v4, v5, v6, v7}, Lcom/android/server/uwb/UwbSessionNotificationManager;->buildRangingMeasurement([BIJI)Landroid/uwb/RangingMeasurement$Builder;

    move-result-object v3

    .line 655
    iget-object v4, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbServiceCore;->isOemExtensionCbRegistered()Z

    move-result v4

    if-eqz v4, :cond_75

    .line 657
    :try_start_2f
    new-instance v4, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;

    invoke-direct {v4}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;-><init>()V

    .line 658
    invoke-interface {p2}, Lcom/android/server/uwb/rftest/RfNotificationEvent;->getOperationType()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->setRfTestOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;

    move-result-object v4

    .line 659
    invoke-interface {p2}, Lcom/android/server/uwb/rftest/RfNotificationEvent;->getRawNotificationData()[B

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->setRfTestNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;

    move-result-object v4

    .line 660
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;

    move-result-object v4

    .line 662
    new-instance v5, Landroid/uwb/RangingReport$Builder;

    invoke-direct {v5}, Landroid/uwb/RangingReport$Builder;-><init>()V

    .line 663
    invoke-virtual {v3}, Landroid/uwb/RangingMeasurement$Builder;->build()Landroid/uwb/RangingMeasurement;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/uwb/RangingReport$Builder;->addMeasurement(Landroid/uwb/RangingMeasurement;)Landroid/uwb/RangingReport$Builder;

    move-result-object v5

    .line 664
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/uwb/RangingReport$Builder;->addRangingReportMetadata(Landroid/os/PersistableBundle;)Landroid/uwb/RangingReport$Builder;

    move-result-object v4

    .line 666
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionNotificationManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getOemExtensionCallback()Landroid/uwb/IUwbOemExtensionCallback;

    move-result-object p0

    .line 667
    invoke-virtual {v4}, Landroid/uwb/RangingReport$Builder;->build()Landroid/uwb/RangingReport;

    move-result-object v4

    invoke-interface {p0, v4}, Landroid/uwb/IUwbOemExtensionCallback;->onRangingReportReceived(Landroid/uwb/RangingReport;)Landroid/uwb/RangingReport;
    :try_end_6e
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_6e} :catch_6f

    goto :goto_75

    :catch_6f
    move-exception p0

    .line 669
    const-string v4, "Failed to send RF Test Notification via OEM callback"

    invoke-static {v1, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 673
    :cond_75
    :goto_75
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    .line 675
    :try_start_7d
    new-instance v4, Landroid/uwb/RangingReport$Builder;

    invoke-direct {v4}, Landroid/uwb/RangingReport$Builder;-><init>()V

    .line 676
    invoke-virtual {v3}, Landroid/uwb/RangingMeasurement$Builder;->build()Landroid/uwb/RangingMeasurement;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/uwb/RangingReport$Builder;->addMeasurement(Landroid/uwb/RangingMeasurement;)Landroid/uwb/RangingReport$Builder;

    move-result-object v3

    .line 677
    invoke-interface {p2}, Lcom/android/server/uwb/rftest/RfNotificationEvent;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/uwb/RangingReport$Builder;->addRangingReportMetadata(Landroid/os/PersistableBundle;)Landroid/uwb/RangingReport$Builder;

    move-result-object p2

    .line 679
    invoke-virtual {p2}, Landroid/uwb/RangingReport$Builder;->build()Landroid/uwb/RangingReport;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Landroid/uwb/IUwbRangingCallbacks;->onRangingResult(Landroid/uwb/SessionHandle;Landroid/uwb/RangingReport;)V

    .line 680
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_a0} :catch_a1

    goto :goto_ab

    :catch_a1
    move-exception p1

    .line 682
    const-string p2, "Failed to notify IUwbRangingCallbacks for "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_ab
    return-void

    .line 643
    :cond_ac
    :goto_ac
    const-string p0, "Invalid arguments: uwbSession or rfNotificationEvent is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :array_b2
    .array-data 1
        0x1t
        0x2t
    .end array-data
.end method
