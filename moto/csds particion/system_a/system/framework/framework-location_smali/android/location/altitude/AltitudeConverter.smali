.class public final Landroid/location/altitude/AltitudeConverter;
.super Ljava/lang/Object;
.source "AltitudeConverter.java"


# static fields
.field private static final blacklist MAX_ABS_VALID_LATITUDE:D = 90.0

.field private static final blacklist MAX_ABS_VALID_LONGITUDE:D = 180.0


# instance fields
.field private final blacklist mGeoidMap:Lcom/android/internal/location/altitude/GeoidMap;


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Lcom/android/internal/location/altitude/GeoidMap;

    invoke-direct {v0}, Lcom/android/internal/location/altitude/GeoidMap;-><init>()V

    iput-object v0, p0, Landroid/location/altitude/AltitudeConverter;->mGeoidMap:Lcom/android/internal/location/altitude/GeoidMap;

    .line 60
    return-void
.end method

.method private static blacklist addMslAltitude(Lcom/android/internal/location/altitude/nano/MapParamsProto;[DLandroid/location/Location;)V
    .registers 28
    .param p0, "geoidHeightParams"    # Lcom/android/internal/location/altitude/nano/MapParamsProto;
    .param p1, "geoidHeightsMeters"    # [D
    .param p2, "location"    # Landroid/location/Location;

    .line 167
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    aget-wide v2, p1, v2

    .line 168
    .local v2, "h0":D
    const/4 v4, 0x1

    aget-wide v5, p1, v4

    .line 169
    .local v5, "h1":D
    const/4 v7, 0x2

    aget-wide v7, p1, v7

    .line 170
    .local v7, "h2":D
    const/4 v9, 0x3

    aget-wide v9, p1, v9

    .line 175
    .local v9, "h3":D
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v11

    .line 176
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v13

    .line 175
    invoke-static {v11, v12, v13, v14}, Lcom/android/internal/location/altitude/S2CellIdUtils;->fromLatLngDegrees(DD)J

    move-result-wide v11

    .line 177
    .local v11, "s2CellId":J
    iget v13, v0, Lcom/android/internal/location/altitude/nano/MapParamsProto;->mapS2Level:I

    rsub-int/lit8 v13, v13, 0x1e

    shl-int/2addr v4, v13

    int-to-double v13, v4

    .line 178
    .local v13, "sizeIj":D
    invoke-static {v11, v12}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getI(J)I

    move-result v4

    int-to-double v0, v4

    rem-double/2addr v0, v13

    div-double/2addr v0, v13

    .line 179
    .local v0, "wi":D
    invoke-static {v11, v12}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getJ(J)I

    move-result v4

    move-wide v15, v11

    .end local v11    # "s2CellId":J
    .local v15, "s2CellId":J
    int-to-double v11, v4

    rem-double/2addr v11, v13

    div-double/2addr v11, v13

    .line 180
    .local v11, "wj":D
    sub-double v17, v5, v2

    mul-double v17, v17, v0

    add-double v17, v2, v17

    sub-double v19, v7, v2

    mul-double v19, v19, v11

    add-double v17, v17, v19

    sub-double v19, v9, v5

    sub-double v19, v19, v7

    add-double v19, v19, v2

    mul-double v19, v19, v0

    mul-double v19, v19, v11

    add-double v17, v17, v19

    .line 182
    .local v17, "offsetMeters":D
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v19

    move-wide/from16 v21, v0

    .end local v0    # "wi":D
    .local v21, "wi":D
    sub-double v0, v19, v17

    move-object/from16 v4, p2

    invoke-virtual {v4, v0, v1}, Landroid/location/Location;->setMslAltitudeMeters(D)V

    .line 183
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->hasVerticalAccuracy()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 184
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getVerticalAccuracyMeters()F

    move-result v0

    float-to-double v0, v0

    .line 185
    .local v0, "verticalAccuracyMeters":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v19

    if-eqz v19, :cond_7e

    const-wide/16 v19, 0x0

    cmpl-double v19, v0, v19

    if-ltz v19, :cond_7e

    .line 186
    move-wide/from16 v19, v2

    move-wide/from16 v23, v5

    move-object/from16 v2, p0

    .end local v2    # "h0":D
    .end local v5    # "h1":D
    .local v19, "h0":D
    .local v23, "h1":D
    iget-wide v5, v2, Lcom/android/internal/location/altitude/nano/MapParamsProto;->modelRmseMeters:D

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v3, v5

    invoke-virtual {v4, v3}, Landroid/location/Location;->setMslAltitudeAccuracyMeters(F)V

    goto :goto_8b

    .line 185
    .end local v19    # "h0":D
    .end local v23    # "h1":D
    .restart local v2    # "h0":D
    .restart local v5    # "h1":D
    :cond_7e
    move-wide/from16 v19, v2

    move-wide/from16 v23, v5

    move-object/from16 v2, p0

    .end local v2    # "h0":D
    .end local v5    # "h1":D
    .restart local v19    # "h0":D
    .restart local v23    # "h1":D
    goto :goto_8b

    .line 183
    .end local v0    # "verticalAccuracyMeters":D
    .end local v19    # "h0":D
    .end local v23    # "h1":D
    .restart local v2    # "h0":D
    .restart local v5    # "h1":D
    :cond_85
    move-wide/from16 v19, v2

    move-wide/from16 v23, v5

    move-object/from16 v2, p0

    .line 190
    .end local v2    # "h0":D
    .end local v5    # "h1":D
    .restart local v19    # "h0":D
    .restart local v23    # "h1":D
    :goto_8b
    return-void
.end method

.method private static blacklist findCommonNeighbor([J[JJ)J
    .registers 14
    .param p0, "edgeNeighbors"    # [J
    .param p1, "otherEdgeNeighbors"    # [J
    .param p2, "z11"    # J

    .line 147
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_1d

    aget-wide v3, p0, v2

    .line 148
    .local v3, "edgeNeighbor":J
    cmp-long v5, v3, p2

    if-nez v5, :cond_c

    .line 149
    goto :goto_1a

    .line 151
    :cond_c
    array-length v5, p1

    move v6, v1

    :goto_e
    if-ge v6, v5, :cond_1a

    aget-wide v7, p1, v6

    .line 152
    .local v7, "otherEdgeNeighbor":J
    cmp-long v9, v3, v7

    if-nez v9, :cond_17

    .line 153
    return-wide v3

    .line 151
    .end local v7    # "otherEdgeNeighbor":J
    :cond_17
    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    .line 147
    .end local v3    # "edgeNeighbor":J
    :cond_1a
    :goto_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 157
    :cond_1d
    return-wide p2
.end method

.method private static blacklist findMapSquare(Lcom/android/internal/location/altitude/nano/MapParamsProto;Landroid/location/Location;)[J
    .registers 40
    .param p0, "geoidHeightParams"    # Lcom/android/internal/location/altitude/nano/MapParamsProto;
    .param p1, "location"    # Landroid/location/Location;

    .line 90
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    .line 91
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    .line 90
    invoke-static {v1, v2, v3, v4}, Lcom/android/internal/location/altitude/S2CellIdUtils;->fromLatLngDegrees(DD)J

    move-result-wide v1

    .line 94
    .local v1, "s2CellId":J
    iget v3, v0, Lcom/android/internal/location/altitude/nano/MapParamsProto;->mapS2Level:I

    rsub-int/lit8 v3, v3, 0x1e

    const/4 v4, 0x1

    shl-int v3, v4, v3

    .line 95
    .local v3, "sizeIj":I
    const/high16 v5, 0x40000000    # 2.0f

    .line 96
    .local v5, "maxIj":I
    iget v6, v0, Lcom/android/internal/location/altitude/nano/MapParamsProto;->mapS2Level:I

    invoke-static {v1, v2, v6}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getParent(JI)J

    move-result-wide v6

    .line 97
    .local v6, "z11":J
    invoke-static {v1, v2}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getFace(J)I

    move-result v8

    .line 98
    .local v8, "f11":I
    invoke-static {v1, v2}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getI(J)I

    move-result v9

    .line 99
    .local v9, "i1":I
    invoke-static {v1, v2}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getJ(J)I

    move-result v10

    .line 100
    .local v10, "j1":I
    add-int v11, v9, v3

    .line 101
    .local v11, "i2":I
    add-int v12, v10, v3

    .line 104
    .local v12, "j2":I
    const/16 v16, 0x2

    if-ge v11, v5, :cond_66

    if-ge v12, v5, :cond_66

    .line 105
    move/from16 v18, v5

    .end local v5    # "maxIj":I
    .local v18, "maxIj":I
    invoke-static {v8, v11, v10}, Lcom/android/internal/location/altitude/S2CellIdUtils;->fromFij(III)J

    move-result-wide v4

    iget v13, v0, Lcom/android/internal/location/altitude/nano/MapParamsProto;->mapS2Level:I

    invoke-static {v4, v5, v13}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getParent(JI)J

    move-result-wide v4

    .line 107
    invoke-static {v8, v9, v12}, Lcom/android/internal/location/altitude/S2CellIdUtils;->fromFij(III)J

    move-result-wide v14

    iget v13, v0, Lcom/android/internal/location/altitude/nano/MapParamsProto;->mapS2Level:I

    .line 106
    invoke-static {v14, v15, v13}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getParent(JI)J

    move-result-wide v13

    .line 108
    move-wide/from16 v20, v1

    .end local v1    # "s2CellId":J
    .local v20, "s2CellId":J
    invoke-static {v8, v11, v12}, Lcom/android/internal/location/altitude/S2CellIdUtils;->fromFij(III)J

    move-result-wide v1

    iget v15, v0, Lcom/android/internal/location/altitude/nano/MapParamsProto;->mapS2Level:I

    invoke-static {v1, v2, v15}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getParent(JI)J

    move-result-wide v1

    const/4 v15, 0x4

    new-array v15, v15, [J

    const/16 v19, 0x0

    aput-wide v6, v15, v19

    const/16 v17, 0x1

    aput-wide v4, v15, v17

    aput-wide v13, v15, v16

    const/4 v4, 0x3

    aput-wide v1, v15, v4

    .line 105
    return-object v15

    .line 104
    .end local v18    # "maxIj":I
    .end local v20    # "s2CellId":J
    .restart local v1    # "s2CellId":J
    .restart local v5    # "maxIj":I
    :cond_66
    move-wide/from16 v20, v1

    move/from16 v18, v5

    .line 113
    .end local v1    # "s2CellId":J
    .end local v5    # "maxIj":I
    .restart local v18    # "maxIj":I
    .restart local v20    # "s2CellId":J
    const/4 v1, 0x4

    new-array v2, v1, [J

    .line 114
    .local v2, "edgeNeighbors":[J
    invoke-static {v6, v7, v2}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getEdgeNeighbors(J[J)V

    .line 115
    const/4 v1, 0x0

    aget-wide v4, v2, v1

    .line 116
    .local v4, "z11W":J
    const/4 v1, 0x1

    aget-wide v14, v2, v1

    .line 117
    .local v14, "z11S":J
    move-wide/from16 v22, v14

    .end local v14    # "z11S":J
    .local v22, "z11S":J
    aget-wide v13, v2, v16

    .line 118
    .local v13, "z11E":J
    const/4 v15, 0x3

    aget-wide v0, v2, v15

    .line 120
    .local v0, "z11N":J
    const/4 v15, 0x4

    new-array v15, v15, [J

    .line 121
    .local v15, "otherEdgeNeighbors":[J
    invoke-static {v4, v5, v15}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getEdgeNeighbors(J[J)V

    .line 122
    move/from16 v19, v3

    move-wide/from16 v24, v4

    move-wide/from16 v3, v22

    .end local v4    # "z11W":J
    .end local v22    # "z11S":J
    .local v3, "z11S":J
    .local v19, "sizeIj":I
    .local v24, "z11W":J
    invoke-static {v3, v4, v2}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getEdgeNeighbors(J[J)V

    .line 123
    invoke-static {v2, v15, v6, v7}, Landroid/location/altitude/AltitudeConverter;->findCommonNeighbor([J[JJ)J

    move-result-wide v22

    .line 124
    .local v22, "z11Sw":J
    invoke-static {v13, v14, v15}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getEdgeNeighbors(J[J)V

    .line 125
    invoke-static {v2, v15, v6, v7}, Landroid/location/altitude/AltitudeConverter;->findCommonNeighbor([J[JJ)J

    move-result-wide v26

    .line 126
    .local v26, "z11Se":J
    invoke-static {v0, v1, v2}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getEdgeNeighbors(J[J)V

    .line 127
    invoke-static {v2, v15, v6, v7}, Landroid/location/altitude/AltitudeConverter;->findCommonNeighbor([J[JJ)J

    move-result-wide v28

    .line 129
    .local v28, "z11Ne":J
    rem-int/lit8 v5, v8, 0x2

    move-wide/from16 v30, v0

    const/4 v0, 0x1

    .end local v0    # "z11N":J
    .local v30, "z11N":J
    if-ne v5, v0, :cond_ac

    move/from16 v0, v18

    .end local v18    # "maxIj":I
    .local v0, "maxIj":I
    if-lt v11, v0, :cond_ae

    move-wide/from16 v32, v22

    goto :goto_b0

    .end local v0    # "maxIj":I
    .restart local v18    # "maxIj":I
    :cond_ac
    move/from16 v0, v18

    .end local v18    # "maxIj":I
    .restart local v0    # "maxIj":I
    :cond_ae
    move-wide/from16 v32, v3

    .line 130
    .local v32, "z21":J
    :goto_b0
    rem-int/lit8 v1, v8, 0x2

    if-nez v1, :cond_b9

    if-lt v12, v0, :cond_b9

    move-wide/from16 v34, v28

    goto :goto_bb

    :cond_b9
    move-wide/from16 v34, v13

    .line 131
    .local v34, "z12":J
    :goto_bb
    cmp-long v1, v32, v22

    if-nez v1, :cond_c2

    move-wide/from16 v36, v3

    goto :goto_cb

    :cond_c2
    cmp-long v1, v34, v28

    if-nez v1, :cond_c9

    move-wide/from16 v36, v13

    goto :goto_cb

    :cond_c9
    move-wide/from16 v36, v26

    .line 134
    .local v36, "z22":J
    :goto_cb
    const/4 v1, 0x0

    aput-wide v6, v2, v1

    .line 135
    const/4 v1, 0x1

    aput-wide v32, v2, v1

    .line 136
    aput-wide v34, v2, v16

    .line 137
    const/4 v1, 0x3

    aput-wide v36, v2, v1

    .line 138
    return-object v2
.end method

.method private static blacklist isFiniteAndAtAbsMost(DD)Z
    .registers 6
    .param p0, "value"    # D
    .param p2, "rhs"    # D

    .line 79
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpg-double v0, v0, p2

    if-gtz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private static blacklist validate(Landroid/location/Location;)V
    .registers 5
    .param p0, "location"    # Landroid/location/Location;

    .line 67
    nop

    .line 68
    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    const-wide v2, 0x4056800000000000L    # 90.0

    invoke-static {v0, v1, v2, v3}, Landroid/location/altitude/AltitudeConverter;->isFiniteAndAtAbsMost(DD)Z

    move-result v0

    .line 69
    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 67
    const-string v2, "Invalid latitude: %f"

    invoke-static {v0, v2, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 70
    nop

    .line 71
    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    const-wide v2, 0x4066800000000000L    # 180.0

    invoke-static {v0, v1, v2, v3}, Landroid/location/altitude/AltitudeConverter;->isFiniteAndAtAbsMost(DD)Z

    move-result v0

    .line 72
    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 70
    const-string v2, "Invalid longitude: %f"

    invoke-static {v0, v2, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 73
    invoke-virtual {p0}, Landroid/location/Location;->hasAltitude()Z

    move-result v0

    const-string v1, "Missing altitude above WGS84"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 74
    invoke-virtual {p0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    .line 75
    invoke-virtual {p0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 74
    const-string v2, "Invalid altitude above WGS84: %f"

    invoke-static {v0, v2, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 76
    return-void
.end method


# virtual methods
.method public whitelist addMslAltitudeToLocation(Landroid/content/Context;Landroid/location/Location;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "location"    # Landroid/location/Location;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    invoke-static {p2}, Landroid/location/altitude/AltitudeConverter;->validate(Landroid/location/Location;)V

    .line 210
    invoke-static {p1}, Lcom/android/internal/location/altitude/GeoidMap;->getGeoidHeightParams(Landroid/content/Context;)Lcom/android/internal/location/altitude/nano/MapParamsProto;

    move-result-object v0

    .line 211
    .local v0, "geoidHeightParams":Lcom/android/internal/location/altitude/nano/MapParamsProto;
    invoke-static {v0, p2}, Landroid/location/altitude/AltitudeConverter;->findMapSquare(Lcom/android/internal/location/altitude/nano/MapParamsProto;Landroid/location/Location;)[J

    move-result-object v1

    .line 212
    .local v1, "mapCells":[J
    iget-object v2, p0, Landroid/location/altitude/AltitudeConverter;->mGeoidMap:Lcom/android/internal/location/altitude/GeoidMap;

    invoke-virtual {v2, v0, p1, v1}, Lcom/android/internal/location/altitude/GeoidMap;->readGeoidHeights(Lcom/android/internal/location/altitude/nano/MapParamsProto;Landroid/content/Context;[J)[D

    move-result-object v2

    .line 214
    .local v2, "geoidHeightsMeters":[D
    invoke-static {v0, v2, p2}, Landroid/location/altitude/AltitudeConverter;->addMslAltitude(Lcom/android/internal/location/altitude/nano/MapParamsProto;[DLandroid/location/Location;)V

    .line 215
    return-void
.end method

.method public blacklist getGeoidHeight(Landroid/content/Context;Landroid/frameworks/location/altitude/GetGeoidHeightRequest;)Landroid/frameworks/location/altitude/GetGeoidHeightResponse;
    .registers 20
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "request"    # Landroid/frameworks/location/altitude/GetGeoidHeightRequest;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Landroid/location/Location;

    const-string v4, ""

    invoke-direct {v3, v4}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 282
    .local v3, "location":Landroid/location/Location;
    iget-wide v4, v2, Landroid/frameworks/location/altitude/GetGeoidHeightRequest;->latitudeDegrees:D

    invoke-virtual {v3, v4, v5}, Landroid/location/Location;->setLatitude(D)V

    .line 283
    iget-wide v4, v2, Landroid/frameworks/location/altitude/GetGeoidHeightRequest;->longitudeDegrees:D

    invoke-virtual {v3, v4, v5}, Landroid/location/Location;->setLongitude(D)V

    .line 284
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/location/Location;->setAltitude(D)V

    .line 285
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/location/Location;->setVerticalAccuracyMeters(F)V

    .line 287
    invoke-virtual {v0, v1, v3}, Landroid/location/altitude/AltitudeConverter;->addMslAltitudeToLocation(Landroid/content/Context;Landroid/location/Location;)V

    .line 290
    invoke-virtual {v3}, Landroid/location/Location;->getMslAltitudeMeters()D

    move-result-wide v4

    neg-double v4, v4

    .line 293
    .local v4, "geoidHeightMeters":D
    invoke-virtual {v3}, Landroid/location/Location;->getMslAltitudeAccuracyMeters()F

    move-result v6

    .line 295
    .local v6, "geoidHeightErrorMeters":F
    invoke-static/range {p1 .. p1}, Lcom/android/internal/location/altitude/GeoidMap;->getExpirationDistanceParams(Landroid/content/Context;)Lcom/android/internal/location/altitude/nano/MapParamsProto;

    move-result-object v7

    .line 296
    .local v7, "expirationDistanceParams":Lcom/android/internal/location/altitude/nano/MapParamsProto;
    invoke-virtual {v3}, Landroid/location/Location;->getLatitude()D

    move-result-wide v8

    .line 297
    invoke-virtual {v3}, Landroid/location/Location;->getLongitude()D

    move-result-wide v10

    .line 296
    invoke-static {v8, v9, v10, v11}, Lcom/android/internal/location/altitude/S2CellIdUtils;->fromLatLngDegrees(DD)J

    move-result-wide v8

    .line 298
    .local v8, "s2CellId":J
    iget v10, v7, Lcom/android/internal/location/altitude/nano/MapParamsProto;->mapS2Level:I

    invoke-static {v8, v9, v10}, Lcom/android/internal/location/altitude/S2CellIdUtils;->getParent(JI)J

    move-result-wide v10

    const/4 v12, 0x1

    new-array v13, v12, [J

    const/4 v14, 0x0

    aput-wide v10, v13, v14

    move-object v10, v13

    .line 299
    .local v10, "mapCell":[J
    iget-object v11, v0, Landroid/location/altitude/AltitudeConverter;->mGeoidMap:Lcom/android/internal/location/altitude/GeoidMap;

    invoke-virtual {v11, v7, v1, v10}, Lcom/android/internal/location/altitude/GeoidMap;->readExpirationDistances(Lcom/android/internal/location/altitude/nano/MapParamsProto;Landroid/content/Context;[J)[D

    move-result-object v11

    aget-wide v13, v11, v14

    .line 301
    .local v13, "expirationDistanceMeters":D
    move-wide v15, v13

    .end local v13    # "expirationDistanceMeters":D
    .local v15, "expirationDistanceMeters":D
    iget-wide v12, v7, Lcom/android/internal/location/altitude/nano/MapParamsProto;->modelRmseMeters:D

    double-to-float v12, v12

    .line 303
    .local v12, "additionalGeoidHeightErrorMeters":F
    new-instance v13, Landroid/frameworks/location/altitude/GetGeoidHeightResponse;

    invoke-direct {v13}, Landroid/frameworks/location/altitude/GetGeoidHeightResponse;-><init>()V

    .line 304
    .local v13, "response":Landroid/frameworks/location/altitude/GetGeoidHeightResponse;
    iput-wide v4, v13, Landroid/frameworks/location/altitude/GetGeoidHeightResponse;->geoidHeightMeters:D

    .line 305
    iput v6, v13, Landroid/frameworks/location/altitude/GetGeoidHeightResponse;->geoidHeightErrorMeters:F

    .line 306
    move-wide v14, v15

    .end local v15    # "expirationDistanceMeters":D
    .local v14, "expirationDistanceMeters":D
    iput-wide v14, v13, Landroid/frameworks/location/altitude/GetGeoidHeightResponse;->expirationDistanceMeters:D

    .line 307
    iput v12, v13, Landroid/frameworks/location/altitude/GetGeoidHeightResponse;->additionalGeoidHeightErrorMeters:F

    .line 308
    const/4 v11, 0x1

    iput-boolean v11, v13, Landroid/frameworks/location/altitude/GetGeoidHeightResponse;->success:Z

    .line 309
    return-object v13
.end method

.method public whitelist tryAddMslAltitudeToLocation(Landroid/location/Location;)Z
    .registers 6
    .param p1, "location"    # Landroid/location/Location;

    .line 246
    invoke-static {p1}, Landroid/location/altitude/AltitudeConverter;->validate(Landroid/location/Location;)V

    .line 247
    invoke-static {}, Lcom/android/internal/location/altitude/GeoidMap;->getGeoidHeightParams()Lcom/android/internal/location/altitude/nano/MapParamsProto;

    move-result-object v0

    .line 248
    .local v0, "geoidHeightParams":Lcom/android/internal/location/altitude/nano/MapParamsProto;
    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 249
    return v1

    .line 252
    :cond_b
    invoke-static {v0, p1}, Landroid/location/altitude/AltitudeConverter;->findMapSquare(Lcom/android/internal/location/altitude/nano/MapParamsProto;Landroid/location/Location;)[J

    move-result-object v2

    .line 253
    .local v2, "mapCells":[J
    iget-object v3, p0, Landroid/location/altitude/AltitudeConverter;->mGeoidMap:Lcom/android/internal/location/altitude/GeoidMap;

    invoke-virtual {v3, v0, v2}, Lcom/android/internal/location/altitude/GeoidMap;->readGeoidHeights(Lcom/android/internal/location/altitude/nano/MapParamsProto;[J)[D

    move-result-object v3

    .line 254
    .local v3, "geoidHeightsMeters":[D
    if-nez v3, :cond_18

    .line 255
    return v1

    .line 258
    :cond_18
    invoke-static {v0, v3, p1}, Landroid/location/altitude/AltitudeConverter;->addMslAltitude(Lcom/android/internal/location/altitude/nano/MapParamsProto;[DLandroid/location/Location;)V

    .line 259
    const/4 v1, 0x1

    return v1
.end method
