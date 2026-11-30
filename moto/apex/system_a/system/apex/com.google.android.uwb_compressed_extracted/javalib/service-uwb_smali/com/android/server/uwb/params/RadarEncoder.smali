.class public Lcom/android/server/uwb/params/RadarEncoder;
.super Lcom/android/server/uwb/params/TlvEncoder;
.source "RadarEncoder.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvEncoder;-><init>()V

    return-void
.end method

.method private getRadarTimingParams(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;)[B
    .registers 3

    const/4 p0, 0x7

    .line 88
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 89
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getBurstPeriod()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/uwb/params/TlvUtil;->getLeBytes(I)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 90
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSweepPeriod()I

    move-result v0

    int-to-short v0, v0

    invoke-static {v0}, Lcom/android/server/uwb/params/TlvUtil;->getLeBytes(S)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 91
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSweepsPerBurst()I

    move-result p1

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 92
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private getTlvBufferFromRadarOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 4

    .line 49
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    .line 51
    new-instance v0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    const/4 v1, 0x0

    .line 55
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/RadarEncoder;->getRadarTimingParams(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;)[B

    move-result-object p0

    .line 53
    invoke-virtual {v0, v1, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 58
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSamplesPerSweep()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x1

    .line 56
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 61
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getChannelNumber()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x2

    .line 59
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 62
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSweepOffset()I

    move-result v0

    int-to-short v0, v0

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 64
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getRframeConfig()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x4

    .line 63
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 67
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getPreambleDuration()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x5

    .line 65
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 70
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getPreambleCodeIndex()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x6

    .line 68
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 73
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSessionPriority()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x7

    .line 71
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 76
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getBitsPerSample()I

    move-result v0

    int-to-byte v0, v0

    const/16 v1, 0x8

    .line 74
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 77
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getPrfMode()I

    move-result v0

    int-to-byte v0, v0

    const/16 v1, 0x9

    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 80
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getNumberOfBursts()I

    move-result v0

    int-to-short v0, v0

    const/16 v1, 0xa

    .line 78
    invoke-virtual {p0, v1, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 83
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getRadarDataType()I

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0xb

    .line 81
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    .line 84
    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 3

    .line 42
    instance-of p2, p1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    if-eqz p2, :cond_9

    .line 43
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/RadarEncoder;->getTlvBufferFromRadarOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method
