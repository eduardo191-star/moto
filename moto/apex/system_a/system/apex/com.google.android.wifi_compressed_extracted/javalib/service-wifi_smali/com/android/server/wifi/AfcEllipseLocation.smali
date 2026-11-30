.class public Lcom/android/server/wifi/AfcEllipseLocation;
.super Lcom/android/server/wifi/AfcLocation;
.source "AfcEllipseLocation.java"


# instance fields
.field mCenterLeeway:D

.field mLatitude:D

.field mLongitude:D

.field mOrientation:D

.field mSemiMajorAxis:I

.field mSemiMinorAxis:I


# direct methods
.method public constructor <init>(IIDDLjava/util/Random;Landroid/location/Location;)V
    .registers 11

    .line 65
    invoke-direct {p0, p8}, Lcom/android/server/wifi/AfcLocation;-><init>(Landroid/location/Location;)V

    .line 67
    iput p2, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mSemiMajorAxis:I

    .line 68
    iput p1, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mSemiMinorAxis:I

    .line 69
    iput-wide p5, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mCenterLeeway:D

    .line 70
    iput-wide p3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mOrientation:D

    .line 73
    invoke-virtual {p7}, Ljava/util/Random;->nextDouble()D

    move-result-wide p1

    iget-wide p3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mCenterLeeway:D

    const-wide/high16 p5, 0x4000000000000000L    # 2.0

    mul-double/2addr p3, p5

    mul-double/2addr p1, p3

    invoke-virtual {p8}, Landroid/location/Location;->getLongitude()D

    move-result-wide p3

    iget-wide v0, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mCenterLeeway:D

    sub-double/2addr p3, v0

    add-double/2addr p1, p3

    iput-wide p1, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLongitude:D

    const-wide p3, -0x3f99800000000000L    # -180.0

    cmpg-double v0, p1, p3

    if-gez v0, :cond_2b

    .line 78
    iput-wide p3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLongitude:D

    goto :goto_36

    :cond_2b
    const-wide p3, 0x4066800000000000L    # 180.0

    cmpl-double p1, p1, p3

    if-lez p1, :cond_36

    .line 80
    iput-wide p3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLongitude:D

    .line 84
    :cond_36
    :goto_36
    invoke-virtual {p7}, Ljava/util/Random;->nextDouble()D

    move-result-wide p1

    iget-wide p3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mCenterLeeway:D

    mul-double/2addr p3, p5

    mul-double/2addr p1, p3

    invoke-virtual {p8}, Landroid/location/Location;->getLatitude()D

    move-result-wide p3

    iget-wide p5, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mCenterLeeway:D

    sub-double/2addr p3, p5

    add-double/2addr p1, p3

    iput-wide p1, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLatitude:D

    const-wide p3, -0x3fa9800000000000L    # -90.0

    cmpg-double p5, p1, p3

    if-gez p5, :cond_54

    .line 89
    iput-wide p3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLatitude:D

    return-void

    :cond_54
    const-wide p3, 0x4056800000000000L    # 90.0

    cmpl-double p1, p1, p3

    if-lez p1, :cond_5f

    .line 91
    iput-wide p3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLatitude:D

    :cond_5f
    return-void
.end method


# virtual methods
.method public checkLocation(Landroid/location/Location;)Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;
    .registers 22

    move-object/from16 v0, p0

    .line 132
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    .line 133
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    .line 136
    iget v5, v0, Lcom/android/server/wifi/AfcEllipseLocation;->mSemiMinorAxis:I

    int-to-double v5, v5

    const-wide v7, 0x40fb223000000000L    # 111139.0

    div-double/2addr v5, v7

    .line 137
    iget v9, v0, Lcom/android/server/wifi/AfcEllipseLocation;->mSemiMajorAxis:I

    int-to-double v9, v9

    div-double/2addr v9, v7

    .line 141
    iget-wide v7, v0, Lcom/android/server/wifi/AfcEllipseLocation;->mLongitude:D

    add-double v11, v7, v9

    const-wide v13, 0x4066800000000000L    # 180.0

    cmpl-double v11, v11, v13

    const-wide v12, 0x4076800000000000L    # 360.0

    const-wide/16 v14, 0x0

    if-lez v11, :cond_31

    cmpg-double v11, v3, v14

    if-gez v11, :cond_31

    add-double/2addr v3, v12

    goto :goto_41

    :cond_31
    sub-double v16, v7, v9

    const-wide v18, -0x3f99800000000000L    # -180.0

    cmpg-double v11, v16, v18

    if-gez v11, :cond_41

    cmpl-double v11, v3, v14

    if-lez v11, :cond_41

    sub-double/2addr v3, v12

    :cond_41
    :goto_41
    sub-double/2addr v3, v7

    div-double/2addr v3, v9

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    .line 150
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    iget-wide v9, v0, Lcom/android/server/wifi/AfcEllipseLocation;->mLatitude:D

    sub-double/2addr v1, v9

    div-double/2addr v1, v5

    .line 151
    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    add-double/2addr v3, v0

    const-wide v0, 0x3ff004189374bc6aL    # 1.001

    cmpl-double v0, v3, v0

    if-lez v0, :cond_5e

    .line 154
    sget-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->OUTSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    return-object v0

    :cond_5e
    const-wide v0, 0x3feff7ced916872bL    # 0.999

    cmpg-double v0, v3, v0

    if-gez v0, :cond_6a

    .line 156
    sget-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->INSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    return-object v0

    .line 158
    :cond_6a
    sget-object v0, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->ON_BORDER:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    return-object v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .registers 7

    .line 101
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 102
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 103
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 105
    const-string v3, "latitude"

    iget-wide v4, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLatitude:D

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 106
    const-string v3, "longitude"

    iget-wide v4, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mLongitude:D

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 107
    const-string v3, "center"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 108
    const-string v2, "majorAxis"

    iget v3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mSemiMajorAxis:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 109
    const-string v2, "minorAxis"

    iget v3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mSemiMinorAxis:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 110
    const-string v2, "orientation"

    iget-wide v3, p0, Lcom/android/server/wifi/AfcEllipseLocation;->mOrientation:D

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 111
    const-string v2, "ellipse"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 114
    const-string v2, "height"

    iget-wide v3, p0, Lcom/android/server/wifi/AfcLocation;->mHeight:D

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 115
    const-string v2, "verticalUncertainty"

    iget-wide v3, p0, Lcom/android/server/wifi/AfcLocation;->mVerticalUncertainty:D

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 116
    const-string v2, "height_type"

    iget-object v3, p0, Lcom/android/server/wifi/AfcLocation;->mHeightType:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    const-string v2, "elevation"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 118
    const-string v1, "indoorDeployment"

    iget p0, p0, Lcom/android/server/wifi/AfcLocation;->mLocationType:I

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_62} :catch_63

    return-object v0

    :catch_63
    move-exception p0

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encountered error when building JSON object: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiAfcEllipseLocation"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
