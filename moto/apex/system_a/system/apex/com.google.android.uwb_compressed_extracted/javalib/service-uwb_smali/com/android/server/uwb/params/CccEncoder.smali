.class public Lcom/android/server/uwb/params/CccEncoder;
.super Lcom/android/server/uwb/params/TlvEncoder;
.source "CccEncoder.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 40
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvEncoder;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/server/uwb/params/CccEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private getTlvBufferFromCccOpenRangingParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 20

    move-object/from16 v0, p0

    .line 57
    move-object/from16 v1, p1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    .line 58
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getHoppingConfigMode()I

    move-result v2

    .line 59
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getHoppingSequence()I

    move-result v3

    .line 60
    iget-object v4, v0, Lcom/android/server/uwb/params/CccEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 61
    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/DeviceConfigFacade;->isFiraSupportedExtensionForCCC()Z

    move-result v4

    .line 65
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getProtocolVersion()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;->toBytes()[B

    move-result-object v5

    const/4 v6, 0x5

    const/16 v7, 0xa0

    const/4 v8, 0x3

    const/4 v9, 0x4

    const/16 v10, 0xa3

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eq v2, v13, :cond_3f

    if-eq v2, v11, :cond_30

    move v2, v12

    goto :goto_4d

    :cond_30
    if-nez v3, :cond_38

    if-eqz v4, :cond_36

    move v2, v10

    goto :goto_4d

    :cond_36
    move v2, v11

    goto :goto_4d

    :cond_38
    if-eqz v4, :cond_3d

    const/16 v2, 0xa2

    goto :goto_4d

    :cond_3d
    move v2, v9

    goto :goto_4d

    :cond_3f
    if-nez v3, :cond_48

    if-eqz v4, :cond_46

    const/16 v2, 0xa1

    goto :goto_4d

    :cond_46
    move v2, v8

    goto :goto_4d

    :cond_48
    if-eqz v4, :cond_4c

    move v2, v7

    goto :goto_4d

    :cond_4c
    move v2, v6

    .line 101
    :goto_4d
    new-instance v3, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    .line 103
    iget-object v4, v0, Lcom/android/server/uwb/params/CccEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/DeviceConfigFacade;->isFiraSupportedExtensionForCCC()Z

    move-result v4

    if-eqz v4, :cond_61

    const/16 v4, -0x60

    goto :goto_62

    :cond_61
    move v4, v13

    .line 102
    :goto_62
    invoke-virtual {v3, v12, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 106
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getChannel()I

    move-result v4

    int-to-byte v4, v4

    invoke-virtual {v3, v9, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 108
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getNumResponderNodes()I

    move-result v4

    int-to-byte v4, v4

    .line 107
    invoke-virtual {v3, v6, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 110
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRanMultiplier()I

    move-result v4

    mul-int/lit8 v4, v4, 0x60

    const/16 v6, 0x9

    .line 109
    invoke-virtual {v3, v6, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    const/16 v4, 0x11

    .line 111
    invoke-virtual {v3, v4, v13}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 113
    invoke-virtual {v3, v8, v13}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 116
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getNumSlotsPerRound()I

    move-result v4

    int-to-byte v4, v4

    const/16 v14, 0x1b

    .line 115
    invoke-virtual {v3, v14, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    const/16 v4, 0x2c

    int-to-byte v2, v2

    .line 117
    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    aget-byte v3, v5, v13

    aget-byte v4, v5, v12

    new-array v5, v11, [B

    aput-byte v3, v5, v12

    aput-byte v4, v5, v13

    .line 118
    invoke-virtual {v2, v10, v11, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 121
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getUwbConfig()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0xa4

    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 123
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getPulseShapeCombo()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;->toBytes()[B

    move-result-object v3

    aget-byte v3, v3, v12

    const/16 v4, 0xa5

    .line 122
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 124
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getUrskTtl()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0xa6

    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 129
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getNumChapsPerSlot()I

    move-result v3

    mul-int/lit16 v3, v3, 0x190

    int-to-short v3, v3

    const/16 v4, 0x8

    .line 128
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 131
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getSyncCodeIndex()I

    move-result v3

    int-to-byte v3, v3

    const/16 v4, 0x14

    .line 130
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 132
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getStsIndex()I

    move-result v3

    if-eqz v3, :cond_fb

    const/16 v3, 0xa

    .line 133
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getStsIndex()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 135
    :cond_fb
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getHoppingConfigMode()I

    move-result v3

    if-eqz v3, :cond_10e

    .line 136
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getHopModeKey()I

    move-result v3

    if-eqz v3, :cond_10e

    .line 137
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getHopModeKey()I

    move-result v3

    invoke-virtual {v2, v7, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 139
    :cond_10e
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v3

    const-wide/16 v14, 0x0

    cmp-long v3, v3, v14

    const/16 v4, 0x2b

    if-lez v3, :cond_122

    .line 141
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v14

    .line 140
    invoke-virtual {v2, v4, v14, v15}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putLong(IJ)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_131

    .line 142
    :cond_122
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v16

    cmp-long v3, v16, v14

    if-eqz v3, :cond_131

    .line 144
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v14

    .line 143
    invoke-virtual {v2, v4, v14, v15}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putLong(IJ)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 146
    :cond_131
    :goto_131
    iget-object v0, v0, Lcom/android/server/uwb/params/CccEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccSupportedRangeDataNtfConfig()Z

    move-result v0

    const/16 v3, 0xe

    if-eqz v0, :cond_1bc

    .line 149
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfConfig()I

    move-result v0

    int-to-byte v0, v0

    .line 148
    invoke-virtual {v2, v3, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 151
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfProximityNear()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0xf

    .line 150
    invoke-virtual {v0, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 153
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfProximityFar()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0x10

    .line 152
    invoke-virtual {v0, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 155
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfConfig()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/uwb/params/CccEncoder;->hasAoaBoundInRangeDataNtfConfig(I)Z

    move-result v0

    if-eqz v0, :cond_1bf

    .line 162
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfAoaAzimuthLower()D

    move-result-wide v14

    .line 161
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v0

    const/4 v3, 0x7

    .line 160
    invoke-static {v0, v6, v3}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v0

    invoke-static {v0, v4}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v0

    int-to-short v0, v0

    .line 165
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfAoaAzimuthUpper()D

    move-result-wide v14

    .line 164
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v5

    .line 163
    invoke-static {v5, v6, v3}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v5

    invoke-static {v5, v4}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v5

    int-to-short v5, v5

    .line 168
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfAoaElevationLower()D

    move-result-wide v14

    .line 167
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v7

    .line 166
    invoke-static {v7, v6, v3}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v7

    invoke-static {v7, v4}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v7

    int-to-short v7, v7

    .line 171
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRangeDataNtfAoaElevationUpper()D

    move-result-wide v14

    .line 170
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v1

    .line 169
    invoke-static {v1, v6, v3}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v1

    invoke-static {v1, v4}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v1

    int-to-short v1, v1

    new-array v3, v9, [S

    aput-short v0, v3, v12

    aput-short v5, v3, v13

    aput-short v7, v3, v11

    aput-short v1, v3, v8

    const/16 v0, 0x1d

    .line 156
    invoke-virtual {v2, v0, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShortArray(I[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_1bf

    .line 176
    :cond_1bc
    invoke-virtual {v2, v3, v12}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 179
    :cond_1bf
    :goto_1bf
    invoke-virtual {v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object v0

    return-object v0
.end method

.method private getTlvBufferFromCccRangingReconfiguredParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 10

    .line 183
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    .line 184
    new-instance p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    .line 186
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataNtfConfig()Ljava/lang/Integer;

    move-result-object v0

    .line 187
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataProximityNear()Ljava/lang/Integer;

    move-result-object v1

    .line 188
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataProximityFar()Ljava/lang/Integer;

    move-result-object v2

    .line 189
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaAzimuthLower()Ljava/lang/Double;

    move-result-object v3

    .line 190
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaAzimuthUpper()Ljava/lang/Double;

    move-result-object v4

    .line 191
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaElevationLower()Ljava/lang/Double;

    move-result-object v5

    .line 192
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;->getRangeDataAoaElevationUpper()Ljava/lang/Double;

    move-result-object p1

    if-eqz v0, :cond_2f

    .line 196
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    int-to-byte v6, v6

    const/16 v7, 0xe

    .line 195
    invoke-virtual {p0, v7, v6}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_2f
    if-eqz v1, :cond_3b

    .line 200
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-short v1, v1

    const/16 v6, 0xf

    .line 199
    invoke-virtual {p0, v6, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_3b
    const/16 v1, 0x10

    if-eqz v2, :cond_47

    .line 204
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-short v2, v2

    .line 203
    invoke-virtual {p0, v1, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_47
    if-eqz v0, :cond_fa

    .line 206
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/uwb/params/CccEncoder;->hasAoaBoundInRangeDataNtfConfig(I)Z

    move-result v0

    if-eqz v0, :cond_fa

    if-eqz v3, :cond_57

    if-nez v4, :cond_5b

    :cond_57
    if-eqz v5, :cond_fa

    if-eqz p1, :cond_fa

    :cond_5b
    if-eqz v3, :cond_62

    .line 210
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    goto :goto_67

    :cond_62
    const-wide v2, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 209
    :goto_67
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    if-eqz v4, :cond_72

    .line 213
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    goto :goto_77

    :cond_72
    const-wide v2, 0x400921fb54442d18L    # Math.PI

    .line 212
    :goto_77
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    if-eqz v5, :cond_82

    .line 216
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    goto :goto_87

    :cond_82
    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 215
    :goto_87
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    if-eqz p1, :cond_92

    .line 219
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    goto :goto_97

    :cond_92
    const-wide v4, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 218
    :goto_97
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 227
    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v0

    float-to-double v4, v0

    .line 226
    invoke-static {v4, v5}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v0

    const/16 v4, 0x9

    const/4 v5, 0x7

    .line 225
    invoke-static {v0, v4, v5}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v0

    invoke-static {v0, v1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v0

    int-to-short v0, v0

    .line 230
    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    float-to-double v6, v2

    .line 229
    invoke-static {v6, v7}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v2

    .line 228
    invoke-static {v2, v4, v5}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v2

    invoke-static {v2, v1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v2

    int-to-short v2, v2

    .line 233
    invoke-virtual {v3}, Ljava/lang/Double;->floatValue()F

    move-result v3

    float-to-double v6, v3

    .line 232
    invoke-static {v6, v7}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v3

    .line 231
    invoke-static {v3, v4, v5}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v3

    invoke-static {v3, v1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v3

    int-to-short v3, v3

    .line 236
    invoke-virtual {p1}, Ljava/lang/Double;->floatValue()F

    move-result p1

    float-to-double v6, p1

    .line 235
    invoke-static {v6, v7}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result p1

    .line 234
    invoke-static {p1, v4, v5}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result p1

    invoke-static {p1, v1}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result p1

    int-to-short p1, p1

    const/4 v1, 0x4

    new-array v1, v1, [S

    const/4 v4, 0x0

    aput-short v0, v1, v4

    const/4 v0, 0x1

    aput-short v2, v1, v0

    const/4 v0, 0x2

    aput-short v3, v1, v0

    const/4 v0, 0x3

    aput-short p1, v1, v0

    const/16 p1, 0x1d

    .line 221
    invoke-virtual {p0, p1, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShortArray(I[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 240
    :cond_fa
    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0
.end method

.method private static hasAoaBoundInRangeDataNtfConfig(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x3

    if-eq p0, v0, :cond_f

    const/4 v0, 0x4

    if-eq p0, v0, :cond_f

    const/4 v0, 0x6

    if-eq p0, v0, :cond_f

    const/4 v0, 0x7

    if-ne p0, v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 3

    .line 46
    instance-of p2, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-eqz p2, :cond_9

    .line 47
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/CccEncoder;->getTlvBufferFromCccOpenRangingParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    .line 50
    :cond_9
    instance-of p2, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    if-eqz p2, :cond_12

    .line 51
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/CccEncoder;->getTlvBufferFromCccRangingReconfiguredParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method
