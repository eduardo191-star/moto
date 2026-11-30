.class public Lcom/android/ranging/uwb/backend/internal/DtTagParameters;
.super Lcom/android/ranging/uwb/backend/internal/RangingParameters;
.source "DtTagParameters.java"


# instance fields
.field private final mRangingIntervalMs:I

.field private final mRangingRoundIndexes:[B

.field private final mSlotsPerRangingRound:I


# direct methods
.method public constructor <init>(I[BLcom/android/ranging/uwb/backend/internal/UwbComplexChannel;ILcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;II[B)V
    .registers 22

    .line 48
    sget-object v7, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;

    invoke-direct {v0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;-><init>()V

    .line 50
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->build()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object v9

    const/4 v11, 0x1

    const/4 v1, 0x7

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x1

    move-object v0, p0

    move v2, p1

    move-object v4, p2

    move-object/from16 v6, p3

    move/from16 v10, p4

    move-object/from16 v12, p5

    .line 41
    invoke-direct/range {v0 .. v12}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;-><init>(III[B[BLcom/android/ranging/uwb/backend/internal/UwbComplexChannel;Ljava/util/List;ILcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;IZLcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;)V

    move/from16 p1, p6

    .line 54
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->mRangingIntervalMs:I

    move/from16 p1, p7

    .line 55
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->mSlotsPerRangingRound:I

    move-object/from16 p1, p8

    .line 56
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->mRangingRoundIndexes:[B

    return-void
.end method


# virtual methods
.method public getRangingIntervalMs()I
    .registers 1

    .line 60
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->mRangingIntervalMs:I

    return p0
.end method

.method public getRangingRoundIndexes()[B
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->mRangingRoundIndexes:[B

    return-object p0
.end method

.method public getSlotsPerRangingRound()I
    .registers 1

    .line 64
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->mSlotsPerRangingRound:I

    return p0
.end method
