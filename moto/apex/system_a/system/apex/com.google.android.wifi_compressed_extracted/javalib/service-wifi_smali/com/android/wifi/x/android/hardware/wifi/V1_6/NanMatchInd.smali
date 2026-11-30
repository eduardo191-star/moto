.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;
.super Ljava/lang/Object;
.source "NanMatchInd.java"


# instance fields
.field public addr:[B

.field public discoverySessionId:B

.field public extendedServiceSpecificInfo:Ljava/util/ArrayList;

.field public matchFilter:Ljava/util/ArrayList;

.field public matchOccuredInBeaconFlag:Z

.field public outOfResourceFlag:Z

.field public peerCipherType:I

.field public peerId:I

.field public peerRequiresRanging:Z

.field public peerRequiresSecurityEnabledInNdp:Z

.field public rangingIndicationType:I

.field public rangingMeasurementInMm:I

.field public rssiValue:B

.field public scid:Ljava/util/ArrayList;

.field public serviceSpecificInfo:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    const/4 v1, 0x6

    .line 18
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    .line 25
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 32
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    .line 40
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    .line 45
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchOccuredInBeaconFlag:Z

    .line 51
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->outOfResourceFlag:Z

    .line 58
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rssiValue:B

    .line 63
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerCipherType:I

    .line 70
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    .line 77
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresRanging:Z

    .line 94
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 116
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;

    if-eq v2, v3, :cond_11

    return v1

    .line 119
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;

    .line 120
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    if-eq v2, v3, :cond_1a

    return v1

    .line 123
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    if-eq v2, v3, :cond_21

    return v1

    .line 126
    :cond_21
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 129
    :cond_2c
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_37

    return v1

    .line 132
    :cond_37
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_42

    return v1

    .line 135
    :cond_42
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4d

    return v1

    .line 138
    :cond_4d
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchOccuredInBeaconFlag:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchOccuredInBeaconFlag:Z

    if-eq v2, v3, :cond_54

    return v1

    .line 141
    :cond_54
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->outOfResourceFlag:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->outOfResourceFlag:Z

    if-eq v2, v3, :cond_5b

    return v1

    .line 144
    :cond_5b
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rssiValue:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rssiValue:B

    if-eq v2, v3, :cond_62

    return v1

    .line 147
    :cond_62
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerCipherType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerCipherType:I

    if-eq v2, v3, :cond_69

    return v1

    .line 150
    :cond_69
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    if-eq v2, v3, :cond_70

    return v1

    .line 153
    :cond_70
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresRanging:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresRanging:Z

    if-eq v2, v3, :cond_77

    return v1

    .line 156
    :cond_77
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    if-eq v2, v3, :cond_7e

    return v1

    .line 159
    :cond_7e
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingIndicationType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingIndicationType:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_91

    return v1

    .line 162
    :cond_91
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9c

    return v1

    :cond_9c
    return v0
.end method

.method public final hashCode()I
    .registers 18

    move-object/from16 v0, p0

    .line 170
    iget-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    .line 171
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    .line 172
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    .line 173
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 174
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    .line 175
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    .line 176
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchOccuredInBeaconFlag:Z

    .line 177
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->outOfResourceFlag:Z

    .line 178
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rssiValue:B

    .line 179
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerCipherType:I

    .line 180
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    .line 181
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresRanging:Z

    .line 182
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    .line 183
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingIndicationType:I

    .line 184
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget-object v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    .line 185
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    filled-new-array/range {v2 .. v16}, [Ljava/lang/Object;

    move-result-object v0

    .line 170
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 254
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v0

    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 255
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 258
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    const/4 v3, 0x6

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    const-wide/16 v0, 0x10

    add-long v7, p3, v0

    const-wide/16 v0, 0x18

    add-long/2addr v0, p3

    .line 262
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    int-to-long v3, v0

    .line 264
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 263
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    move-object v1, v2

    .line 267
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const/4 v9, 0x0

    move v2, v9

    :goto_36
    if-ge v2, v0, :cond_49

    int-to-long v3, v2

    .line 270
    invoke-virtual {p1, v3, v4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v3

    .line 271
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    :cond_49
    const-wide/16 v2, 0x20

    add-long v6, p3, v2

    const-wide/16 v2, 0x28

    add-long/2addr v2, p3

    .line 275
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    int-to-long v2, p1

    .line 277
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v4

    const/4 v8, 0x1

    .line 276
    invoke-virtual/range {v1 .. v8}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object v0

    .line 280
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    move v2, v9

    :goto_64
    if-ge v2, p1, :cond_77

    int-to-long v3, v2

    .line 283
    invoke-virtual {v0, v3, v4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v3

    .line 284
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_64

    :cond_77
    const-wide/16 v2, 0x30

    add-long v6, p3, v2

    const-wide/16 v2, 0x38

    add-long/2addr v2, p3

    .line 288
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    int-to-long v2, p1

    .line 290
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v4

    const/4 v8, 0x1

    .line 289
    invoke-virtual/range {v1 .. v8}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object v0

    .line 293
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    move v2, v9

    :goto_92
    if-ge v2, p1, :cond_a5

    int-to-long v3, v2

    .line 296
    invoke-virtual {v0, v3, v4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v3

    .line 297
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_92

    :cond_a5
    const-wide/16 v2, 0x40

    add-long/2addr v2, p3

    .line 300
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchOccuredInBeaconFlag:Z

    const-wide/16 v2, 0x41

    add-long/2addr v2, p3

    .line 301
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->outOfResourceFlag:Z

    const-wide/16 v2, 0x42

    add-long/2addr v2, p3

    .line 302
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p1

    iput-byte p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rssiValue:B

    const-wide/16 v2, 0x44

    add-long/2addr v2, p3

    .line 303
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerCipherType:I

    const-wide/16 v2, 0x48

    add-long/2addr v2, p3

    .line 304
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    const-wide/16 v2, 0x49

    add-long/2addr v2, p3

    .line 305
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getBool(J)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresRanging:Z

    const-wide/16 v2, 0x4c

    add-long/2addr v2, p3

    .line 306
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    const-wide/16 v2, 0x50

    add-long/2addr v2, p3

    .line 307
    invoke-virtual {p2, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingIndicationType:I

    const-wide/16 v2, 0x58

    add-long v6, p3, v2

    const-wide/16 v2, 0x60

    add-long/2addr p3, v2

    .line 309
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    int-to-long v2, p1

    .line 311
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v4

    const/4 v8, 0x1

    .line 310
    invoke-virtual/range {v1 .. v8}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p2

    .line 314
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    :goto_107
    if-ge v9, p1, :cond_11a

    int-to-long p3, v9

    .line 317
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p3

    .line 318
    iget-object p4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    invoke-static {p3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_107

    :cond_11a
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x68

    .line 227
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 228
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.discoverySessionId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 193
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->discoverySessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 194
    const-string v1, ", .peerId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 196
    const-string v1, ", .addr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->addr:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    const-string v1, ", .serviceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 200
    const-string v1, ", .extendedServiceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 202
    const-string v1, ", .matchFilter = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchFilter:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 204
    const-string v1, ", .matchOccuredInBeaconFlag = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->matchOccuredInBeaconFlag:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 206
    const-string v1, ", .outOfResourceFlag = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->outOfResourceFlag:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 208
    const-string v1, ", .rssiValue = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rssiValue:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 210
    const-string v1, ", .peerCipherType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerCipherType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCipherSuiteType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    const-string v1, ", .peerRequiresSecurityEnabledInNdp = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresSecurityEnabledInNdp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 214
    const-string v1, ", .peerRequiresRanging = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->peerRequiresRanging:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 216
    const-string v1, ", .rangingMeasurementInMm = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingMeasurementInMm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 218
    const-string v1, ", .rangingIndicationType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->rangingIndicationType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRangingIndication;->dumpBitfield(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    const-string v1, ", .scid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;->scid:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 222
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
