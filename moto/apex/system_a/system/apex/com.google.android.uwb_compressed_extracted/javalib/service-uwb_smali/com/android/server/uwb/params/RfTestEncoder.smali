.class public Lcom/android/server/uwb/params/RfTestEncoder;
.super Lcom/android/server/uwb/params/TlvEncoder;
.source "RfTestEncoder.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvEncoder;-><init>()V

    return-void
.end method

.method private static getComputedMacAddress(Landroid/uwb/UwbAddress;)[B
    .registers 2

    .line 114
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_f

    .line 115
    invoke-virtual {p0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object p0

    return-object p0

    .line 117
    :cond_f
    invoke-virtual {p0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method private getTlvBufferFromRfTestOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 6

    .line 70
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    .line 72
    new-instance p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    .line 73
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getChannelNumber()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 75
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-byte v0, v0

    const/4 v2, 0x5

    .line 74
    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 76
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getDeviceAddress()Landroid/uwb/UwbAddress;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/UwbAddress;->size()I

    move-result v0

    .line 77
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getDeviceAddress()Landroid/uwb/UwbAddress;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/uwb/params/RfTestEncoder;->getComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object v2

    const/4 v3, 0x6

    .line 76
    invoke-virtual {p0, v3, v0, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 78
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSlotDurationRstu()I

    move-result v0

    int-to-short v0, v0

    const/16 v2, 0x8

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    const/16 v0, 0xa

    .line 79
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getStsIndex()I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 80
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getFcsType()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0xb

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 81
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getDeviceRole()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x11

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 82
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getRframeConfig()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x12

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 83
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getPreambleCodeIndex()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x14

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 84
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSfdId()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x15

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 85
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getPsduDataRate()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x16

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 86
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getPreambleDuration()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x17

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 87
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getPrfMode()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x1f

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 88
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getStsSegmentCount()I

    move-result v0

    int-to-byte v0, v0

    const/16 v2, 0x29

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 90
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSecureRangingNefaLevel()I

    move-result v0

    if-nez v0, :cond_b8

    .line 91
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSecureRangingCswLength()I

    move-result v0

    if-eq v0, v1, :cond_cd

    .line 94
    :cond_b8
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSecureRangingNefaLevel()I

    move-result v0

    int-to-byte v0, v0

    const/16 v1, 0x4a

    .line 93
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v0

    .line 96
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getSecureRangingCswLength()I

    move-result v1

    int-to-byte v1, v1

    const/16 v2, 0x4b

    .line 95
    invoke-virtual {v0, v2, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 99
    :cond_cd
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_10d

    const/16 v0, 0x400

    .line 101
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 102
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/uwb/UwbAddress;

    .line 103
    invoke-static {v1}, Lcom/android/server/uwb/params/RfTestEncoder;->getComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_e5

    .line 106
    :cond_f9
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    .line 107
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const/4 v1, 0x7

    .line 105
    invoke-virtual {p0, v1, p1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 110
    :cond_10d
    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0
.end method

.method private getTlvBufferFromRfTestParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 4

    .line 52
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    .line 54
    new-instance p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getNumberOfPackets()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 56
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getTgap()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    const/4 v0, 0x2

    .line 57
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getTstart()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    const/4 v0, 0x3

    .line 58
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getTwin()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 59
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getRandomizePsdu()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x4

    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 60
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getPhrRangingBit()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x5

    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    const/4 v0, 0x6

    .line 61
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getRmarkerTxStart()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    const/4 v0, 0x7

    .line 62
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getRmarkerRxStart()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 63
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getStsIndexAutoIncr()I

    move-result v0

    int-to-byte v0, v0

    const/16 v1, 0x8

    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 64
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;->getStsDetectBitmap()I

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x9

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getRfTestTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 3

    .line 45
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    if-eqz v0, :cond_9

    .line 46
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/RfTestEncoder;->getTlvBufferFromRfTestParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 3

    .line 38
    instance-of p2, p1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    if-eqz p2, :cond_9

    .line 39
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/RfTestEncoder;->getTlvBufferFromRfTestOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method
