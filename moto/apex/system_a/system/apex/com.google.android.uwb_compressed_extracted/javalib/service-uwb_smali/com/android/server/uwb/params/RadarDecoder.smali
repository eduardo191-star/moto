.class public Lcom/android/server/uwb/params/RadarDecoder;
.super Lcom/android/server/uwb/params/TlvDecoder;
.source "RadarDecoder.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvDecoder;-><init>()V

    return-void
.end method

.method private getRadarRangingStartedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;
    .registers 4

    const/4 p0, 0x0

    .line 79
    invoke-virtual {p1, p0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByteArray(I)[B

    move-result-object p0

    .line 80
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 81
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;-><init>()V

    .line 82
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setBurstPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object v0

    .line 83
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setSweepPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object v0

    .line 84
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setSweepsPerBurst(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 85
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/4 v0, 0x2

    .line 86
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/4 v0, 0x3

    .line 87
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/4 v0, 0x4

    .line 88
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/4 v0, 0x5

    .line 89
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/4 v0, 0x6

    .line 90
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/4 v0, 0x7

    .line 91
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0x8

    .line 92
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0x9

    .line 93
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0xa

    .line 94
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setNumberOfBursts(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0xb

    .line 95
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setRadarDataType(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0xa0

    .line 96
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getShort(I)Ljava/lang/Short;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setAntennaBitmap(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0xa1

    .line 97
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setGpioBitmap(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0xa2

    .line 98
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setTxPower(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    const/16 v0, 0xa3

    .line 99
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->setRxGain(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;

    move-result-object p0

    .line 100
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;

    move-result-object p0

    return-object p0
.end method

.method private getRadarSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;
    .registers 3

    .line 67
    new-instance p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;

    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;-><init>()V

    const/16 v0, 0xb0

    .line 69
    invoke-virtual {p1, v0}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getByte(I)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    const/4 v0, 0x1

    .line 70
    invoke-static {p1, v0}, Lcom/android/server/uwb/params/RadarDecoder;->isBitSet(II)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 71
    sget-object p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;->HAS_RADAR_SWEEP_SAMPLES_SUPPORT:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->addRadarCapability(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams$RadarCapabilityFlag;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;

    .line 74
    :cond_1b
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    move-result-object p0

    return-object p0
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

    .line 53
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_d

    .line 54
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/RadarDecoder;->getRadarSpecificationParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSpecificationParams;

    move-result-object p0

    return-object p0

    .line 55
    :cond_d
    const-class p3, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;

    invoke-virtual {p3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1a

    .line 56
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/RadarDecoder;->getRadarRangingStartedParamsFromTlvBuffer(Lcom/android/server/uwb/params/TlvDecoderBuffer;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;

    move-result-object p0

    return-object p0

    :cond_1a
    const/4 p0, 0x0

    return-object p0
.end method
