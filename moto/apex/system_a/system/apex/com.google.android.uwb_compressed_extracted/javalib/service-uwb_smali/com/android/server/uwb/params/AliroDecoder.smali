.class public Lcom/android/server/uwb/params/AliroDecoder;
.super Lcom/android/server/uwb/params/TlvDecoder;
.source "AliroDecoder.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 93
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvDecoder;-><init>()V

    .line 94
    iput-object p1, p0, Lcom/android/server/uwb/params/AliroDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private getAliroRangingStartedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;
    .registers 6

    const/16 p0, 0xa0

    .line 119
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object p0

    .line 120
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    const/16 v0, 0xa1

    .line 125
    :try_start_16
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getLong(I)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_1e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_1e} :catch_1f

    goto :goto_29

    :catch_1f
    const/16 v0, 0x2b

    .line 127
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getLong(I)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 130
    :goto_29
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;

    invoke-direct {v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;-><init>()V

    const/16 v3, 0xa

    .line 132
    invoke-virtual {p1, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->setStartingStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;

    move-result-object v2

    .line 133
    invoke-virtual {v2, p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;

    move-result-object p0

    .line 135
    invoke-virtual {p0, v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->setUwbTime0(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0x9

    .line 137
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x60

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0x14

    .line 138
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;

    move-result-object p0

    .line 139
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;

    move-result-object p0

    return-object p0
.end method

.method private getAliroRangingStoppedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;
    .registers 2

    const/16 p0, 0xa8

    .line 332
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 333
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;

    invoke-direct {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;-><init>()V

    .line 334
    invoke-virtual {p1, p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;->setLastStsIndexUsed(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;

    move-result-object p0

    .line 335
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;

    move-result-object p0

    return-object p0
.end method

.method private getAliroSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 144
    const-string v2, "AliroDecoder"

    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    invoke-direct {v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;-><init>()V

    const/16 v4, 0xad

    .line 148
    :try_start_d
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4
    :try_end_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d .. :try_end_11} :catch_12

    goto :goto_1d

    .line 150
    :catch_12
    const-string v4, "ALIRO_SUPPORTED_PROTOCOL_VERSION not found"

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v4, 0xa4

    .line 151
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    .line 154
    :goto_1d
    array-length v5, v4

    const/4 v6, 0x2

    rem-int/2addr v5, v6

    if-nez v5, :cond_24e

    const/4 v5, 0x0

    move v7, v5

    .line 158
    :goto_24
    array-length v8, v4

    if-ge v7, v8, :cond_31

    .line 159
    invoke-static {v4, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v7, v7, 0x2

    goto :goto_24

    :cond_31
    const/16 v4, 0xa5

    .line 161
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    move v7, v5

    .line 162
    :goto_38
    array-length v8, v4

    if-ge v7, v8, :cond_43

    .line 163
    aget-byte v8, v4, v7

    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_38

    :cond_43
    const/16 v4, 0xa6

    .line 165
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    move v7, v5

    .line 166
    :goto_4a
    array-length v8, v4

    if-ge v7, v8, :cond_57

    .line 167
    invoke-static {v4, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_4a

    :cond_57
    const/16 v4, 0xa7

    .line 172
    :try_start_59
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4
    :try_end_61
    .catch Ljava/lang/IllegalArgumentException; {:try_start_59 .. :try_end_61} :catch_62

    goto :goto_6f

    .line 174
    :catch_62
    const-string v7, "CCC_SUPPORTED_RAN_MULTIPLIER not a 4 byte value"

    invoke-static {v2, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 178
    :goto_6f
    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    const/16 v4, 0xa0

    .line 180
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    const/4 v7, 0x1

    .line 181
    invoke-static {v4, v7}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_87

    const/4 v8, 0x3

    .line 182
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 184
    :cond_87
    invoke-static {v4, v6}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v8

    const/4 v9, 0x4

    if-eqz v8, :cond_91

    .line 185
    invoke-virtual {v3, v9}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 187
    :cond_91
    invoke-static {v4, v9}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_9b

    const/4 v8, 0x6

    .line 188
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_9b
    const/16 v8, 0x8

    .line 190
    invoke-static {v4, v8}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v10

    if-eqz v10, :cond_a6

    .line 191
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_a6
    const/16 v10, 0x10

    .line 193
    invoke-static {v4, v10}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v11

    const/16 v12, 0x9

    if-eqz v11, :cond_b3

    .line 194
    invoke-virtual {v3, v12}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_b3
    const/16 v11, 0x20

    .line 196
    invoke-static {v4, v11}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_c0

    const/16 v13, 0xc

    .line 197
    invoke-virtual {v3, v13}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_c0
    const/16 v13, 0x40

    .line 199
    invoke-static {v4, v13}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_cd

    const/16 v4, 0x18

    .line 200
    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 203
    :cond_cd
    iget-object v4, v0, Lcom/android/server/uwb/params/AliroDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccSupportedSyncCodesLittleEndian()Z

    move-result v4

    const/16 v14, 0xa1

    if-eqz v4, :cond_102

    .line 204
    invoke-virtual {v1, v14}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    move v14, v5

    .line 205
    :goto_e0
    array-length v15, v4

    if-ge v14, v15, :cond_121

    .line 206
    aget-byte v15, v4, v14

    move v9, v5

    :goto_e6
    if-ge v9, v8, :cond_fc

    shl-int v16, v7, v9

    and-int v16, v15, v16

    if-eqz v16, :cond_f7

    mul-int/lit8 v16, v14, 0x8

    add-int v16, v16, v9

    add-int/lit8 v8, v16, 0x1

    .line 210
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_f7
    add-int/lit8 v9, v9, 0x1

    const/16 v8, 0x8

    goto :goto_e6

    :cond_fc
    add-int/lit8 v14, v14, 0x1

    const/16 v8, 0x8

    const/4 v9, 0x4

    goto :goto_e0

    .line 215
    :cond_102
    invoke-virtual {v1, v14}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    move v8, v5

    :goto_10f
    if-ge v8, v11, :cond_121

    shl-int v9, v7, v8

    .line 217
    invoke-static {v4, v9}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_11e

    add-int/lit8 v9, v8, 0x1

    .line 218
    invoke-virtual {v3, v9}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_11e
    add-int/lit8 v8, v8, 0x1

    goto :goto_10f

    :cond_121
    const/16 v4, 0xaa

    const/4 v8, 0x5

    const/16 v9, 0xa3

    .line 224
    :try_start_126
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    .line 225
    invoke-virtual {v1, v9}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Byte;->byteValue()B

    move-result v14

    .line 226
    array-length v15, v4

    move v10, v5

    :goto_134
    if-ge v10, v15, :cond_172

    aget-byte v11, v4, v10

    .line 227
    invoke-static {v14, v7}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v17

    if-eqz v17, :cond_143

    if-ne v11, v8, :cond_143

    .line 228
    invoke-virtual {v3, v11}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 230
    :cond_143
    invoke-static {v14, v6}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v17

    if-eqz v17, :cond_14e

    if-ne v11, v12, :cond_14e

    .line 231
    invoke-virtual {v3, v11}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    :try_end_14e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_126 .. :try_end_14e} :catch_153

    :cond_14e
    add-int/lit8 v10, v10, 0x1

    const/16 v11, 0x20

    goto :goto_134

    .line 235
    :catch_153
    const-string v4, "CCC_PRIORITIZED_CHANNEL_LIST not found"

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    invoke-virtual {v1, v9}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 237
    invoke-static {v4, v7}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_169

    .line 238
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 240
    :cond_169
    invoke-static {v4, v6}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_172

    .line 241
    invoke-virtual {v3, v12}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 245
    :cond_172
    iget-object v0, v0, Lcom/android/server/uwb/params/AliroDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 246
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isFiraSupportedExtensionForCCC()Z

    move-result v0

    const/16 v4, 0xa2

    .line 248
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    if-eqz v0, :cond_18b

    const/16 v8, 0x10

    goto :goto_18d

    :cond_18b
    const/16 v8, 0x80

    .line 249
    :goto_18d
    invoke-static {v4, v8}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_196

    .line 253
    invoke-virtual {v3, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_196
    if-eqz v0, :cond_19a

    const/16 v13, 0x8

    .line 255
    :cond_19a
    invoke-static {v4, v13}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1a3

    .line 259
    invoke-virtual {v3, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_1a3
    if-eqz v0, :cond_1a7

    const/4 v9, 0x4

    goto :goto_1a9

    :cond_1a7
    const/16 v9, 0x20

    .line 261
    :goto_1a9
    invoke-static {v4, v9}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1b2

    .line 265
    invoke-virtual {v3, v6}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_1b2
    if-eqz v0, :cond_1b6

    move v8, v7

    goto :goto_1b8

    :cond_1b6
    const/16 v8, 0x8

    .line 267
    :goto_1b8
    invoke-static {v4, v8}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1c1

    .line 271
    invoke-virtual {v3, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_1c1
    if-eqz v0, :cond_1c4

    goto :goto_1c6

    :cond_1c4
    const/16 v6, 0x10

    .line 273
    :goto_1c6
    invoke-static {v4, v6}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v0

    if-eqz v0, :cond_1cf

    .line 277
    invoke-virtual {v3, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    :cond_1cf
    const/16 v0, 0xa8

    .line 281
    :try_start_1d1
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 282
    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setMaxRangingSessionNumber(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    :try_end_1dc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d1 .. :try_end_1dc} :catch_1dd

    goto :goto_1e2

    .line 284
    :catch_1dd
    const-string v0, "SUPPORTED_MAX_RANGING_SESSION_NUMBER not found"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1e2
    const/16 v0, 0xa9

    .line 288
    :try_start_1e4
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 289
    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setMinUwbInitiationTimeMs(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    :try_end_1ef
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e4 .. :try_end_1ef} :catch_1f0

    goto :goto_1f5

    .line 291
    :catch_1f0
    const-string v0, "SUPPORTED_MIN_UWB_INITIATION_TIME_MS not found"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1f5
    const/16 v0, 0xab

    .line 297
    :try_start_1f7
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    .line 298
    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->setUwbsMaxPPM(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    :try_end_202
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f7 .. :try_end_202} :catch_203

    goto :goto_208

    .line 300
    :catch_203
    const-string v0, "CCC_SUPPORTED_UWBS_MAX_PPM not found"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_208
    const/16 v0, 0xac

    .line 304
    :try_start_20a
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 305
    invoke-static {v4, v5}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v6

    if-eqz v6, :cond_21b

    .line 306
    invoke-virtual {v3, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addMacMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    .line 308
    :cond_21b
    invoke-static {v4, v7}, Lcom/android/server/uwb/params/AliroDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_249

    .line 309
    invoke-virtual {v3, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addMacMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;
    :try_end_224
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20a .. :try_end_224} :catch_225

    goto :goto_249

    .line 312
    :catch_225
    const-string v4, "ALIRO_SUPPORTED_MAC_MODES 1 byte TLV not found, trying byte array"

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    :try_start_22a
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v0

    if-eqz v0, :cond_23e

    .line 315
    array-length v1, v0

    if-lez v1, :cond_23e

    .line 316
    array-length v1, v0

    :goto_234
    if-ge v5, v1, :cond_249

    aget-byte v4, v0, v5

    .line 317
    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->addMacMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_234

    .line 320
    :cond_23e
    const-string v0, "ALIRO_SUPPORTED_MAC_MODES TLV present but empty"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_243
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22a .. :try_end_243} :catch_244

    goto :goto_249

    .line 323
    :catch_244
    const-string v0, "ALIRO_SUPPORTED_MAC_MODES not found in TLV set"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    :cond_249
    :goto_249
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object v0

    return-object v0

    .line 155
    :cond_24e
    const-string v0, "Invalid supported protocol versions len "

    array-length v1, v4

    invoke-static {v0, v1}, Lcom/android/server/uwb/params/CccDecoder$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static isBitSet(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getParams(Lcom/android/server/uwb/params/TlvDecoderBuffer;Ljava/lang/Class;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/base/Params;
    .registers 4

    .line 101
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_d

    .line 102
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/AliroDecoder;->getAliroRangingStartedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;

    move-result-object p0

    return-object p0

    .line 104
    :cond_d
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1a

    .line 105
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/AliroDecoder;->getAliroSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroSpecificationParams;

    move-result-object p0

    return-object p0

    .line 107
    :cond_1a
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_27

    .line 108
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/AliroDecoder;->getAliroRangingStoppedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;

    move-result-object p0

    return-object p0

    :cond_27
    const/4 p0, 0x0

    return-object p0
.end method
