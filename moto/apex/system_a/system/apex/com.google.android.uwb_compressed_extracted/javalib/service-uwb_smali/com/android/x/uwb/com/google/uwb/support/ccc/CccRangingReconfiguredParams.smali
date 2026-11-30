.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;
.super Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;
.source "CccRangingReconfiguredParams.java"


# instance fields
.field private final mRangeDataAoaAzimuthLower:Ljava/lang/Double;

.field private final mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

.field private final mRangeDataAoaElevationLower:Ljava/lang/Double;

.field private final mRangeDataAoaElevationUpper:Ljava/lang/Double;

.field private final mRangeDataNtfConfig:Ljava/lang/Integer;

.field private final mRangeDataProximityFar:Ljava/lang/Integer;

.field private final mRangeDataProximityNear:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)V
    .registers 8

    .line 70
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 72
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    .line 73
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    .line 74
    iput-object p4, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    .line 75
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    .line 76
    iput-object p6, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    .line 77
    iput-object p7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;
    .registers 3

    .line 124
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 128
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 130
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    move-result-object p0

    return-object p0

    .line 133
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 125
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;
    .registers 4

    .line 138
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;-><init>()V

    .line 140
    const-string v1, "update_range_data_ntf_config"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 141
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    .line 144
    :cond_14
    const-string v1, "update_range_data_proximity_near"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 146
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 145
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->setRangeDataProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    .line 149
    :cond_23
    const-string v1, "update_range_data_proximity_far"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 151
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 150
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->setRangeDataProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    .line 154
    :cond_32
    const-string v1, "range_data_aoa_azimuth_lower"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 156
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 155
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->setRangeDataAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    .line 159
    :cond_41
    const-string v1, "range_data_aoa_azimuth_upper"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 161
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 160
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->setRangeDataAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    .line 164
    :cond_50
    const-string v1, "range_data_aoa_elevation_lower"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 166
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 165
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->setRangeDataAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    .line 169
    :cond_5f
    const-string v1, "range_data_aoa_elevation_upper"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 171
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 170
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->setRangeDataAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;

    .line 174
    :cond_6e
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getRangeDataAoaAzimuthLower()Ljava/lang/Double;
    .registers 1

    .line 266
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataAoaAzimuthUpper()Ljava/lang/Double;
    .registers 1

    .line 271
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataAoaElevationLower()Ljava/lang/Double;
    .registers 1

    .line 276
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataAoaElevationUpper()Ljava/lang/Double;
    .registers 1

    .line 281
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataNtfConfig()Ljava/lang/Integer;
    .registers 1

    .line 251
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    return-object p0
.end method

.method public getRangeDataProximityFar()Ljava/lang/Integer;
    .registers 1

    .line 261
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    return-object p0
.end method

.method public getRangeDataProximityNear()Ljava/lang/Integer;
    .registers 1

    .line 256
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 6

    .line 87
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 88
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    if-eqz v1, :cond_11

    .line 89
    const-string v2, "update_range_data_ntf_config"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 92
    :cond_11
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-eqz v1, :cond_1e

    .line 93
    const-string v2, "update_range_data_proximity_near"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 96
    :cond_1e
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-eqz v1, :cond_2b

    .line 97
    const-string v2, "update_range_data_proximity_far"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 100
    :cond_2b
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-eqz v1, :cond_38

    .line 101
    const-string v2, "range_data_aoa_azimuth_lower"

    .line 102
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 101
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 105
    :cond_38
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-eqz v1, :cond_45

    .line 106
    const-string v2, "range_data_aoa_azimuth_upper"

    .line 107
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 106
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 110
    :cond_45
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-eqz v1, :cond_52

    .line 111
    const-string v2, "range_data_aoa_elevation_lower"

    .line 112
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 111
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 115
    :cond_52
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-eqz p0, :cond_5f

    .line 116
    const-string v1, "range_data_aoa_elevation_upper"

    .line 117
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    .line 116
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    :cond_5f
    return-object v0
.end method
