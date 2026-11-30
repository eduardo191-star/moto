.class public Lcom/android/server/uwb/params/FiraEncoder;
.super Lcom/android/server/uwb/params/TlvEncoder;
.source "FiraEncoder.java"


# instance fields
.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;)V
    .registers 2

    .line 46
    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvEncoder;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/android/server/uwb/params/FiraEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    return-void
.end method

.method private configureStsParameters(Lcom/android/server/uwb/params/TlvBuffer$Builder;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V
    .registers 6

    .line 287
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result p0

    if-nez p0, :cond_26

    .line 291
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getVendorId()[B

    move-result-object p0

    if-eqz p0, :cond_15

    .line 292
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getVendorId()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/params/FiraEncoder;->getComputedVendorId([B)[B

    move-result-object p0

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    const/16 v0, 0x27

    .line 291
    invoke-virtual {p1, v0, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object p0

    const/16 p1, 0x28

    .line 293
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStaticStsIV()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void

    :cond_26
    const/4 v0, 0x2

    const/16 v1, 0x30

    if-ne p0, v0, :cond_39

    .line 295
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result p0

    if-nez p0, :cond_78

    .line 296
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSubSessionId()I

    move-result p0

    invoke-virtual {p1, v1, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void

    :cond_39
    const/4 v0, 0x3

    const/16 v2, 0x45

    if-ne p0, v0, :cond_4c

    .line 299
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionKey()[B

    move-result-object p0

    if-eqz p0, :cond_78

    .line 300
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionKey()[B

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void

    :cond_4c
    const/4 v0, 0x4

    if-ne p0, v0, :cond_78

    .line 303
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result p0

    if-nez p0, :cond_6b

    .line 304
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSubSessionId()I

    move-result p0

    invoke-virtual {p1, v1, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 305
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSubsessionKey()[B

    move-result-object p0

    if-eqz p0, :cond_6b

    const/16 p0, 0x46

    .line 307
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSubsessionKey()[B

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 310
    :cond_6b
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionKey()[B

    move-result-object p0

    if-eqz p0, :cond_78

    .line 311
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionKey()[B

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_78
    return-void
.end method

.method private static getComputedMacAddress(Landroid/uwb/UwbAddress;)[B
    .registers 2

    .line 440
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_f

    .line 441
    invoke-virtual {p0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object p0

    return-object p0

    .line 443
    :cond_f
    invoke-virtual {p0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object p0

    return-object p0
.end method

.method private static getComputedVendorId([B)[B
    .registers 2

    .line 447
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_a

    .line 448
    invoke-static {p0}, Lcom/android/server/uwb/params/TlvUtil;->getReverseBytes([B)[B

    move-result-object p0

    :cond_a
    return-object p0
.end method

.method private getRangingRoundControl(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 4

    .line 416
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasRangingResultReportMessage()Z

    move-result p0

    int-to-byte p0, p0

    int-to-byte p0, p0

    .line 419
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasControlMessage()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_10

    :cond_f
    move v0, v1

    :goto_10
    int-to-byte v0, v0

    or-int/2addr p0, v0

    int-to-byte p0, p0

    .line 422
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasRangingControlPhase()Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v1, 0x4

    :cond_1a
    int-to-byte v0, v1

    or-int/2addr p0, v0

    int-to-byte p0, p0

    .line 425
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getScheduledMode()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2d

    .line 426
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMeasurementReportPhase()I

    move-result v0

    if-ne v0, v1, :cond_2d

    or-int/lit8 p0, p0, 0x40

    int-to-byte p0, p0

    .line 432
    :cond_2d
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMeasurementReportType()I

    move-result p1

    if-ne p1, v1, :cond_36

    or-int/lit8 p0, p0, -0x80

    int-to-byte p0, p0

    :cond_36
    return p0
.end method

.method private getResultReportConfig(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 4

    .line 404
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasTimeOfFlightReport()Z

    move-result p0

    .line 405
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasAngleOfArrivalAzimuthReport()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    const/4 v0, 0x2

    goto :goto_e

    :cond_d
    move v0, v1

    :goto_e
    or-int/2addr p0, v0

    .line 406
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasAngleOfArrivalElevationReport()Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x4

    goto :goto_18

    :cond_17
    move v0, v1

    :goto_18
    or-int/2addr p0, v0

    .line 407
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->hasAngleOfArrivalFigureOfMeritReport()Z

    move-result p1

    if-eqz p1, :cond_21

    const/16 v1, 0x8

    :cond_21
    or-int/2addr p0, v1

    return p0
.end method

.method private getSessionTimeBase(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 8

    const/16 p0, 0x9

    .line 454
    new-array p0, p0, [B

    .line 456
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getReferenceTimeBase()I

    move-result v0

    int-to-byte v0, v0

    const/4 v1, 0x0

    aput-byte v0, p0, v1

    .line 457
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getReferenceSessionHandle()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/uwb/params/TlvUtil;->getBytes(I)[B

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    move v3, v2

    :goto_17
    if-ltz v3, :cond_23

    add-int/lit8 v4, v1, 0x1

    .line 459
    aget-byte v5, v0, v3

    aput-byte v5, p0, v1

    add-int/lit8 v3, v3, -0x1

    move v1, v4

    goto :goto_17

    .line 462
    :cond_23
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionOffsetInMicroSeconds()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/uwb/params/TlvUtil;->getBytes(I)[B

    move-result-object p1

    :goto_2b
    if-ltz v2, :cond_37

    add-int/lit8 v0, v1, 0x1

    .line 464
    aget-byte v3, p1, v2

    aput-byte v3, p0, v1

    add-int/lit8 v2, v2, -0x1

    move v1, v0

    goto :goto_2b

    :cond_37
    return-object p0
.end method

.method private getTlvBufferFromFiraOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 24

    move-object/from16 v0, p0

    .line 76
    move-object/from16 v1, p1

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 77
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result v2

    .line 78
    invoke-direct {v0, v1}, Lcom/android/server/uwb/params/FiraEncoder;->getResultReportConfig(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v3

    .line 79
    invoke-direct {v0, v1}, Lcom/android/server/uwb/params/FiraEncoder;->getRangingRoundControl(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v4

    .line 80
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v5

    .line 81
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result v6

    .line 83
    new-instance v7, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    .line 84
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingRoundUsage()I

    move-result v8

    int-to-byte v8, v8

    const/4 v9, 0x1

    invoke-virtual {v7, v9, v8}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v7

    int-to-byte v8, v6

    const/4 v10, 0x2

    .line 85
    invoke-virtual {v7, v10, v8}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v7

    .line 86
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMultiNodeMode()I

    move-result v8

    int-to-byte v8, v8

    const/4 v11, 0x3

    invoke-virtual {v7, v11, v8}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v7

    .line 87
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getChannelNumber()I

    move-result v8

    int-to-byte v8, v8

    const/4 v12, 0x4

    invoke-virtual {v7, v12, v8}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v7

    .line 88
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceAddress()Landroid/uwb/UwbAddress;

    move-result-object v8

    invoke-virtual {v8}, Landroid/uwb/UwbAddress;->size()I

    move-result v8

    .line 89
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceAddress()Landroid/uwb/UwbAddress;

    move-result-object v13

    invoke-static {v13}, Lcom/android/server/uwb/params/FiraEncoder;->getComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object v13

    const/4 v14, 0x6

    .line 88
    invoke-virtual {v7, v14, v8, v13}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v7

    .line 90
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSlotDurationRstu()I

    move-result v8

    int-to-short v8, v8

    const/16 v13, 0x8

    invoke-virtual {v7, v13, v8}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v7

    .line 91
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getFcsType()I

    move-result v8

    int-to-byte v8, v8

    const/16 v15, 0xb

    invoke-virtual {v7, v15, v8}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v7

    const/16 v8, 0xc

    int-to-byte v4, v4

    .line 92
    invoke-virtual {v7, v8, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 94
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getAoaResultRequest()I

    move-result v7

    int-to-byte v7, v7

    const/16 v8, 0xd

    invoke-virtual {v4, v8, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 95
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfConfig()I

    move-result v7

    int-to-byte v7, v7

    const/16 v8, 0xe

    invoke-virtual {v4, v8, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 97
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfProximityNear()I

    move-result v7

    int-to-short v7, v7

    const/16 v8, 0xf

    .line 96
    invoke-virtual {v4, v8, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 99
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfProximityFar()I

    move-result v7

    int-to-short v7, v7

    const/16 v8, 0x10

    .line 98
    invoke-virtual {v4, v8, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 100
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x11

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 101
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRframeConfig()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x12

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 103
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->isRssiReportingEnabled()Z

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x13

    .line 102
    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 104
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getPreambleCodeIndex()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x14

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 105
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSfdId()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x15

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 106
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getPsduDataRate()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x16

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 107
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getPreambleDuration()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x17

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 109
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingTimeStruct()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x1a

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 110
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSlotsPerRangingRound()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x1b

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 111
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getPrfMode()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x1f

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 112
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getScheduledMode()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x22

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    const/16 v7, 0x23

    .line 114
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->isKeyRotationEnabled()Z

    move-result v15

    .line 113
    invoke-virtual {v4, v7, v15}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 115
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getKeyRotationRate()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x24

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 116
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionPriority()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x25

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 117
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMacAddressMode()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x26

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 118
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsSegmentCount()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x29

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 119
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMaxRangingRoundRetries()I

    move-result v7

    int-to-short v7, v7

    const/16 v15, 0x2a

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 121
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getHoppingMode()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x2c

    .line 120
    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 122
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getBlockStrideLength()I

    move-result v7

    int-to-byte v7, v7

    const/16 v15, 0x2d

    invoke-virtual {v4, v15, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    const/16 v7, 0x2e

    int-to-byte v3, v3

    .line 123
    invoke-virtual {v4, v7, v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 125
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getInBandTerminationAttemptCount()I

    move-result v4

    int-to-byte v4, v4

    const/16 v7, 0x2f

    .line 124
    invoke-virtual {v3, v7, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 127
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMaxNumberOfMeasurements()I

    move-result v4

    int-to-short v4, v4

    const/16 v7, 0x32

    .line 126
    invoke-virtual {v3, v7, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 128
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsLength()I

    move-result v4

    int-to-byte v4, v4

    const/16 v7, 0x35

    invoke-virtual {v3, v7, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v3

    .line 129
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getPrfMode()I

    move-result v4

    if-nez v4, :cond_1a9

    .line 131
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getBprfPhrDataRate()I

    move-result v4

    int-to-byte v4, v4

    const/16 v7, 0x31

    .line 130
    invoke-virtual {v3, v7, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 133
    :cond_1a9
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v4

    const/16 v7, 0x9

    if-eq v4, v12, :cond_1b8

    .line 134
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingIntervalMs()I

    move-result v4

    invoke-virtual {v3, v7, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_1b8
    const/4 v4, 0x0

    if-eq v5, v13, :cond_1c3

    .line 137
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result v15

    int-to-byte v15, v15

    invoke-virtual {v3, v4, v15}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 141
    :cond_1c3
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getScheduledMode()I

    move-result v15

    move/from16 p1, v4

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingRoundUsage()I

    move-result v4

    .line 140
    invoke-direct {v0, v15, v4}, Lcom/android/server/uwb/params/FiraEncoder;->isTimeScheduledTwrSession(II)Z

    move-result v4

    const/4 v15, 0x5

    const/4 v14, 0x7

    if-eqz v4, :cond_223

    .line 142
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_223

    const/16 v4, 0x400

    .line 143
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 144
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1ed
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_203

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/uwb/UwbAddress;

    .line 145
    invoke-static/range {v17 .. v17}, Lcom/android/server/uwb/params/FiraEncoder;->getComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 v8, 0x10

    goto :goto_1ed

    .line 149
    :cond_203
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDestAddressList()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    int-to-byte v8, v8

    .line 148
    invoke-virtual {v3, v15, v8}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v8

    .line 151
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v15

    .line 152
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-static {v7, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v4

    .line 150
    invoke-virtual {v8, v14, v15, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(II[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 156
    :cond_223
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v4

    const/16 v7, 0x2b

    if-lt v4, v10, :cond_2b6

    if-eq v5, v13, :cond_247

    .line 160
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getAbsoluteInitiationTime()J

    move-result-wide v4

    const-wide/16 v19, 0x0

    cmp-long v4, v4, v19

    if-lez v4, :cond_23f

    .line 162
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getAbsoluteInitiationTime()J

    move-result-wide v4

    .line 161
    invoke-virtual {v3, v7, v4, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putLong(IJ)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_251

    .line 165
    :cond_23f
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getInitiationTime()J

    move-result-wide v4

    .line 164
    invoke-virtual {v3, v7, v4, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putLong(IJ)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_251

    .line 169
    :cond_247
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDlTdoaBlockStriding()I

    move-result v4

    int-to-byte v4, v4

    const/16 v5, 0x43

    .line 168
    invoke-virtual {v3, v5, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 171
    :goto_251
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getLinkLayerMode()I

    move-result v4

    int-to-byte v4, v4

    const/16 v5, 0x18

    invoke-virtual {v3, v5, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 173
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDataRepetitionCount()I

    move-result v5

    int-to-byte v5, v5

    const/16 v7, 0x19

    .line 172
    invoke-virtual {v4, v7, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    const/16 v5, 0x47

    .line 175
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionDataTransferStatusNtfConfig()Z

    move-result v7

    .line 174
    invoke-virtual {v4, v5, v7}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v4

    .line 177
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getApplicationDataEndpoint()I

    move-result v5

    int-to-byte v5, v5

    const/16 v7, 0x4c

    .line 176
    invoke-virtual {v4, v7, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    if-ne v2, v9, :cond_290

    .line 179
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getReferenceTimeBase()I

    move-result v2

    .line 178
    invoke-static {v2, v9}, Lcom/android/server/uwb/util/UwbUtil;->isBitSet(II)Z

    move-result v2

    if-eqz v2, :cond_290

    const/16 v2, 0x48

    .line 182
    invoke-direct {v0, v1}, Lcom/android/server/uwb/params/FiraEncoder;->getSessionTimeBase(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B

    move-result-object v4

    .line 181
    invoke-virtual {v3, v2, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_290
    if-eq v6, v12, :cond_294

    if-ne v6, v11, :cond_2cc

    .line 186
    :cond_294
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSecureRangingNefaLevel()I

    move-result v2

    if-nez v2, :cond_2a0

    .line 187
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSecureRangingCswLength()I

    move-result v2

    if-eq v2, v12, :cond_2cc

    .line 190
    :cond_2a0
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSecureRangingNefaLevel()I

    move-result v2

    int-to-byte v2, v2

    const/16 v4, 0x4a

    .line 189
    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 192
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSecureRangingCswLength()I

    move-result v4

    int-to-byte v4, v4

    const/16 v5, 0x4b

    .line 191
    invoke-virtual {v2, v5, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_2cc

    :cond_2b6
    if-eq v5, v13, :cond_2c3

    .line 198
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getInitiationTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toIntExact(J)I

    move-result v2

    .line 197
    invoke-virtual {v3, v7, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_2c3
    const/16 v2, 0x1c

    .line 201
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->isTxAdaptivePayloadPowerEnabled()Z

    move-result v4

    .line 200
    invoke-virtual {v3, v2, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 204
    :cond_2cc
    :goto_2cc
    invoke-direct {v0, v3, v1}, Lcom/android/server/uwb/params/FiraEncoder;->configureStsParameters(Lcom/android/server/uwb/params/TlvBuffer$Builder;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V

    .line 206
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getAoaResultRequest()I

    move-result v2

    const/16 v4, 0xf0

    if-ne v2, v4, :cond_2f7

    .line 209
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getNumOfMsrmtFocusOnRange()I

    move-result v2

    int-to-byte v2, v2

    const/16 v4, 0xe3

    .line 208
    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 211
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getNumOfMsrmtFocusOnAoaAzimuth()I

    move-result v4

    int-to-byte v4, v4

    const/16 v5, 0xe4

    .line 210
    invoke-virtual {v2, v5, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 213
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getNumOfMsrmtFocusOnAoaElevation()I

    move-result v4

    int-to-byte v4, v4

    const/16 v5, 0xe5

    .line 212
    invoke-virtual {v2, v5, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 215
    :cond_2f7
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfConfig()I

    move-result v2

    invoke-static {v2}, Lcom/android/server/uwb/params/FiraEncoder;->hasAoaBoundInRangeDataNtfConfig(I)Z

    move-result v2

    if-eqz v2, :cond_358

    .line 222
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfAoaAzimuthLower()D

    move-result-wide v4

    .line 221
    invoke-static {v4, v5}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v2

    const/16 v4, 0x9

    .line 220
    invoke-static {v2, v4, v14}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v2

    const/16 v5, 0x10

    invoke-static {v2, v5}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v2

    int-to-short v2, v2

    .line 225
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfAoaAzimuthUpper()D

    move-result-wide v6

    .line 224
    invoke-static {v6, v7}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v6

    .line 223
    invoke-static {v6, v4, v14}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v6

    invoke-static {v6, v5}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v6

    int-to-short v6, v6

    .line 228
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfAoaElevationLower()D

    move-result-wide v7

    .line 227
    invoke-static {v7, v8}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v7

    .line 226
    invoke-static {v7, v4, v14}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v7

    invoke-static {v7, v5}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v7

    int-to-short v7, v7

    .line 231
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangeDataNtfAoaElevationUpper()D

    move-result-wide v17

    .line 230
    invoke-static/range {v17 .. v18}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v8

    .line 229
    invoke-static {v8, v4, v14}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v4

    invoke-static {v4, v5}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v4

    int-to-short v4, v4

    new-array v5, v12, [S

    aput-short v2, v5, p1

    aput-short v6, v5, v9

    aput-short v7, v5, v10

    aput-short v4, v5, v11

    const/16 v2, 0x1d

    .line 216
    invoke-virtual {v3, v2, v5}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShortArray(I[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 234
    :cond_358
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->isDiagnosticsEnabled()Z

    move-result v2

    if-eqz v2, :cond_37a

    const/16 v2, 0xe8

    .line 235
    invoke-virtual {v3, v2, v9}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 236
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    const/16 v4, 0xe9

    if-eqz v2, :cond_373

    .line 239
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDiagramsFrameReportsFieldsFlags()B

    move-result v2

    .line 238
    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    goto :goto_37a

    .line 242
    :cond_373
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDiagramsFrameReportsFieldsFlags()B

    move-result v2

    .line 241
    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 245
    :cond_37a
    :goto_37a
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getScheduledMode()I

    move-result v2

    if-nez v2, :cond_389

    const/16 v2, 0x20

    .line 246
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getCapSize()[B

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 248
    :cond_389
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v2

    if-ne v2, v12, :cond_3bc

    const/16 v2, 0x33

    .line 250
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getUlTdoaTxIntervalMs()I

    move-result v4

    .line 249
    invoke-virtual {v3, v2, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    const/16 v2, 0x34

    .line 252
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getUlTdoaRandomWindowMs()I

    move-result v4

    .line 251
    invoke-virtual {v3, v2, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putInt(II)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 254
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getUlTdoaDeviceIdType()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getUlTdoaDeviceId()[B

    move-result-object v4

    .line 253
    invoke-direct {v0, v2, v4}, Lcom/android/server/uwb/params/FiraEncoder;->getUlTdoaDeviceId(I[B)[B

    move-result-object v2

    const/16 v4, 0x38

    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByteArray(I[B)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 256
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getUlTdoaTxTimestampType()I

    move-result v2

    int-to-byte v2, v2

    const/16 v4, 0x39

    .line 255
    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 258
    :cond_3bc
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v2

    const/4 v4, 0x5

    if-eq v2, v4, :cond_3ca

    .line 259
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v2

    const/4 v4, 0x6

    if-ne v2, v4, :cond_3ea

    .line 261
    :cond_3ca
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMinFramesPerRr()I

    move-result v2

    int-to-byte v2, v2

    const/16 v4, 0x3a

    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 262
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getMtuSize()I

    move-result v4

    int-to-short v4, v4

    const/16 v5, 0x3b

    invoke-virtual {v2, v5, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    move-result-object v2

    .line 264
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getInterFrameInterval()I

    move-result v4

    int-to-byte v4, v4

    const/16 v5, 0x3c

    .line 263
    invoke-virtual {v2, v5, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 267
    :cond_3ea
    iget-object v0, v0, Lcom/android/server/uwb/params/FiraEncoder;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isAntennaModeConfigSupported()Z

    move-result v0

    if-eqz v0, :cond_3ff

    const/16 v0, 0xea

    .line 268
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getAntennaMode()B

    move-result v1

    invoke-virtual {v3, v0, v1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 270
    :cond_3ff
    invoke-virtual {v3}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object v0

    return-object v0
.end method

.method private getTlvBufferFromFiraRangingReconfigureParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 11

    .line 328
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    .line 329
    new-instance p0, Lcom/android/server/uwb/params/TlvBuffer$Builder;

    invoke-direct {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;-><init>()V

    .line 330
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getBlockStrideLength()Ljava/lang/Integer;

    move-result-object v0

    .line 331
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataNtfConfig()Ljava/lang/Integer;

    move-result-object v1

    .line 332
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataProximityNear()Ljava/lang/Integer;

    move-result-object v2

    .line 333
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataProximityFar()Ljava/lang/Integer;

    move-result-object v3

    .line 334
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaAzimuthLower()Ljava/lang/Double;

    move-result-object v4

    .line 335
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaAzimuthUpper()Ljava/lang/Double;

    move-result-object v5

    .line 336
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaElevationLower()Ljava/lang/Double;

    move-result-object v6

    .line 337
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getRangeDataAoaElevationUpper()Ljava/lang/Double;

    move-result-object v7

    .line 338
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getSuspendRangingRounds()Ljava/lang/Integer;

    move-result-object p1

    if-eqz v0, :cond_37

    .line 342
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-byte v0, v0

    const/16 v8, 0x2d

    .line 341
    invoke-virtual {p0, v8, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_37
    if-eqz v1, :cond_43

    .line 347
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-byte v0, v0

    const/16 v8, 0xe

    .line 346
    invoke-virtual {p0, v8, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_43
    if-eqz v2, :cond_4f

    .line 352
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-short v0, v0

    const/16 v2, 0xf

    .line 351
    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_4f
    const/16 v0, 0x10

    if-eqz v3, :cond_5b

    .line 357
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-short v2, v2

    .line 356
    invoke-virtual {p0, v0, v2}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShort(IS)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_5b
    if-eqz v1, :cond_10e

    .line 360
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/android/server/uwb/params/FiraEncoder;->hasAoaBoundInRangeDataNtfConfig(I)Z

    move-result v1

    if-eqz v1, :cond_10e

    if-eqz v4, :cond_6b

    if-nez v5, :cond_6f

    :cond_6b
    if-eqz v6, :cond_10e

    if-eqz v7, :cond_10e

    :cond_6f
    if-eqz v4, :cond_76

    .line 364
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    goto :goto_7b

    :cond_76
    const-wide v1, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 363
    :goto_7b
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    if-eqz v5, :cond_86

    .line 367
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    goto :goto_8b

    :cond_86
    const-wide v2, 0x400921fb54442d18L    # Math.PI

    .line 366
    :goto_8b
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    if-eqz v6, :cond_96

    .line 370
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    goto :goto_9b

    :cond_96
    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 369
    :goto_9b
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    if-eqz v7, :cond_a6

    .line 373
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    goto :goto_ab

    :cond_a6
    const-wide v4, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 372
    :goto_ab
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    .line 381
    invoke-virtual {v1}, Ljava/lang/Double;->floatValue()F

    move-result v1

    float-to-double v5, v1

    .line 380
    invoke-static {v5, v6}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v1

    const/16 v5, 0x9

    const/4 v6, 0x7

    .line 379
    invoke-static {v1, v5, v6}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v1

    invoke-static {v1, v0}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v1

    int-to-short v1, v1

    .line 384
    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    float-to-double v7, v2

    .line 383
    invoke-static {v7, v8}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v2

    .line 382
    invoke-static {v2, v5, v6}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v2

    invoke-static {v2, v0}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v2

    int-to-short v2, v2

    .line 387
    invoke-virtual {v3}, Ljava/lang/Double;->floatValue()F

    move-result v3

    float-to-double v7, v3

    .line 386
    invoke-static {v7, v8}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v3

    .line 385
    invoke-static {v3, v5, v6}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v3

    invoke-static {v3, v0}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v3

    int-to-short v3, v3

    .line 390
    invoke-virtual {v4}, Ljava/lang/Double;->floatValue()F

    move-result v4

    float-to-double v7, v4

    .line 389
    invoke-static {v7, v8}, Lcom/android/server/uwb/util/UwbUtil;->radianTodegree(D)F

    move-result v4

    .line 388
    invoke-static {v4, v5, v6}, Lcom/android/server/uwb/util/UwbUtil;->convertFloatToQFormat(FII)I

    move-result v4

    invoke-static {v4, v0}, Lcom/android/server/uwb/util/UwbUtil;->twos_compliment(II)I

    move-result v0

    int-to-short v0, v0

    const/4 v4, 0x4

    new-array v4, v4, [S

    const/4 v5, 0x0

    aput-short v1, v4, v5

    const/4 v1, 0x1

    aput-short v2, v4, v1

    const/4 v1, 0x2

    aput-short v3, v4, v1

    const/4 v1, 0x3

    aput-short v0, v4, v1

    const/16 v0, 0x1d

    .line 375
    invoke-virtual {p0, v0, v4}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putShortArray(I[S)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    :cond_10e
    if-eqz p1, :cond_11a

    .line 396
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-byte p1, p1

    const/16 v0, 0x36

    .line 395
    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->putByte(IB)Lcom/android/server/uwb/params/TlvBuffer$Builder;

    .line 398
    :cond_11a
    invoke-virtual {p0}, Lcom/android/server/uwb/params/TlvBuffer$Builder;->build()Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0
.end method

.method private getUlTdoaDeviceId(I[B)[B
    .registers 4

    const/4 p0, 0x1

    if-nez p1, :cond_9

    .line 319
    new-array p0, p0, [B

    const/4 p1, 0x0

    aput-byte p1, p0, p1

    return-object p0

    .line 321
    :cond_9
    array-length v0, p2

    add-int/2addr v0, p0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    int-to-byte p1, p1

    .line 322
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 323
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 324
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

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

.method private isTimeScheduledTwrSession(II)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-ne p1, p0, :cond_f

    if-eq p2, p0, :cond_e

    const/4 p1, 0x2

    if-eq p2, p1, :cond_e

    const/4 p1, 0x3

    if-eq p2, p1, :cond_e

    const/4 p1, 0x4

    if-ne p2, p1, :cond_f

    :cond_e
    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getTlvBuffer(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;
    .registers 4

    .line 55
    instance-of v0, p2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    if-eqz v0, :cond_7

    .line 56
    check-cast p2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    goto :goto_9

    :cond_7
    sget-object p2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 57
    :goto_9
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz v0, :cond_12

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/params/FiraEncoder;->getTlvBufferFromFiraOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    .line 61
    :cond_12
    instance-of p2, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    if-eqz p2, :cond_1b

    .line 62
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/FiraEncoder;->getTlvBufferFromFiraRangingReconfigureParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Lcom/android/server/uwb/params/TlvBuffer;

    move-result-object p0

    return-object p0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method
