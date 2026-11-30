.class public Lcom/android/server/uwb/params/AliroEncoder;
.super Lcom/android/server/uwb/params/TlvEncoder;
.source "AliroEncoder.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvEncoder;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/uwb/params/AliroEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private getTlvBufferFromAliroOpenRangingParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 20

    move-object/from16 v0, p0

    .line 57
    move-object/from16 v1, p1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    .line 58
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getHoppingConfigMode()I

    move-result v2

    .line 59
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getHoppingSequence()I

    move-result v3

    .line 60
    iget-object v4, v0, Lcom/android/server/uwb/params/AliroEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 61
    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/DeviceConfigFacade;->isFiraSupportedExtensionForCCC()Z

    move-result v4

    .line 65
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getProtocolVersion()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;->toBytes()[B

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

    .line 102
    :goto_4d
    new-instance v3, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    .line 104
    iget-object v4, v0, Lcom/android/server/uwb/params/AliroEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/DeviceConfigFacade;->isFiraSupportedExtensionForCCC()Z

    move-result v4

    if-eqz v4, :cond_61

    const/16 v4, -0x60

    goto :goto_62

    :cond_61
    move v4, v13

    .line 103
    :goto_62
    invoke-virtual {v3, v12, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 109
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getChannel()I

    move-result v4

    int-to-byte v4, v4

    invoke-virtual {v3, v9, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 111
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getNumResponderNodes()I

    move-result v4

    int-to-byte v4, v4

    .line 110
    invoke-virtual {v3, v6, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 113
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRanMultiplier()I

    move-result v4

    mul-int/lit8 v4, v4, 0x60

    const/16 v6, 0x9

    .line 112
    invoke-virtual {v3, v6, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    const/16 v4, 0x11

    .line 114
    invoke-virtual {v3, v4, v13}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 116
    invoke-virtual {v3, v8, v13}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 119
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getNumSlotsPerRound()I

    move-result v4

    int-to-byte v4, v4

    const/16 v14, 0x1b

    .line 118
    invoke-virtual {v3, v14, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    const/16 v4, 0x2c

    int-to-byte v2, v2

    .line 120
    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    aget-byte v3, v5, v13

    aget-byte v4, v5, v12

    new-array v5, v11, [B

    aput-byte v3, v5, v12

    aput-byte v4, v5, v13

    .line 121
    invoke-virtual {v2, v10, v11, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 124
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getUwbConfig()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0xa4

    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 126
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getPulseShapeCombo()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->toBytes()[B

    move-result-object v3

    aget-byte v3, v3, v12

    const/16 v4, 0xa5

    .line 125
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 127
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getUrskTtl()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0xa6

    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 132
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getNumChapsPerSlot()I

    move-result v3

    mul-int/lit16 v3, v3, 0x190

    int-to-short v3, v3

    const/16 v4, 0x8

    .line 131
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 134
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getSyncCodeIndex()I

    move-result v3

    int-to-byte v3, v3

    const/16 v4, 0x14

    .line 133
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 136
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getMacModeRound()I

    move-result v3

    shl-int/lit8 v3, v3, 0x6

    .line 137
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getMacModeOffset()I

    move-result v4

    or-int/2addr v3, v4

    int-to-byte v3, v3

    const/16 v4, 0xa9

    .line 135
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 139
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getSessionKey()[B

    move-result-object v3

    if-eqz v3, :cond_109

    const/16 v4, 0x45

    .line 141
    invoke-virtual {v2, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 144
    :cond_109
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getStsIndex()I

    move-result v3

    if-eqz v3, :cond_118

    const/16 v3, 0xa

    .line 145
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getStsIndex()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 147
    :cond_118
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getHoppingConfigMode()I

    move-result v3

    if-eqz v3, :cond_12b

    .line 148
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getHopModeKey()I

    move-result v3

    if-eqz v3, :cond_12b

    .line 149
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getHopModeKey()I

    move-result v3

    invoke-virtual {v2, v7, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 151
    :cond_12b
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v3

    const-wide/16 v14, 0x0

    cmp-long v3, v3, v14

    const/16 v4, 0x2b

    if-lez v3, :cond_13f

    .line 153
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getAbsoluteInitiationTimeUs()J

    move-result-wide v14

    .line 152
    invoke-virtual {v2, v4, v14, v15}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putLong(IJ)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_14e

    .line 154
    :cond_13f
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v16

    cmp-long v3, v16, v14

    if-eqz v3, :cond_14e

    .line 156
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v14

    .line 155
    invoke-virtual {v2, v4, v14, v15}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putLong(IJ)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 159
    :cond_14e
    :goto_14e
    iget-object v0, v0, Lcom/android/server/uwb/params/AliroEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccSupportedRangeDataNtfConfig()Z

    move-result v0

    const/16 v3, 0xe

    if-eqz v0, :cond_1d9

    .line 162
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfConfig()I

    move-result v0

    int-to-byte v0, v0

    .line 161
    invoke-virtual {v2, v3, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 164
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfProximityNear()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0xf

    .line 163
    invoke-virtual {v0, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 166
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfProximityFar()I

    move-result v3

    int-to-short v3, v3

    const/16 v4, 0x10

    .line 165
    invoke-virtual {v0, v4, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 168
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfConfig()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/uwb/params/AliroEncoder;->hasAoaBoundInRangeDataNtfConfig(I)Z

    move-result v0

    if-eqz v0, :cond_1dc

    .line 175
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfAoaAzimuthLower()D

    move-result-wide v14

    .line 174
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v0

    const/4 v3, 0x7

    .line 173
    invoke-static {v0, v6, v3}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v0

    invoke-static {v0, v4}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v0

    int-to-short v0, v0

    .line 178
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfAoaAzimuthUpper()D

    move-result-wide v14

    .line 177
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v5

    .line 176
    invoke-static {v5, v6, v3}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v5

    invoke-static {v5, v4}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v5

    int-to-short v5, v5

    .line 181
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfAoaElevationLower()D

    move-result-wide v14

    .line 180
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v7

    .line 179
    invoke-static {v7, v6, v3}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v7

    invoke-static {v7, v4}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v7

    int-to-short v7, v7

    .line 184
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRangeDataNtfAoaElevationUpper()D

    move-result-wide v14

    .line 183
    invoke-static {v14, v15}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v1

    .line 182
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

    .line 169
    invoke-virtual {v2, v0, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShortArray(I[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_1dc

    .line 189
    :cond_1d9
    invoke-virtual {v2, v3, v12}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 192
    :cond_1dc
    :goto_1dc
    invoke-virtual {v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object v0

    return-object v0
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

    .line 50
    instance-of p2, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-eqz p2, :cond_9

    .line 51
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/AliroEncoder;->getTlvBufferFromAliroOpenRangingParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method
