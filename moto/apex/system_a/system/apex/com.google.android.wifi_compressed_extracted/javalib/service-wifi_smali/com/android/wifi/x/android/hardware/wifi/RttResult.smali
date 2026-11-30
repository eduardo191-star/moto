.class public Lcom/android/wifi/x/android/hardware/wifi/RttResult;
.super Ljava/lang/Object;
.source "RttResult.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public addr:[B

.field public baseAkm:J

.field public burstDurationInMs:I

.field public burstNum:I

.field public channelFreqMHz:I

.field public cipherSuite:J

.field public distanceInMm:I

.field public distanceSdInMm:I

.field public distanceSpreadInMm:I

.field public i2rTxLtfRepetitionCount:B

.field public isRangingFrameProtectionEnabled:Z

.field public isSecureLtfEnabled:Z

.field public lci:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

.field public lcr:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

.field public measurementNumber:I

.field public negotiatedBurstNum:I

.field public ntbMaxMeasurementTime:J

.field public ntbMinMeasurementTime:J

.field public numRxSpatialStreams:B

.field public numTxSpatialStreams:B

.field public numberPerBurstPeer:B

.field public packetBw:I

.field public pasnComebackAfterMillis:J

.field public pasnComebackCookie:[B

.field public r2iTxLtfRepetitionCount:B

.field public retryAfterDuration:B

.field public rssi:I

.field public rssiSpread:I

.field public rtt:J

.field public rttSd:J

.field public rttSpread:J

.field public rxRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

.field public secureHeLtfProtocolVersion:I

.field public status:I

.field public successNumber:I

.field public timeStampInUs:J

.field public txRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

.field public type:I

.field public vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 200
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/RttResult$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/RttResult$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->burstNum:I

    .line 22
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->measurementNumber:I

    .line 24
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->successNumber:I

    .line 35
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numberPerBurstPeer:B

    .line 43
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->retryAfterDuration:B

    .line 47
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssi:I

    .line 49
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssiSpread:I

    const-wide/16 v1, 0x0

    .line 61
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rtt:J

    .line 63
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rttSd:J

    .line 65
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rttSpread:J

    .line 67
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceInMm:I

    .line 69
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    .line 75
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSpreadInMm:I

    .line 77
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->timeStampInUs:J

    .line 82
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->burstDurationInMs:I

    .line 84
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->negotiatedBurstNum:I

    .line 93
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->channelFreqMHz:I

    .line 106
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->i2rTxLtfRepetitionCount:B

    .line 113
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->r2iTxLtfRepetitionCount:B

    .line 130
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMinMeasurementTime:J

    .line 147
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMaxMeasurementTime:J

    .line 154
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numTxSpatialStreams:B

    .line 161
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numRxSpatialStreams:B

    .line 168
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isRangingFrameProtectionEnabled:Z

    .line 170
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isSecureLtfEnabled:Z

    .line 175
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->baseAkm:J

    .line 180
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->cipherSuite:J

    .line 182
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->secureHeLtfProtocolVersion:I

    .line 190
    iput-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->pasnComebackAfterMillis:J

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 363
    :cond_4
    instance-of v1, p1, [Ljava/lang/Object;

    if-eqz v1, :cond_19

    .line 365
    check-cast p1, [Ljava/lang/Object;

    array-length v1, p1

    move v2, v0

    :goto_c
    if-ge v0, v1, :cond_18

    aget-object v3, p1, v0

    .line 366
    invoke-direct {p0, v3}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->describeContents(Ljava/lang/Object;)I

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_18
    return v2

    .line 370
    :cond_19
    instance-of p0, p1, Landroid/os/Parcelable;

    if-eqz p0, :cond_24

    .line 371
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    return p0

    :cond_24
    return v0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 354
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->txRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 355
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rxRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 356
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 357
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 358
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 8

    .line 262
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 263
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_38a

    .line 266
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 348
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 346
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 267
    :cond_21
    :try_start_21
    const-class v2, [B

    const/4 v4, 0x6

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->addr:[B

    .line 268
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_34
    .catchall {:try_start_21 .. :try_end_34} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_3f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_3b

    goto :goto_18

    .line 346
    :cond_3b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 269
    :cond_3f
    :try_start_3f
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->burstNum:I

    .line 270
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_54

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_50

    goto :goto_18

    .line 346
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 271
    :cond_54
    :try_start_54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->measurementNumber:I

    .line 272
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_5e
    .catchall {:try_start_54 .. :try_end_5e} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_69

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_65

    goto :goto_18

    .line 346
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 273
    :cond_69
    :try_start_69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->successNumber:I

    .line 274
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_7a

    goto :goto_18

    .line 346
    :cond_7a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 275
    :cond_7e
    :try_start_7e
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numberPerBurstPeer:B

    .line 276
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_88
    .catchall {:try_start_7e .. :try_end_88} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_93

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8f

    goto :goto_18

    .line 346
    :cond_8f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 277
    :cond_93
    :try_start_93
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->status:I

    .line 278
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_9d
    .catchall {:try_start_93 .. :try_end_9d} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a5

    goto/16 :goto_18

    .line 346
    :cond_a5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 279
    :cond_a9
    :try_start_a9
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->retryAfterDuration:B

    .line 280
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b3
    .catchall {:try_start_a9 .. :try_end_b3} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_bf

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_bb

    goto/16 :goto_18

    .line 346
    :cond_bb
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 281
    :cond_bf
    :try_start_bf
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->type:I

    .line 282
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c9
    .catchall {:try_start_bf .. :try_end_c9} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_d5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d1

    goto/16 :goto_18

    .line 346
    :cond_d1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 283
    :cond_d5
    :try_start_d5
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssi:I

    .line 284
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_df
    .catchall {:try_start_d5 .. :try_end_df} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_eb

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_e7

    goto/16 :goto_18

    .line 346
    :cond_e7
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 285
    :cond_eb
    :try_start_eb
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssiSpread:I

    .line 286
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f5
    .catchall {:try_start_eb .. :try_end_f5} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_101

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_fd

    goto/16 :goto_18

    .line 346
    :cond_fd
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 287
    :cond_101
    :try_start_101
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->txRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    .line 288
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_10f
    .catchall {:try_start_101 .. :try_end_10f} :catchall_388

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_11b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_117

    goto/16 :goto_18

    .line 346
    :cond_117
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 289
    :cond_11b
    :try_start_11b
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rxRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    .line 290
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_127
    .catchall {:try_start_11b .. :try_end_127} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_133

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_12f

    goto/16 :goto_18

    .line 346
    :cond_12f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 291
    :cond_133
    :try_start_133
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rtt:J

    .line 292
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_13d
    .catchall {:try_start_133 .. :try_end_13d} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_149

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_145

    goto/16 :goto_18

    .line 346
    :cond_145
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 293
    :cond_149
    :try_start_149
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rttSd:J

    .line 294
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_153
    .catchall {:try_start_149 .. :try_end_153} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_15f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_15b

    goto/16 :goto_18

    .line 346
    :cond_15b
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 295
    :cond_15f
    :try_start_15f
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rttSpread:J

    .line 296
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_169
    .catchall {:try_start_15f .. :try_end_169} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_175

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_171

    goto/16 :goto_18

    .line 346
    :cond_171
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 297
    :cond_175
    :try_start_175
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceInMm:I

    .line 298
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_17f
    .catchall {:try_start_175 .. :try_end_17f} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_18b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_187

    goto/16 :goto_18

    .line 346
    :cond_187
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 299
    :cond_18b
    :try_start_18b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    .line 300
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_195
    .catchall {:try_start_18b .. :try_end_195} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1a1

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_19d

    goto/16 :goto_18

    .line 346
    :cond_19d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 301
    :cond_1a1
    :try_start_1a1
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSpreadInMm:I

    .line 302
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1ab
    .catchall {:try_start_1a1 .. :try_end_1ab} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1b7

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1b3

    goto/16 :goto_18

    .line 346
    :cond_1b3
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 303
    :cond_1b7
    :try_start_1b7
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->timeStampInUs:J

    .line 304
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1c1
    .catchall {:try_start_1b7 .. :try_end_1c1} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1cd

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1c9

    goto/16 :goto_18

    .line 346
    :cond_1c9
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 305
    :cond_1cd
    :try_start_1cd
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->burstDurationInMs:I

    .line 306
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1d7
    .catchall {:try_start_1cd .. :try_end_1d7} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1e3

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1df

    goto/16 :goto_18

    .line 346
    :cond_1df
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 307
    :cond_1e3
    :try_start_1e3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->negotiatedBurstNum:I

    .line 308
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_1ed
    .catchall {:try_start_1e3 .. :try_end_1ed} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1f9

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1f5

    goto/16 :goto_18

    .line 346
    :cond_1f5
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 309
    :cond_1f9
    :try_start_1f9
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    iput-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    .line 310
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_207
    .catchall {:try_start_1f9 .. :try_end_207} :catchall_388

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_213

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_20f

    goto/16 :goto_18

    .line 346
    :cond_20f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 311
    :cond_213
    :try_start_213
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    .line 312
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_21f
    .catchall {:try_start_213 .. :try_end_21f} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_22b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_227

    goto/16 :goto_18

    .line 346
    :cond_227
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 313
    :cond_22b
    :try_start_22b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->channelFreqMHz:I

    .line 314
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_235
    .catchall {:try_start_22b .. :try_end_235} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_241

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_23d

    goto/16 :goto_18

    .line 346
    :cond_23d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 315
    :cond_241
    :try_start_241
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->packetBw:I

    .line 316
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_24b
    .catchall {:try_start_241 .. :try_end_24b} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_257

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_253

    goto/16 :goto_18

    .line 346
    :cond_253
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 317
    :cond_257
    :try_start_257
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->i2rTxLtfRepetitionCount:B

    .line 318
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_261
    .catchall {:try_start_257 .. :try_end_261} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_26d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_269

    goto/16 :goto_18

    .line 346
    :cond_269
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 319
    :cond_26d
    :try_start_26d
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->r2iTxLtfRepetitionCount:B

    .line 320
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_277
    .catchall {:try_start_26d .. :try_end_277} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_283

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_27f

    goto/16 :goto_18

    .line 346
    :cond_27f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 321
    :cond_283
    :try_start_283
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMinMeasurementTime:J

    .line 322
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_28d
    .catchall {:try_start_283 .. :try_end_28d} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_299

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_295

    goto/16 :goto_18

    .line 346
    :cond_295
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 323
    :cond_299
    :try_start_299
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMaxMeasurementTime:J

    .line 324
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2a3
    .catchall {:try_start_299 .. :try_end_2a3} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_2af

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_2ab

    goto/16 :goto_18

    .line 346
    :cond_2ab
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 325
    :cond_2af
    :try_start_2af
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numTxSpatialStreams:B

    .line 326
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b9
    .catchall {:try_start_2af .. :try_end_2b9} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_2c5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_2c1

    goto/16 :goto_18

    .line 346
    :cond_2c1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 327
    :cond_2c5
    :try_start_2c5
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    iput-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numRxSpatialStreams:B

    .line 328
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2cf
    .catchall {:try_start_2c5 .. :try_end_2cf} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_2db

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_2d7

    goto/16 :goto_18

    .line 346
    :cond_2d7
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 329
    :cond_2db
    :try_start_2db
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    .line 330
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2e9
    .catchall {:try_start_2db .. :try_end_2e9} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_2f5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_2f1

    goto/16 :goto_18

    .line 346
    :cond_2f1
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 331
    :cond_2f5
    :try_start_2f5
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isRangingFrameProtectionEnabled:Z

    .line 332
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2ff
    .catchall {:try_start_2f5 .. :try_end_2ff} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_30b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_307

    goto/16 :goto_18

    .line 346
    :cond_307
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 333
    :cond_30b
    :try_start_30b
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isSecureLtfEnabled:Z

    .line 334
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_315
    .catchall {:try_start_30b .. :try_end_315} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_321

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_31d

    goto/16 :goto_18

    .line 346
    :cond_31d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 335
    :cond_321
    :try_start_321
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->baseAkm:J

    .line 336
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_32b
    .catchall {:try_start_321 .. :try_end_32b} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_337

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_333

    goto/16 :goto_18

    .line 346
    :cond_333
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 337
    :cond_337
    :try_start_337
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->cipherSuite:J

    .line 338
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_341
    .catchall {:try_start_337 .. :try_end_341} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_34d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_349

    goto/16 :goto_18

    .line 346
    :cond_349
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 339
    :cond_34d
    :try_start_34d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->secureHeLtfProtocolVersion:I

    .line 340
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_357
    .catchall {:try_start_34d .. :try_end_357} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_363

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_35f

    goto/16 :goto_18

    .line 346
    :cond_35f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 341
    :cond_363
    :try_start_363
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->pasnComebackAfterMillis:J

    .line 342
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_36d
    .catchall {:try_start_363 .. :try_end_36d} :catchall_388

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_379

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_375

    goto/16 :goto_18

    .line 346
    :cond_375
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 343
    :cond_379
    :try_start_379
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->pasnComebackCookie:[B
    :try_end_37f
    .catchall {:try_start_379 .. :try_end_37f} :catchall_388

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_384

    goto/16 :goto_18

    .line 346
    :cond_384
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_388
    move-exception p0

    goto :goto_392

    .line 265
    :cond_38a
    :try_start_38a
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_392
    .catchall {:try_start_38a .. :try_end_392} :catchall_388

    :goto_392
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_399

    .line 346
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_399
    add-int/2addr v0, v1

    .line 348
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 349
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6

    .line 214
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 215
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 216
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->addr:[B

    const/4 v2, 0x6

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 217
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->burstNum:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 218
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->measurementNumber:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 219
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->successNumber:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 220
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numberPerBurstPeer:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 221
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->status:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 222
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->retryAfterDuration:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 223
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->type:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 224
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssi:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 225
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rssiSpread:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 226
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->txRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 227
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rxRate:Lcom/android/wifi/x/android/hardware/wifi/WifiRateInfo;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 228
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rtt:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 229
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rttSd:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 230
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->rttSpread:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 231
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceInMm:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 232
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSdInMm:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->distanceSpreadInMm:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 234
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->timeStampInUs:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 235
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->burstDurationInMs:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 236
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->negotiatedBurstNum:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 237
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lci:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 238
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->lcr:Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 239
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->channelFreqMHz:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 240
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->packetBw:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 241
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->i2rTxLtfRepetitionCount:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 242
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->r2iTxLtfRepetitionCount:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 243
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMinMeasurementTime:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 244
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->ntbMaxMeasurementTime:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 245
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numTxSpatialStreams:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 246
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->numRxSpatialStreams:B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeByte(B)V

    .line 247
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 248
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isRangingFrameProtectionEnabled:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 249
    iget-boolean p2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->isSecureLtfEnabled:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 250
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->baseAkm:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 251
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->cipherSuite:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 252
    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->secureHeLtfProtocolVersion:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 253
    iget-wide v1, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->pasnComebackAfterMillis:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 254
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->pasnComebackCookie:[B

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 255
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 256
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 257
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 258
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
