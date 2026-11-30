.class public Lcom/android/server/uwb/params/CccDecoder;
.super Lcom/android/server/uwb/params/TlvDecoder;
.source "CccDecoder.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 89
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvDecoder;-><init>()V

    .line 90
    iput-object p1, p0, Lcom/android/server/uwb/params/CccDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private getCccRangingStartedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;
    .registers 6

    const/16 p0, 0xa0

    .line 114
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object p0

    .line 115
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    const/16 v0, 0xa1

    .line 120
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

    .line 122
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getLong(I)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 125
    :goto_29
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;

    invoke-direct {v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;-><init>()V

    const/16 v3, 0xa

    .line 127
    invoke-virtual {p1, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->setStartingStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;

    move-result-object v2

    .line 128
    invoke-virtual {v2, p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->setHopModeKey(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;

    move-result-object p0

    .line 130
    invoke-virtual {p0, v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->setUwbTime0(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0x9

    .line 132
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x60

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0x14

    .line 133
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;

    move-result-object p0

    .line 134
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;

    move-result-object p0

    return-object p0
.end method

.method private getCccRangingStoppedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;
    .registers 2

    const/16 p0, 0xa8

    .line 302
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 303
    new-instance p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;

    invoke-direct {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;-><init>()V

    .line 304
    invoke-virtual {p1, p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;->setLastStsIndexUsed(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;

    move-result-object p0

    .line 305
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;

    move-result-object p0

    return-object p0
.end method

.method private getCccSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 138
    const-string v2, "CccDecoder"

    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    invoke-direct {v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;-><init>()V

    const/16 v4, 0xa4

    .line 139
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    .line 140
    array-length v5, v4

    const/4 v6, 0x2

    rem-int/2addr v5, v6

    if-nez v5, :cond_22c

    const/4 v5, 0x0

    move v7, v5

    .line 144
    :goto_18
    array-length v8, v4

    if-ge v7, v8, :cond_25

    .line 145
    invoke-static {v4, v7}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v7, v7, 0x2

    goto :goto_18

    :cond_25
    const/16 v7, 0xa5

    .line 147
    invoke-virtual {v1, v7}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v7

    .line 148
    iget-object v8, v0, Lcom/android/server/uwb/params/CccDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v8}, Lcom/android/server/uwb/UwbInjector;->isCccSupportedTwoByteConfigIdLittleEndian()Z

    move-result v8

    const/16 v9, 0x8

    if-eqz v8, :cond_57

    .line 149
    array-length v8, v7

    rem-int/2addr v8, v6

    if-nez v8, :cond_4f

    move v4, v5

    .line 153
    :goto_3a
    array-length v8, v7

    if-ge v4, v8, :cond_63

    add-int/lit8 v8, v4, 0x1

    .line 154
    aget-byte v8, v7, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v9

    aget-byte v10, v7, v4

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v8, v10

    .line 155
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x2

    goto :goto_3a

    .line 150
    :cond_4f
    const-string v0, "Invalid supported configs len "

    array-length v1, v4

    invoke-static {v0, v1}, Lcom/android/server/uwb/params/CccDecoder$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    :goto_55
    const/4 v0, 0x0

    return-object v0

    :cond_57
    move v4, v5

    .line 158
    :goto_58
    array-length v8, v7

    if-ge v4, v8, :cond_63

    .line 159
    aget-byte v8, v7, v4

    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_58

    :cond_63
    const/16 v4, 0xa6

    .line 163
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    move v7, v5

    .line 164
    :goto_6a
    array-length v8, v4

    if-ge v7, v8, :cond_77

    .line 165
    invoke-static {v4, v7}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_6a

    :cond_77
    const/16 v4, 0xa7

    .line 169
    :try_start_79
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4
    :try_end_81
    .catch Ljava/lang/IllegalArgumentException; {:try_start_79 .. :try_end_81} :catch_82

    goto :goto_8f

    .line 171
    :catch_82
    const-string v7, "CCC_SUPPORTED_RAN_MULTIPLIER not a 4 byte value"

    invoke-static {v2, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 175
    :goto_8f
    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    const/16 v4, 0xa0

    .line 177
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    const/4 v7, 0x1

    .line 178
    invoke-static {v4, v7}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_a7

    const/4 v8, 0x3

    .line 179
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 181
    :cond_a7
    invoke-static {v4, v6}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    const/4 v10, 0x4

    if-eqz v8, :cond_b1

    .line 182
    invoke-virtual {v3, v10}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 184
    :cond_b1
    invoke-static {v4, v10}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_bb

    const/4 v8, 0x6

    .line 185
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 187
    :cond_bb
    invoke-static {v4, v9}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_c4

    .line 188
    invoke-virtual {v3, v9}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_c4
    const/16 v8, 0x10

    .line 190
    invoke-static {v4, v8}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v11

    const/16 v12, 0x9

    if-eqz v11, :cond_d1

    .line 191
    invoke-virtual {v3, v12}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_d1
    const/16 v11, 0x20

    .line 193
    invoke-static {v4, v11}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_de

    const/16 v13, 0xc

    .line 194
    invoke-virtual {v3, v13}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_de
    const/16 v13, 0x40

    .line 196
    invoke-static {v4, v13}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_eb

    const/16 v4, 0x18

    .line 197
    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 199
    :cond_eb
    iget-object v4, v0, Lcom/android/server/uwb/params/CccDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccSupportedSyncCodesLittleEndian()Z

    move-result v4

    const/16 v14, 0xa1

    if-eqz v4, :cond_121

    .line 200
    invoke-virtual {v1, v14}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    move v14, v5

    .line 201
    :goto_fe
    array-length v15, v4

    if-ge v14, v15, :cond_140

    .line 202
    aget-byte v15, v4, v14

    move v8, v5

    :goto_104
    if-ge v8, v9, :cond_11a

    shl-int v16, v7, v8

    and-int v16, v15, v16

    if-eqz v16, :cond_115

    mul-int/lit8 v16, v14, 0x8

    add-int v16, v16, v8

    add-int/lit8 v9, v16, 0x1

    .line 206
    invoke-virtual {v3, v9}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_115
    add-int/lit8 v8, v8, 0x1

    const/16 v9, 0x8

    goto :goto_104

    :cond_11a
    add-int/lit8 v14, v14, 0x1

    const/16 v8, 0x10

    const/16 v9, 0x8

    goto :goto_fe

    .line 211
    :cond_121
    invoke-virtual {v1, v14}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    move v8, v5

    :goto_12e
    if-ge v8, v11, :cond_140

    shl-int v9, v7, v8

    .line 213
    invoke-static {v4, v9}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_13d

    add-int/lit8 v9, v8, 0x1

    .line 214
    invoke-virtual {v3, v9}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addSyncCode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_13d
    add-int/lit8 v8, v8, 0x1

    goto :goto_12e

    :cond_140
    const/16 v4, 0xaa

    const/4 v8, 0x5

    const/16 v9, 0xa3

    .line 220
    :try_start_145
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    .line 221
    invoke-virtual {v1, v9}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Byte;->byteValue()B

    move-result v14

    .line 222
    array-length v15, v4

    move v10, v5

    :goto_153
    if-ge v10, v15, :cond_191

    aget-byte v11, v4, v10

    .line 223
    invoke-static {v14, v7}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v17

    if-eqz v17, :cond_162

    if-ne v11, v8, :cond_162

    .line 224
    invoke-virtual {v3, v11}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 226
    :cond_162
    invoke-static {v14, v6}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v17

    if-eqz v17, :cond_16d

    if-ne v11, v12, :cond_16d

    .line 227
    invoke-virtual {v3, v11}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    :try_end_16d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_145 .. :try_end_16d} :catch_172

    :cond_16d
    add-int/lit8 v10, v10, 0x1

    const/16 v11, 0x20

    goto :goto_153

    .line 231
    :catch_172
    const-string v4, "CCC_PRIORITIZED_CHANNEL_LIST not found"

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-virtual {v1, v9}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    .line 233
    invoke-static {v4, v6}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_188

    .line 234
    invoke-virtual {v3, v12}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 236
    :cond_188
    invoke-static {v4, v7}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_191

    .line 237
    invoke-virtual {v3, v8}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    .line 240
    :cond_191
    iget-object v0, v0, Lcom/android/server/uwb/params/CccDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 241
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isFiraSupportedExtensionForCCC()Z

    move-result v0

    const/16 v4, 0xa2

    .line 243
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    if-eqz v0, :cond_1aa

    const/16 v8, 0x10

    goto :goto_1ac

    :cond_1aa
    const/16 v8, 0x80

    .line 244
    :goto_1ac
    invoke-static {v4, v8}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1b5

    .line 248
    invoke-virtual {v3, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_1b5
    if-eqz v0, :cond_1b9

    const/16 v13, 0x8

    .line 250
    :cond_1b9
    invoke-static {v4, v13}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1c2

    .line 254
    invoke-virtual {v3, v7}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_1c2
    if-eqz v0, :cond_1c6

    const/4 v10, 0x4

    goto :goto_1c8

    :cond_1c6
    const/16 v10, 0x20

    .line 256
    :goto_1c8
    invoke-static {v4, v10}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1d1

    .line 260
    invoke-virtual {v3, v6}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_1d1
    if-eqz v0, :cond_1d5

    move v9, v7

    goto :goto_1d7

    :cond_1d5
    const/16 v9, 0x8

    .line 262
    :goto_1d7
    invoke-static {v4, v9}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_1e0

    .line 266
    invoke-virtual {v3, v7}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_1e0
    if-eqz v0, :cond_1e3

    goto :goto_1e5

    :cond_1e3
    const/16 v6, 0x10

    .line 268
    :goto_1e5
    invoke-static {v4, v6}, Lcom/android/server/uwb/params/CccDecoder;->isBitSet(II)Z

    move-result v0

    if-eqz v0, :cond_1ee

    .line 272
    invoke-virtual {v3, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->addHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;

    :cond_1ee
    const/16 v0, 0xa8

    .line 276
    :try_start_1f0
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 277
    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setMaxRangingSessionNumber(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    :try_end_1fb
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f0 .. :try_end_1fb} :catch_1fc

    goto :goto_201

    .line 279
    :catch_1fc
    const-string v0, "SUPPORTED_MAX_RANGING_SESSION_NUMBER not found"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_201
    const/16 v0, 0xa9

    .line 283
    :try_start_203
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 284
    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setMinUwbInitiationTimeMs(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    :try_end_20e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_203 .. :try_end_20e} :catch_20f

    goto :goto_214

    .line 286
    :catch_20f
    const-string v0, "SUPPORTED_MIN_UWB_INITIATION_TIME_MS not found"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_214
    const/16 v0, 0xab

    .line 292
    :try_start_216
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    .line 293
    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->setUwbsMaxPPM(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;
    :try_end_221
    .catch Ljava/lang/IllegalArgumentException; {:try_start_216 .. :try_end_221} :catch_222

    goto :goto_227

    .line 295
    :catch_222
    const-string v0, "CCC_SUPPORTED_UWBS_MAX_PPM not found"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    :goto_227
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object v0

    return-object v0

    .line 141
    :cond_22c
    const-string v0, "Invalid supported protocol versions len "

    array-length v1, v4

    invoke-static {v0, v1}, Lcom/android/server/uwb/params/CccDecoder$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    goto/16 :goto_55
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

    .line 97
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_d

    .line 98
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/CccDecoder;->getCccRangingStartedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;

    move-result-object p0

    return-object p0

    .line 100
    :cond_d
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1a

    .line 101
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/CccDecoder;->getCccSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccSpecificationParams;

    move-result-object p0

    return-object p0

    .line 103
    :cond_1a
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_27

    .line 104
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/CccDecoder;->getCccRangingStoppedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;

    move-result-object p0

    return-object p0

    :cond_27
    const/4 p0, 0x0

    return-object p0
.end method
