.class public Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;
.super Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;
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
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 91
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAction:Ljava/lang/Integer;

    .line 92
    iput-object p2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

    .line 93
    iput-object p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionIdList:[I

    .line 94
    iput-object p4, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionKeyList:[B

    .line 95
    iput-object p5, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mBlockStrideLength:Ljava/lang/Integer;

    .line 96
    iput-object p6, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 97
    iput-object p7, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    .line 98
    iput-object p8, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    .line 99
    iput-object p9, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    .line 100
    iput-object p10, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    .line 101
    iput-object p11, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    .line 102
    iput-object p12, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    .line 103
    iput-object p13, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSuspendRangingRounds:Ljava/lang/Integer;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/Integer;[Landroid/uwb/UwbAddress;[I[BLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams$1;)V
    .registers 15

    .line 36
    invoke-direct/range {p0 .. p13}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;-><init>(Ljava/lang/Integer;[Landroid/uwb/UwbAddress;[I[BLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;)V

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


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 12

    .line 205
    invoke-super {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 206
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAction:Ljava/lang/Integer;

    if-eqz v1, :cond_5a

    .line 207
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAction:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "action"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 210
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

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
    invoke-static {v7}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v9

    aput-wide v9, v2, v6

    add-int/lit8 v5, v5, 0x1

    move v6, v8

    goto :goto_21

    .line 216
    :cond_31
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mAddressList:[Landroid/uwb/UwbAddress;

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
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionKeyList:[B

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "sub_session_key_list"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 222
    const-string v1, "sub_session_id_list"

    iget-object v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSubSessionIdList:[I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 225
    :cond_5a
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mBlockStrideLength:Ljava/lang/Integer;

    if-eqz v1, :cond_67

    .line 226
    const-string v2, "update_block_stride_length"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 229
    :cond_67
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataNtfConfig:Ljava/lang/Integer;

    if-eqz v1, :cond_74

    .line 230
    const-string v2, "update_range_data_ntf_config"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 233
    :cond_74
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-eqz v1, :cond_81

    .line 234
    const-string v2, "update_range_data_proximity_near"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 237
    :cond_81
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-eqz v1, :cond_8e

    .line 238
    const-string v2, "update_range_data_proximity_far"

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 241
    :cond_8e
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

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
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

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
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationLower:Ljava/lang/Double;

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
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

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
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->mSuspendRangingRounds:Ljava/lang/Integer;

    if-eqz p0, :cond_cf

    .line 262
    const-string v1, "suspend_ranging_rounds"

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    :cond_cf
    return-object v0
.end method
