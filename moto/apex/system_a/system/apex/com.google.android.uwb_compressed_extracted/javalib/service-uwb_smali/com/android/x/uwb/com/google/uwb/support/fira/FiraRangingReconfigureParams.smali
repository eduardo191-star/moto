.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraRangingReconfigureParams.java"


# instance fields
.field private final mAction:Ljava/lang/Integer;

.field private final mAddressList:[Landroid/uwb/UwbAddress;

.field private final mBlockStrideLength:Ljava/lang/Integer;

.field private final mRangeDataAoaAzimuthLower:Ljava/lang/Double;

.field private final mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

.field private final mRangeDataAoaElevationLower:Ljava/lang/Double;

.field private final mRangeDataAoaElevationUpper:Ljava/lang/Double;

.field private final mRangeDataNtfConfig:Ljava/lang/Integer;

.field private final mRangeDataProximityFar:Ljava/lang/Integer;

.field private final mRangeDataProximityNear:Ljava/lang/Integer;

.field private final mSubSessionIdList:[I

.field private final mSubSessionKeyList:[B

.field private final mSuspendRangingRounds:Ljava/lang/Integer;


# direct methods
.method private constructor <init>(Ljava/lang/Integer;[Landroid/uwb/UwbAddress;[I[BLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;)V
    .registers 14

    .line 90
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 91
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAction:Ljava/lang/Integer;

    .line 92
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

    .line 93
    iput-object p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionIdList:[I

    .line 94
    iput-object p4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionKeyList:[B

    .line 95
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mBlockStrideLength:Ljava/lang/Integer;

    .line 96
    iput-object p6, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 97
    iput-object p7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    .line 98
    iput-object p8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    .line 99
    iput-object p9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    .line 100
    iput-object p10, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    .line 101
    iput-object p11, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    .line 102
    iput-object p12, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    .line 103
    iput-object p13, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSuspendRangingRounds:Ljava/lang/Integer;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/Integer;[Landroid/uwb/UwbAddress;[I[BLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$1;)V
    .registers 15

    .line 36
    invoke-direct/range {p0 .. p13}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;-><init>(Ljava/lang/Integer;[Landroid/uwb/UwbAddress;[I[BLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 184
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 186
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;
    .registers 3

    .line 269
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 273
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 275
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p0

    return-object p0

    .line 278
    :cond_12
    const-string p0, "Invalid bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 270
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 196
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 197
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 198
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static parseVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;
    .registers 9

    .line 283
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 284
    const-string v1, "action"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_53

    .line 285
    const-string v2, "mac_address_mode"

    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_18

    const/16 v3, 0x8

    .line 291
    :cond_18
    const-string v2, "address_list"

    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v2

    .line 292
    array-length v4, v2

    new-array v4, v4, [Landroid/uwb/UwbAddress;

    const/4 v5, 0x0

    .line 293
    :goto_22
    array-length v6, v2

    if-ge v5, v6, :cond_30

    .line 294
    aget-wide v6, v2, v5

    invoke-static {v6, v7, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v6

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    .line 296
    :cond_30
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v1

    .line 297
    invoke-virtual {v1, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v1

    const-string v2, "sub_session_id_list"

    .line 298
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionIdList([I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    move-result-object v1

    const-string v2, "sub_session_key_list"

    .line 300
    invoke-virtual {p0, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v2

    invoke-static {v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->intArrayToByteArray([I)[B

    move-result-object v2

    .line 299
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionKeyList([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 303
    :cond_53
    const-string v1, "update_block_stride_length"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_62

    .line 304
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setBlockStrideLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 307
    :cond_62
    const-string v1, "update_range_data_ntf_config"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_71

    .line 308
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 311
    :cond_71
    const-string v1, "update_range_data_proximity_near"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_80

    .line 313
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 312
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 316
    :cond_80
    const-string v1, "update_range_data_proximity_far"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8f

    .line 318
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 317
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 321
    :cond_8f
    const-string v1, "range_data_aoa_azimuth_lower"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9e

    .line 323
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 322
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 326
    :cond_9e
    const-string v1, "range_data_aoa_azimuth_upper"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ad

    .line 328
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 327
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 331
    :cond_ad
    const-string v1, "range_data_aoa_elevation_lower"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_bc

    .line 333
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 332
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 336
    :cond_bc
    const-string v1, "range_data_aoa_elevation_upper"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_cb

    .line 338
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    .line 337
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 341
    :cond_cb
    const-string v1, "suspend_ranging_rounds"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_de

    .line 342
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSuspendRangingRounds(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    .line 344
    :cond_de
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAction()Ljava/lang/Integer;
    .registers 1

    .line 114
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAction:Ljava/lang/Integer;

    return-object p0
.end method

.method public getAddressList()[Landroid/uwb/UwbAddress;
    .registers 1

    .line 119
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public getBlockStrideLength()Ljava/lang/Integer;
    .registers 1

    .line 134
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mBlockStrideLength:Ljava/lang/Integer;

    return-object p0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getRangeDataAoaAzimuthLower()Ljava/lang/Double;
    .registers 1

    .line 154
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataAoaAzimuthUpper()Ljava/lang/Double;
    .registers 1

    .line 159
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataAoaElevationLower()Ljava/lang/Double;
    .registers 1

    .line 164
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataAoaElevationUpper()Ljava/lang/Double;
    .registers 1

    .line 169
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public getRangeDataNtfConfig()Ljava/lang/Integer;
    .registers 1

    .line 139
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    return-object p0
.end method

.method public getRangeDataProximityFar()Ljava/lang/Integer;
    .registers 1

    .line 149
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    return-object p0
.end method

.method public getRangeDataProximityNear()Ljava/lang/Integer;
    .registers 1

    .line 144
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    return-object p0
.end method

.method public getSubSessionIdList()[I
    .registers 1

    .line 124
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionIdList:[I

    return-object p0
.end method

.method public getSubSessionKeyList()[B
    .registers 1

    .line 129
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionKeyList:[B

    return-object p0
.end method

.method public getSuspendRangingRounds()Ljava/lang/Integer;
    .registers 1

    .line 175
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSuspendRangingRounds:Ljava/lang/Integer;

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 12

    .line 205
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 206
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAction:Ljava/lang/Integer;

    if-eqz v1, :cond_5a

    .line 207
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAction:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "action"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 210
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

    array-length v2, v1

    new-array v2, v2, [J

    .line 212
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_21
    if-ge v5, v3, :cond_31

    aget-object v7, v1, v5

    add-int/lit8 v8, v6, 0x1

    .line 213
    invoke-static {v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v9

    aput-wide v9, v2, v6

    add-int/lit8 v5, v5, 0x1

    move v6, v8

    goto :goto_21

    .line 216
    :cond_31
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

    aget-object v1, v1, v4

    invoke-virtual {v1}, Landroid/uwb/UwbAddress;->size()I

    move-result v1

    const/16 v3, 0x8

    if-ne v1, v3, :cond_3e

    const/4 v4, 0x2

    .line 219
    :cond_3e
    const-string v1, "mac_address_mode"

    invoke-virtual {v0, v1, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 220
    const-string v1, "address_list"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putLongArray(Ljava/lang/String;[J)V

    .line 221
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionKeyList:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "sub_session_key_list"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 222
    const-string v1, "sub_session_id_list"

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionIdList:[I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 225
    :cond_5a
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mBlockStrideLength:Ljava/lang/Integer;

    if-eqz v1, :cond_67

    .line 226
    const-string v2, "update_block_stride_length"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 229
    :cond_67
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    if-eqz v1, :cond_74

    .line 230
    const-string v2, "update_range_data_ntf_config"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 233
    :cond_74
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-eqz v1, :cond_81

    .line 234
    const-string v2, "update_range_data_proximity_near"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 237
    :cond_81
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-eqz v1, :cond_8e

    .line 238
    const-string v2, "update_range_data_proximity_far"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 241
    :cond_8e
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-eqz v1, :cond_9b

    .line 242
    const-string v2, "range_data_aoa_azimuth_lower"

    .line 243
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 242
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 246
    :cond_9b
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-eqz v1, :cond_a8

    .line 247
    const-string v2, "range_data_aoa_azimuth_upper"

    .line 248
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 247
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 251
    :cond_a8
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-eqz v1, :cond_b5

    .line 252
    const-string v2, "range_data_aoa_elevation_lower"

    .line 253
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 252
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 256
    :cond_b5
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-eqz v1, :cond_c2

    .line 257
    const-string v2, "range_data_aoa_elevation_upper"

    .line 258
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 257
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 261
    :cond_c2
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSuspendRangingRounds:Ljava/lang/Integer;

    if-eqz p0, :cond_cf

    .line 262
    const-string v1, "suspend_ranging_rounds"

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    :cond_cf
    return-object v0
.end method
