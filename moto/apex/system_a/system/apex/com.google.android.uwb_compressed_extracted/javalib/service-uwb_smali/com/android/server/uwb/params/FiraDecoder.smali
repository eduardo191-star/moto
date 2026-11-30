.class public Lcom/android/server/uwb/params/FiraDecoder;
.super Lcom/android/server/uwb/params/TlvDecoder;
.source "FiraDecoder.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public static synthetic $r8$lambda$PWpQvUDzmMAg5WWZXhqeMiQa_N0([BI)Z
    .registers 2

    .line 412
    aget-byte p0, p0, p1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$XOct8141W3rrGy2cPAja4GvRLQI([BI)Z
    .registers 2

    .line 709
    aget-byte p0, p0, p1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 187
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvDecoder;-><init>()V

    .line 188
    iput-object p1, p0, Lcom/android/server/uwb/params/FiraDecoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private getFiraSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;
    .registers 26

    move-object/from16 v0, p1

    const/16 v1, 0xe

    .line 373
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xa

    .line 364
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x9

    .line 361
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x6

    .line 355
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x5

    .line 352
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0xc

    .line 367
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0xd

    .line 370
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x8

    .line 358
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 211
    new-instance v11, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    invoke-direct {v11}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;-><init>()V

    const/4 v3, 0x2

    .line 212
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v5

    .line 213
    array-length v13, v5

    const-class v17, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    const-class v18, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    const-class v19, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    const-string v15, "FiraDecoder"

    const/4 v9, 0x0

    const/4 v7, 0x1

    if-ne v13, v7, :cond_3ee

    .line 215
    invoke-virtual {v0, v9}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v5

    .line 216
    invoke-static {v5, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 217
    invoke-static {v5, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 218
    invoke-virtual {v0, v7}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v5

    .line 219
    invoke-static {v5, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 220
    invoke-static {v5, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 222
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 224
    invoke-static/range {v19 .. v19}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v13

    .line 225
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v19

    if-eqz v19, :cond_87

    .line 227
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 228
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 230
    :cond_87
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_97

    .line 232
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 233
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 235
    :cond_97
    invoke-virtual {v11, v13}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDeviceRoleCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v5, 0x3

    .line 237
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 238
    invoke-static/range {v18 .. v18}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    const/4 v13, 0x4

    .line 240
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v18

    if-eqz v18, :cond_b3

    .line 241
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 243
    :cond_b3
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_be

    .line 244
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_SS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 246
    :cond_be
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangingRoundCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v9, 0x10

    .line 249
    invoke-static {v5, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-nez v13, :cond_d4

    const/16 v9, 0x8

    .line 250
    invoke-static {v5, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_d2

    goto :goto_d4

    :cond_d2
    :goto_d2
    const/4 v13, 0x4

    goto :goto_d8

    .line 251
    :cond_d4
    :goto_d4
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasNonDeferredModeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    goto :goto_d2

    .line 254
    :goto_d8
    invoke-virtual {v0, v13}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 255
    invoke-static/range {v17 .. v17}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    .line 256
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_ef

    .line 257
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 259
    :cond_ef
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_fa

    .line 260
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_fa
    const/4 v13, 0x4

    .line 262
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v17

    if-eqz v17, :cond_106

    .line 263
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_106
    const/16 v13, 0x8

    .line 266
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v17

    if-eqz v17, :cond_113

    .line 267
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_113
    const/16 v13, 0x10

    .line 269
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_120

    .line 270
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v9, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 273
    :cond_120
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setStsCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v5, 0x5

    .line 275
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 276
    const-class v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    .line 277
    invoke-static {v9}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    .line 278
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_13d

    .line 279
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_UNICAST_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_13d
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_148

    .line 282
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_ONE_TO_MANY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_148
    const/4 v13, 0x4

    .line 284
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_154

    .line 285
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_MANY_TO_MANY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v9, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 287
    :cond_154
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMultiNodeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v5, 0x6

    .line 289
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 290
    const-class v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    .line 291
    invoke-static {v9}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    .line 292
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v13

    if-gt v13, v3, :cond_177

    .line 293
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_177

    .line 294
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_INTERVAL_BASED_SCHEDULING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 297
    :cond_177
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_182

    .line 298
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_BLOCK_BASED_SCHEDULING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    invoke-virtual {v9, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 301
    :cond_182
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangingTimeStructCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v5, 0x7

    .line 303
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 304
    const-class v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    .line 305
    invoke-static {v9}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    .line 306
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_19f

    .line 307
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_CONTENTION_BASED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 310
    :cond_19f
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_1aa

    .line 311
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_TIME_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    invoke-virtual {v9, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 314
    :cond_1aa
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSchedulingModeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v5, 0xd

    .line 316
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 317
    const-class v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    .line 318
    invoke-static {v9}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v9

    .line 319
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_1c8

    .line 320
    sget-object v13, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_3_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    invoke-virtual {v9, v13}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 323
    :cond_1c8
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_1d3

    .line 324
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_7_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    invoke-virtual {v9, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 327
    :cond_1d3
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setCcConstraintLengthCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v5, 0x9

    .line 329
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 330
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_1e9

    .line 331
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasBlockStridingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_1e9
    const/16 v13, 0x8

    .line 334
    invoke-virtual {v0, v13}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 335
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_1fc

    .line 336
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasHoppingPreferenceSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_1fc
    const/16 v5, 0x11

    .line 339
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 340
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_20f

    .line 341
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasExtendedMacAddressSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_20f
    const/16 v5, 0xa

    .line 344
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 345
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-eqz v5, :cond_222

    .line 346
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasInitiationTimeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_222
    const/16 v5, 0xb

    .line 349
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 350
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 351
    invoke-static {v5, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v13

    if-eqz v13, :cond_23a

    .line 352
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 354
    :cond_23a
    invoke-static {v5, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v10

    if-eqz v10, :cond_243

    .line 355
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_243
    const/4 v13, 0x4

    .line 357
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_24d

    .line 358
    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_24d
    const/16 v13, 0x8

    .line 360
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_258

    .line 361
    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_258
    const/16 v13, 0x10

    .line 363
    invoke-static {v5, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_263

    .line 364
    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_263
    const/16 v1, 0x20

    .line 366
    invoke-static {v5, v1}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_26e

    .line 367
    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_26e
    const/16 v1, 0x40

    .line 369
    invoke-static {v5, v1}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_279

    .line 370
    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_279
    const/16 v1, 0x80

    .line 372
    invoke-static {v5, v1}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_284

    .line 373
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 375
    :cond_284
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSupportedChannels(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0xc

    .line 377
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 378
    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    .line 379
    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    .line 380
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_2a2

    .line 381
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 383
    :cond_2a2
    invoke-static {v1, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_2ad

    .line 384
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_2ad
    const/16 v13, 0x8

    .line 386
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_2ba

    .line 387
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 389
    :cond_2ba
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRframeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0xe

    .line 391
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 394
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 395
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setBprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v2, 0xf

    .line 397
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v4

    .line 399
    new-instance v2, Ljava/math/BigInteger;

    invoke-static {v4}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v2}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v5

    .line 402
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;

    move-result-object v2

    .line 401
    invoke-static {v5, v6, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->longToEnumSet(J[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 403
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setHprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 405
    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    .line 406
    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    if-eqz v1, :cond_2fa

    move v1, v7

    goto :goto_2fb

    :cond_2fa
    const/4 v1, 0x0

    :goto_2fb
    if-eqz v1, :cond_302

    .line 409
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->HAS_BPRF_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    invoke-virtual {v2, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 411
    :cond_302
    array-length v5, v4

    const/4 v6, 0x0

    .line 412
    invoke-static {v6, v5}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/stream/IntStream;->parallel()Ljava/util/stream/IntStream;

    move-result-object v5

    new-instance v6, Lcom/android/server/uwb/params/FiraDecoder$$ExternalSyntheticLambda0;

    invoke-direct {v6, v4}, Lcom/android/server/uwb/params/FiraDecoder$$ExternalSyntheticLambda0;-><init>([B)V

    invoke-interface {v5, v6}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v4

    if-eqz v4, :cond_31c

    .line 414
    sget-object v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->HAS_HPRF_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    invoke-virtual {v2, v5}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 416
    :cond_31c
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPrfCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v5, 0xd

    .line 418
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 419
    const-class v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 420
    invoke-static {v5}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    .line 421
    invoke-static {v2, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v6

    if-eqz v6, :cond_33c

    if-eqz v1, :cond_33c

    .line 422
    sget-object v6, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_6M81_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v5, v6}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 424
    :cond_33c
    invoke-static {v2, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v6

    if-eqz v6, :cond_349

    if-eqz v1, :cond_349

    .line 425
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_7M80_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v5, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 427
    :cond_349
    invoke-static {v2, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_356

    if-eqz v4, :cond_356

    .line 428
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_27M2_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v5, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 430
    :cond_356
    invoke-static {v2, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_363

    if-eqz v4, :cond_363

    .line 431
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_31M2_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v5, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 433
    :cond_363
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPsduDataRateCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v13, 0x10

    .line 435
    invoke-virtual {v0, v13}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 436
    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 437
    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    .line 438
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_381

    .line 439
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 441
    :cond_381
    invoke-static {v1, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_38c

    .line 442
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_38c
    const/4 v13, 0x4

    .line 444
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_398

    .line 445
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_398
    const/16 v13, 0x8

    .line 447
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_3a5

    .line 448
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_3a5
    const/16 v1, 0xe3

    .line 450
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 451
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_3ba

    .line 452
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_INTERLEAVING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 454
    :cond_3ba
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setAoaCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0x12

    .line 457
    :try_start_3bf
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    .line 458
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxMessageSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_3ce
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3bf .. :try_end_3ce} :catch_3cf

    goto :goto_3d4

    .line 460
    :catch_3cf
    const-string v1, "SUPPORTED_MAX_MESSAGE_SIZE not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3d4
    const/16 v1, 0x13

    .line 463
    :try_start_3d6
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    .line 465
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxDataPacketPayloadSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_3e5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3d6 .. :try_end_3e5} :catch_3e7

    goto/16 :goto_94b

    .line 467
    :catch_3e7
    const-string v1, "SUPPORTED_MAX_DATA_PACKET_PAYLOAD_SIZE not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_94b

    .line 469
    :cond_3ee
    array-length v5, v5

    const/4 v13, 0x4

    if-ne v5, v13, :cond_a7e

    .line 471
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v5

    const/4 v9, 0x0

    .line 472
    invoke-static {v5, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 473
    invoke-static {v5, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxPhyVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v5, 0x3

    .line 474
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v5

    .line 475
    invoke-static {v5, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 476
    invoke-static {v5, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromBytes([BI)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxMacVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v5, 0x5

    .line 478
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v5

    .line 480
    invoke-static/range {v19 .. v19}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v13

    move/from16 v22, v9

    .line 481
    aget-byte v9, v5, v22

    invoke-static {v9, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_435

    .line 483
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 484
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_INITIATOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 486
    :cond_435
    aget-byte v9, v5, v22

    invoke-static {v9, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_447

    .line 488
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLLER_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 489
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_CONTROLEE_RESPONDER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 491
    :cond_447
    aget-byte v9, v5, v22

    const/4 v3, 0x4

    invoke-static {v9, v3}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_455

    .line 492
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_SYNCHRONIZATION_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 494
    :cond_455
    aget-byte v3, v5, v22

    const/16 v9, 0x8

    invoke-static {v3, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_464

    .line 495
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_ANCHOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 497
    :cond_464
    aget-byte v3, v5, v22

    const/16 v9, 0x10

    invoke-static {v3, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_473

    .line 498
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_UT_TAG_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 500
    :cond_473
    aget-byte v3, v5, v22

    const/16 v9, 0x20

    invoke-static {v3, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_482

    .line 501
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_ADVERTISER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 503
    :cond_482
    aget-byte v3, v5, v22

    const/16 v9, 0x40

    invoke-static {v3, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_491

    .line 504
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_OBSERVER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 506
    :cond_491
    aget-byte v3, v5, v22

    const/16 v9, 0x80

    invoke-static {v3, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_4a0

    .line 507
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_DT_ANCHOR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 509
    :cond_4a0
    aget-byte v3, v5, v7

    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_4ad

    .line 510
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;->HAS_DT_TAG_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$DeviceRoleCapabilityFlag;

    invoke-virtual {v13, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 512
    :cond_4ad
    invoke-virtual {v11, v13}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDeviceRoleCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v5, 0x6

    .line 514
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v3

    .line 515
    invoke-static/range {v18 .. v18}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    const/16 v22, 0x0

    .line 517
    aget-byte v9, v3, v22

    const/4 v13, 0x4

    invoke-static {v9, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_4c9

    .line 518
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 520
    :cond_4c9
    aget-byte v9, v3, v22

    const/4 v13, 0x2

    invoke-static {v9, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_4d7

    .line 521
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_SS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 523
    :cond_4d7
    aget-byte v9, v3, v22

    invoke-static {v9, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_4e4

    .line 524
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_UL_TDOA_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 526
    :cond_4e4
    aget-byte v9, v3, v22

    const/16 v13, 0x20

    invoke-static {v9, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_4f3

    .line 527
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_DL_TDOA_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 529
    :cond_4f3
    aget-byte v9, v3, v22

    const/16 v13, 0x40

    invoke-static {v9, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_502

    .line 530
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_OWR_AOA_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 532
    :cond_502
    aget-byte v9, v3, v22

    const/16 v13, 0x80

    invoke-static {v9, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_511

    .line 533
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ESS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 535
    :cond_511
    aget-byte v9, v3, v7

    invoke-static {v9, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_51e

    .line 536
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ADS_TWR_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 538
    :cond_51e
    aget-byte v9, v3, v7

    const/4 v13, 0x2

    invoke-static {v9, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_52c

    .line 539
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_DATA_TRANSFER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 541
    :cond_52c
    aget-byte v9, v3, v7

    const/16 v13, 0x8

    invoke-static {v9, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_53b

    .line 542
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;->HAS_ALIRO_DS_TWR_DEFERRED_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingRoundCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 544
    :cond_53b
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangingRoundCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v22, 0x0

    .line 547
    aget-byte v5, v3, v22

    const/16 v9, 0x10

    invoke-static {v5, v9}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v5

    if-nez v5, :cond_552

    aget-byte v3, v3, v22

    .line 548
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_555

    .line 549
    :cond_552
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasNonDeferredModeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_555
    const/4 v3, 0x7

    .line 552
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 553
    invoke-static/range {v17 .. v17}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    .line 554
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_56d

    .line 555
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_STATIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_56d
    const/4 v13, 0x2

    .line 557
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_579

    .line 558
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_579
    const/4 v13, 0x4

    .line 560
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_585

    .line 561
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_DYNAMIC_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_585
    const/16 v13, 0x8

    .line 564
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_592

    .line 565
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_592
    const/16 v13, 0x10

    .line 567
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_59f

    .line 568
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;->HAS_PROVISIONED_STS_INDIVIDUAL_CONTROLEE_KEY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$StsCapabilityFlag;

    invoke-virtual {v5, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 571
    :cond_59f
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setStsCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v13, 0x8

    .line 573
    invoke-virtual {v0, v13}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 574
    const-class v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    .line 575
    invoke-static {v5}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    .line 576
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_5bd

    .line 577
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_UNICAST_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_5bd
    const/4 v13, 0x2

    .line 579
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_5c9

    .line 580
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_ONE_TO_MANY_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_5c9
    const/4 v13, 0x4

    .line 582
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_5d5

    .line 583
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;->HAS_ONE_TO_MANY_DATA_TRANSFER_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$MultiNodeCapabilityFlag;

    invoke-virtual {v5, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 585
    :cond_5d5
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMultiNodeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v5, 0x9

    .line 587
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 588
    const-class v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    .line 589
    invoke-static {v5}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    const/4 v13, 0x2

    .line 590
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_5f4

    .line 591
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;->HAS_BLOCK_BASED_SCHEDULING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangingTimeStructCapabilitiesFlag;

    invoke-virtual {v5, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 594
    :cond_5f4
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangingTimeStructCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v5, 0xa

    .line 596
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 597
    const-class v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    .line 598
    invoke-static {v5}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    .line 599
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_612

    .line 600
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_CONTENTION_BASED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_612
    const/4 v13, 0x2

    .line 603
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_61e

    .line 604
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_TIME_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_61e
    const/4 v13, 0x4

    .line 607
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_62a

    .line 608
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;->HAS_HYBRID_SCHEDULED_RANGING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$SchedulingModeCapabilitiesFlag;

    invoke-virtual {v5, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 611
    :cond_62a
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSchedulingModeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v13, 0x10

    .line 613
    invoke-virtual {v0, v13}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 614
    const-class v5, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    .line 615
    invoke-static {v5}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    .line 616
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_648

    .line 617
    sget-object v9, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_3_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    invoke-virtual {v5, v9}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_648
    const/4 v13, 0x2

    .line 620
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_654

    .line 621
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;->HAS_CONSTRAINT_LENGTH_7_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$CcConstraintLengthCapabilitiesFlag;

    invoke-virtual {v5, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 624
    :cond_654
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setCcConstraintLengthCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v3, 0xc

    .line 626
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 627
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_66a

    .line 628
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasBlockStridingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_66a
    const/16 v3, 0xb

    .line 631
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 632
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_67d

    .line 633
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasHoppingPreferenceSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_67d
    const/16 v3, 0x14

    .line 636
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 637
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_690

    .line 638
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasExtendedMacAddressSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_690
    const/16 v5, 0xd

    .line 641
    invoke-virtual {v0, v5}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 642
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_6a3

    .line 643
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasInitiationTimeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_6a3
    const/16 v3, 0xe

    .line 646
    invoke-virtual {v0, v3}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    .line 647
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 648
    invoke-static {v3, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_6bb

    .line 649
    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6bb
    const/4 v13, 0x2

    .line 651
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v9

    if-eqz v9, :cond_6c5

    .line 652
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6c5
    const/4 v13, 0x4

    .line 654
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v8

    if-eqz v8, :cond_6cf

    .line 655
    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6cf
    const/16 v13, 0x8

    .line 657
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_6da

    .line 658
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6da
    const/16 v13, 0x10

    .line 660
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_6e5

    .line 661
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6e5
    const/16 v13, 0x20

    .line 663
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_6f0

    .line 664
    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6f0
    const/16 v13, 0x40

    .line 666
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_6fb

    .line 667
    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6fb
    const/16 v13, 0x80

    .line 669
    invoke-static {v3, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_706

    .line 670
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 672
    :cond_706
    invoke-virtual {v11, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSupportedChannels(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v2, 0xf

    .line 674
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 675
    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    .line 676
    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    .line 677
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_724

    .line 678
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP0_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_724
    const/4 v13, 0x2

    .line 680
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_730

    .line 681
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP1_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_730
    const/16 v13, 0x8

    .line 683
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_73d

    .line 684
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;->HAS_SP3_RFRAME_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RframeCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 686
    :cond_73d
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRframeCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0x11

    .line 688
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 691
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$BprfParameterSetCapabilityFlag;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->toEnumSet(I[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v2

    .line 692
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setBprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v2, 0x12

    .line 694
    invoke-virtual {v0, v2}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v2

    .line 696
    new-instance v3, Ljava/math/BigInteger;

    invoke-static {v2}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v3}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v3

    .line 699
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;->values()[Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$HprfParameterSetCapabilityFlag;

    move-result-object v5

    .line 698
    invoke-static {v3, v4, v5}, Lcom/android/x/uwb/com/google/uwb/support/base/FlagEnum;->longToEnumSet(J[Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v3

    .line 700
    invoke-virtual {v11, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setHprfParameterSetCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    .line 702
    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    .line 703
    invoke-static {v3}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v3

    if-eqz v1, :cond_77d

    move v6, v7

    goto :goto_77e

    :cond_77d
    const/4 v6, 0x0

    :goto_77e
    if-eqz v6, :cond_785

    .line 706
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->HAS_BPRF_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    invoke-virtual {v3, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 708
    :cond_785
    array-length v1, v2

    const/4 v9, 0x0

    .line 709
    invoke-static {v9, v1}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/IntStream;->parallel()Ljava/util/stream/IntStream;

    move-result-object v1

    new-instance v4, Lcom/android/server/uwb/params/FiraDecoder$$ExternalSyntheticLambda1;

    invoke-direct {v4, v2}, Lcom/android/server/uwb/params/FiraDecoder$$ExternalSyntheticLambda1;-><init>([B)V

    invoke-interface {v1, v4}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v1

    if-eqz v1, :cond_79f

    .line 711
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;->HAS_HPRF_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PrfCapabilityFlag;

    invoke-virtual {v3, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 713
    :cond_79f
    invoke-virtual {v11, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPrfCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v13, 0x10

    .line 715
    invoke-virtual {v0, v13}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    .line 716
    const-class v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    .line 717
    invoke-static {v3}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v3

    .line 718
    invoke-static {v2, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_7bf

    if-eqz v6, :cond_7bf

    .line 719
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_6M81_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v3, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_7bf
    const/4 v13, 0x2

    .line 721
    invoke-static {v2, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_7cd

    if-eqz v6, :cond_7cd

    .line 722
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_7M80_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v3, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 724
    :cond_7cd
    invoke-static {v2, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v4

    if-eqz v4, :cond_7da

    if-eqz v1, :cond_7da

    .line 725
    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_27M2_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v3, v4}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_7da
    const/4 v13, 0x2

    .line 727
    invoke-static {v2, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_7e8

    if-eqz v1, :cond_7e8

    .line 728
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;->HAS_31M2_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$PsduDataRateCapabilityFlag;

    invoke-virtual {v3, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 730
    :cond_7e8
    invoke-virtual {v11, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPsduDataRateCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0x13

    .line 732
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 733
    const-class v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    .line 734
    invoke-static {v2}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v2

    .line 735
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_806

    .line 736
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_806
    const/4 v13, 0x2

    .line 738
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_812

    .line 739
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FULL_AZIMUTH_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_812
    const/4 v13, 0x4

    .line 741
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v3

    if-eqz v3, :cond_81e

    .line 742
    sget-object v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_ELEVATION_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v3}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_81e
    const/16 v13, 0x8

    .line 744
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_82b

    .line 745
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_FOM_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_82b
    const/16 v1, 0xe3

    .line 747
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 748
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_840

    .line 749
    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;->HAS_INTERLEAVING_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$AoaCapabilityFlag;

    invoke-virtual {v2, v1}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 751
    :cond_840
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setAoaCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v9, 0x0

    .line 754
    :try_start_844
    invoke-virtual {v0, v9}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    .line 755
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxMessageSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_853
    .catch Ljava/lang/IllegalArgumentException; {:try_start_844 .. :try_end_853} :catch_854

    goto :goto_859

    .line 757
    :catch_854
    const-string v1, "SUPPORTED_MAX_MESSAGE_SIZE not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    :goto_859
    :try_start_859
    invoke-virtual {v0, v7}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    .line 762
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxDataPacketPayloadSize(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_868
    .catch Ljava/lang/IllegalArgumentException; {:try_start_859 .. :try_end_868} :catch_86a

    :goto_868
    const/4 v13, 0x4

    goto :goto_870

    .line 764
    :catch_86a
    const-string v1, "SUPPORTED_MAX_DATA_PACKET_PAYLOAD_SIZE not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_868

    .line 767
    :goto_870
    invoke-virtual {v0, v13}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 768
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDeviceType(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0x15

    .line 770
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    if-eqz v1, :cond_88d

    move v6, v7

    goto :goto_88e

    :cond_88d
    move v6, v9

    .line 771
    :goto_88e
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSuspendRangingSupport(Ljava/lang/Boolean;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0x16

    .line 773
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 774
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setSessionKeyLength(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v1, 0x18

    .line 777
    :try_start_8a8
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 778
    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDtTagMaxActiveRr(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_8b3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8a8 .. :try_end_8b3} :catch_8b4

    goto :goto_8b9

    .line 780
    :catch_8b4
    const-string v1, "SUPPORTED_DT_TAG_MAX_ACTIVE_RR not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8b9
    const/16 v1, 0x19

    .line 784
    :try_start_8bb
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 785
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_8d2

    .line 786
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setDtTagBlockSkippingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_8cc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8bb .. :try_end_8cc} :catch_8cd

    goto :goto_8d2

    .line 789
    :catch_8cd
    const-string v1, "SUPPORTED_DT_TAG_BLOCK_SKIPPING_2_0 not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8d2
    :goto_8d2
    const/16 v1, 0x1a

    .line 793
    :try_start_8d4
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 794
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_8eb

    .line 795
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setPsduLengthSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_8e5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8d4 .. :try_end_8e5} :catch_8e6

    goto :goto_8eb

    .line 798
    :catch_8e6
    const-string v1, "SUPPORTED_PSDU_LENGTH_2_0 not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8eb
    :goto_8eb
    const/16 v1, 0x1b

    .line 802
    :try_start_8ed
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    .line 803
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_935

    .line 804
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/4 v13, 0x2

    .line 806
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_908

    .line 807
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkAggregatedFrameSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_908
    const/4 v13, 0x4

    .line 809
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_912

    .line 810
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkSecureEndpointSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_912
    const/16 v13, 0x8

    .line 812
    invoke-static {v1, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_91d

    .line 813
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkNonSecureEndpointSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    :cond_91d
    ushr-int/lit8 v2, v1, 0x8

    const/16 v20, 0xf

    and-int/lit8 v2, v2, 0xf

    .line 818
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxLogicalLinkSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;

    const/16 v16, 0xc

    ushr-int/lit8 v1, v1, 0xc

    and-int/lit8 v1, v1, 0xf

    .line 823
    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxLogicalLinkSupportPerSession(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_92f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8ed .. :try_end_92f} :catch_930

    goto :goto_935

    .line 826
    :catch_930
    const-string v1, "SUPPORTED_LL_CAPABILITY_VER_3_0 not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_935
    :goto_935
    const/16 v1, 0x1c

    .line 830
    :try_start_937
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    if-ne v1, v7, :cond_942

    move v9, v7

    .line 831
    :cond_942
    invoke-virtual {v11, v9}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setLogicalLinkBypassModeSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_945
    .catch Ljava/lang/IllegalArgumentException; {:try_start_937 .. :try_end_945} :catch_946

    goto :goto_94b

    .line 833
    :catch_946
    const-string v1, "SUPPORTED_BYPASS_MODE_VER_3_0 not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_94b
    const/16 v1, 0xe4

    .line 840
    :try_start_94d
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 841
    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinRangingIntervalSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_958
    .catch Ljava/lang/IllegalArgumentException; {:try_start_94d .. :try_end_958} :catch_959

    goto :goto_95e

    .line 843
    :catch_959
    const-string v1, "SUPPORTED_MIN_RANGING_INTERVAL_MS not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_95e
    const/16 v1, 0x1d

    .line 848
    :try_start_960
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    .line 847
    invoke-static {v1}, Lcom/android/server/uwb/params/TlvUtil;->rstuToUs(I)I

    move-result v1

    .line 849
    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinSlotDurationSupportedUs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_96f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_960 .. :try_end_96f} :catch_970

    goto :goto_98c

    .line 851
    :catch_970
    const-string v1, "SUPPORTED_UCI_MIN_SLOT_DURATION_RSTU_VER_3_0 not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0xe8

    .line 854
    :try_start_977
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 853
    invoke-static {v1}, Lcom/android/server/uwb/params/TlvUtil;->rstuToUs(I)I

    move-result v1

    .line 855
    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMinSlotDurationSupportedUs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_986
    .catch Ljava/lang/IllegalArgumentException; {:try_start_977 .. :try_end_986} :catch_987

    goto :goto_98c

    .line 857
    :catch_987
    const-string v1, "SUPPORTED_MIN_SLOT_DURATION_RSTU vendor tag not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_98c
    const/16 v1, 0xe9

    .line 862
    :try_start_98e
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 863
    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setMaxRangingSessionNumberSupported(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_999
    .catch Ljava/lang/IllegalArgumentException; {:try_start_98e .. :try_end_999} :catch_99a

    goto :goto_99f

    .line 865
    :catch_99a
    const-string v1, "SUPPORTED_MAX_RANGING_SESSION_NUMBER not found"

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_99f
    const/16 v1, 0xe6

    .line 869
    :try_start_9a1
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 870
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_9b8

    .line 871
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasRssiReportingSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_9b2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9a1 .. :try_end_9b2} :catch_9b3

    goto :goto_9b8

    .line 874
    :catch_9b3
    const-string v1, "SUPPORTED_RSSI_REPORTING not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9b8
    :goto_9b8
    const/16 v1, 0x1e

    .line 878
    :try_start_9ba
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 879
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    and-int/lit16 v3, v1, 0xf0

    const/16 v21, 0x4

    shr-int/lit8 v3, v3, 0x4

    const/16 v20, 0xf

    and-int/lit8 v1, v1, 0xf

    invoke-direct {v2, v3, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;-><init>(II)V

    .line 881
    invoke-virtual {v11, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setFiraLogicalLinkVersionSupported(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_9d4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9ba .. :try_end_9d4} :catch_9d5

    goto :goto_9da

    .line 883
    :catch_9d5
    const-string v1, "SUPPORTED_FIRA_LOGICAL_LINK_VERSION not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9da
    const/16 v1, 0xe7

    .line 887
    :try_start_9dc
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    .line 888
    invoke-static {v1, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v1

    if-eqz v1, :cond_9f3

    .line 889
    invoke-virtual {v11, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->hasDiagnosticsSupport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_9ed
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9dc .. :try_end_9ed} :catch_9ee

    goto :goto_9f3

    .line 892
    :catch_9ee
    const-string v1, "SUPPORTED_DIAGNOSTICS not found."

    invoke-static {v15, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9f3
    :goto_9f3
    const/16 v1, 0xe5

    .line 896
    :try_start_9f5
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object v0

    .line 897
    new-instance v1, Ljava/math/BigInteger;

    .line 898
    invoke-static {v0}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v1}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    .line 899
    const-class v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    .line 900
    invoke-static {v1}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v1

    .line 901
    invoke-static {v0, v7}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_a17

    .line 902
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_a17
    const/4 v13, 0x2

    .line 906
    invoke-static {v0, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_a23

    .line 907
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_DISABLE:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_a23
    const/4 v13, 0x4

    .line 911
    invoke-static {v0, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_a2f

    .line 913
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_LEVEL_TRIG:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_a2f
    const/16 v13, 0x8

    .line 917
    invoke-static {v0, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_a3c

    .line 919
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_LEVEL_TRIG:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_a3c
    const/16 v13, 0x10

    .line 923
    invoke-static {v0, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_a49

    .line 925
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_LEVEL_TRIG:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_a49
    const/16 v13, 0x20

    .line 929
    invoke-static {v0, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_a56

    .line 931
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_EDGE_TRIG:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_a56
    const/16 v13, 0x40

    .line 935
    invoke-static {v0, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_a63

    .line 937
    sget-object v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_AOA_EDGE_TRIG:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    :cond_a63
    const/16 v13, 0x80

    .line 941
    invoke-static {v0, v13}, Lcom/android/server/uwb/params/FiraDecoder;->isBitSet(II)Z

    move-result v0

    if-eqz v0, :cond_a70

    .line 943
    sget-object v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;->HAS_RANGE_DATA_NTF_CONFIG_ENABLE_PROXIMITY_AOA_EDGE_TRIG:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams$RangeDataNtfConfigCapabilityFlag;

    invoke-virtual {v1, v0}, Ljava/util/EnumSet;->add(Ljava/lang/Object;)Z

    .line 947
    :cond_a70
    invoke-virtual {v11, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->setRangeDataNtfConfigCapabilities(Ljava/util/Collection;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;
    :try_end_a73
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9f5 .. :try_end_a73} :catch_a74

    goto :goto_a79

    .line 949
    :catch_a74
    const-string v0, "SUPPORTED_RANGE_DATA_NTF_CONFIG not found."

    invoke-static {v15, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    :goto_a79
    invoke-virtual {v11}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v0

    return-object v0

    :cond_a7e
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
    .registers 5

    .line 194
    const-class v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 198
    instance-of p2, p3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    if-eqz p2, :cond_f

    .line 199
    check-cast p3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    goto :goto_11

    :cond_f
    sget-object p3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 200
    :goto_11
    invoke-direct {p0, p1, p3}, Lcom/android/server/uwb/params/FiraDecoder;->getFiraSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object p0

    return-object p0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method
