.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
.super Ljava/lang/Object;
.source "FiraRangingReconfigureParams.java"


# instance fields
.field private mAction:Ljava/lang/Integer;

.field private mAddressList:[Landroid/uwb/UwbAddress;

.field private mBlockStrideLength:Ljava/lang/Integer;

.field private mRangeDataAoaAzimuthLower:Ljava/lang/Double;

.field private mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

.field private mRangeDataAoaElevationLower:Ljava/lang/Double;

.field private mRangeDataAoaElevationUpper:Ljava/lang/Double;

.field private mRangeDataNtfConfig:Ljava/lang/Integer;

.field private mRangeDataProximityFar:Ljava/lang/Integer;

.field private mRangeDataProximityNear:Ljava/lang/Integer;

.field private mSubSessionIdList:[I

.field private mSubSessionKeyList:[B

.field private mSuspendRangingRounds:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 349
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAction:Ljava/lang/Integer;

    .line 350
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    .line 351
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionIdList:[I

    .line 352
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionKeyList:[B

    .line 354
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mBlockStrideLength:Ljava/lang/Integer;

    .line 356
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 357
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    .line 358
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    .line 359
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    .line 360
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    .line 361
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    .line 362
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    .line 363
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSuspendRangingRounds:Ljava/lang/Integer;

    return-void
.end method

.method private checkAddressList()V
    .registers 8

    .line 447
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_b

    array-length v0, v0

    if-lez v0, :cond_b

    move v0, v2

    goto :goto_c

    :cond_b
    move v0, v1

    :goto_c
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 448
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    array-length v3, v0

    move v4, v1

    :goto_13
    const/4 v5, 0x2

    if-ge v4, v3, :cond_2a

    aget-object v6, v0, v4

    .line 449
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    invoke-virtual {v6}, Landroid/uwb/UwbAddress;->size()I

    move-result v6

    if-ne v6, v5, :cond_23

    move v5, v2

    goto :goto_24

    :cond_23
    move v5, v1

    :goto_24
    invoke-static {v5}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 453
    :cond_2a
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionIdList:[I

    if-eqz v0, :cond_37

    array-length v0, v0

    iget-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    array-length v3, v3

    if-ne v0, v3, :cond_35

    goto :goto_37

    :cond_35
    move v0, v1

    goto :goto_38

    :cond_37
    :goto_37
    move v0, v2

    :goto_38
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 456
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionKeyList:[B

    if-eqz v0, :cond_6d

    .line 457
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAction:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v5, :cond_56

    .line 458
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionKeyList:[B

    array-length v0, v0

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionIdList:[I

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x10

    if-ne v0, p0, :cond_52

    move v1, v2

    :cond_52
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 460
    :cond_56
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAction:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_6d

    .line 461
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionKeyList:[B

    array-length v0, v0

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionIdList:[I

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x20

    if-ne v0, p0, :cond_6a

    move v1, v2

    :cond_6a
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    :cond_6d
    return-void
.end method

.method private checkRangeDataNtfConfig()V
    .registers 5

    .line 468
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    if-nez v0, :cond_6

    goto/16 :goto_83

    .line 471
    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_49

    .line 472
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-nez v0, :cond_14

    move v0, v2

    goto :goto_15

    :cond_14
    move v0, v1

    :goto_15
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 473
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-nez v0, :cond_1e

    move v0, v2

    goto :goto_1f

    :cond_1e
    move v0, v1

    :goto_1f
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 474
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-nez v0, :cond_28

    move v0, v2

    goto :goto_29

    :cond_28
    move v0, v1

    :goto_29
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 475
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-nez v0, :cond_32

    move v0, v2

    goto :goto_33

    :cond_32
    move v0, v1

    :goto_33
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 476
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-nez v0, :cond_3c

    move v0, v2

    goto :goto_3d

    :cond_3c
    move v0, v1

    :goto_3d
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 477
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-nez p0, :cond_45

    move v1, v2

    :cond_45
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 478
    :cond_49
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_ca

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 479
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_5d

    goto/16 :goto_ca

    .line 486
    :cond_5d
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_a1

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 487
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x6

    if-ne v0, v3, :cond_70

    goto :goto_a1

    .line 494
    :cond_70
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x4

    if-eq v0, v3, :cond_84

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 495
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x7

    if-ne v0, v3, :cond_83

    goto :goto_84

    :cond_83
    :goto_83
    return-void

    .line 497
    :cond_84
    :goto_84
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-nez v0, :cond_9c

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-nez v0, :cond_9c

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-eqz v0, :cond_94

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-nez v0, :cond_9c

    :cond_94
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-eqz v0, :cond_9d

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-eqz p0, :cond_9d

    :cond_9c
    move v1, v2

    :cond_9d
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 488
    :cond_a1
    :goto_a1
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-nez v0, :cond_a7

    move v0, v2

    goto :goto_a8

    :cond_a7
    move v0, v1

    :goto_a8
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 489
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-nez v0, :cond_b1

    move v0, v2

    goto :goto_b2

    :cond_b1
    move v0, v1

    :goto_b2
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 490
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-eqz v0, :cond_bd

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-nez v0, :cond_c5

    :cond_bd
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-eqz v0, :cond_c6

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-eqz p0, :cond_c6

    :cond_c5
    move v1, v2

    :cond_c6
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 480
    :cond_ca
    :goto_ca
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-nez v0, :cond_d5

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-eqz v0, :cond_d3

    goto :goto_d5

    :cond_d3
    move v0, v1

    goto :goto_d6

    :cond_d5
    :goto_d5
    move v0, v2

    :goto_d6
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 482
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-nez v0, :cond_df

    move v0, v2

    goto :goto_e0

    :cond_df
    move v0, v1

    :goto_e0
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 483
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-nez v0, :cond_e9

    move v0, v2

    goto :goto_ea

    :cond_e9
    move v0, v1

    :goto_ea
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 484
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-nez v0, :cond_f3

    move v0, v2

    goto :goto_f4

    :cond_f3
    move v0, v1

    :goto_f4
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 485
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-nez p0, :cond_fc

    move v1, v2

    :cond_fc
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;
    .registers 19

    move-object/from16 v0, p0

    .line 507
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAction:Ljava/lang/Integer;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_30

    .line 508
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->checkAddressList()V

    .line 510
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mBlockStrideLength:Ljava/lang/Integer;

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-nez v1, :cond_2c

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-nez v1, :cond_2c

    move v2, v3

    :cond_2c
    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    goto :goto_57

    .line 520
    :cond_30
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->checkRangeDataNtfConfig()V

    .line 521
    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mBlockStrideLength:Ljava/lang/Integer;

    if-nez v1, :cond_53

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    if-nez v1, :cond_53

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    if-nez v1, :cond_53

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    if-nez v1, :cond_53

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    if-eqz v1, :cond_53

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    if-eqz v1, :cond_53

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    if-eqz v1, :cond_53

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    if-nez v1, :cond_54

    :cond_53
    move v2, v3

    :cond_54
    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 532
    :goto_57
    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    iget-object v4, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAction:Ljava/lang/Integer;

    iget-object v5, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    iget-object v6, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionIdList:[I

    iget-object v7, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionKeyList:[B

    iget-object v8, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mBlockStrideLength:Ljava/lang/Integer;

    iget-object v9, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    iget-object v10, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    iget-object v11, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    iget-object v12, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    iget-object v13, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    iget-object v14, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    iget-object v15, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    iget-object v0, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSuspendRangingRounds:Ljava/lang/Integer;

    const/16 v17, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v3 .. v17}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;-><init>(Ljava/lang/Integer;[Landroid/uwb/UwbAddress;[I[BLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$1;)V

    return-object v3
.end method

.method public setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 367
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAction:Ljava/lang/Integer;

    return-object p0
.end method

.method public setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 372
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mAddressList:[Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public setBlockStrideLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 388
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mBlockStrideLength:Ljava/lang/Integer;

    return-object p0
.end method

.method public setRangeDataAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 3

    .line 413
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 3

    .line 421
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 3

    .line 429
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 3

    .line 437
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 393
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    return-object p0
.end method

.method public setRangeDataProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 405
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    return-object p0
.end method

.method public setRangeDataProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 399
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    return-object p0
.end method

.method public setSubSessionIdList([I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 377
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionIdList:[I

    return-object p0
.end method

.method public setSubSessionKeyList([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 383
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSubSessionKeyList:[B

    return-object p0
.end method

.method public setSuspendRangingRounds(Ljava/lang/Integer;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;
    .registers 2

    .line 442
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->mSuspendRangingRounds:Ljava/lang/Integer;

    return-object p0
.end method
