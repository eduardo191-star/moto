.class public Lcom/android/ranging/uwb/backend/internal/RangingParameters;
.super Ljava/lang/Object;
.source "RangingParameters.java"


# instance fields
.field private final mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

.field private final mIsAoaDisabled:Z

.field private final mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

.field private final mRangeLimitsConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

.field private final mRangingUpdateRate:I

.field private final mSessionId:I

.field private final mSessionKeyInfo:[B

.field private final mSlotDuration:I

.field private final mSubSessionId:I

.field private final mSubSessionKeyInfo:[B

.field private final mUwbConfigId:I

.field private final mUwbRangeDataNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;


# direct methods
.method public constructor <init>(III[B[BLcom/android/ranging/uwb/backend/internal/UwbComplexChannel;Ljava/util/List;ILcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;IZLcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;)V
    .registers 13

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mUwbConfigId:I

    .line 60
    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSessionId:I

    .line 61
    iput p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSubSessionId:I

    .line 62
    iput-object p4, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSessionKeyInfo:[B

    .line 63
    iput-object p5, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSubSessionKeyInfo:[B

    .line 64
    iput-object p6, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    .line 65
    invoke-static {p7}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object p1

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 66
    iput p8, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mRangingUpdateRate:I

    .line 67
    iput-object p9, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mUwbRangeDataNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    .line 68
    iput p10, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSlotDuration:I

    .line 69
    iput-boolean p11, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mIsAoaDisabled:Z

    .line 70
    iput-object p12, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mRangeLimitsConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    return-void
.end method


# virtual methods
.method public getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;
    .registers 1

    .line 95
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    return-object p0
.end method

.method public getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;
    .registers 1

    .line 99
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mPeerAddresses:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    return-object p0
.end method

.method public getRangingUpdateRate()I
    .registers 1

    .line 103
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mRangingUpdateRate:I

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 74
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSessionId:I

    return p0
.end method

.method public getSessionKeyInfo()[B
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSessionKeyInfo:[B

    return-object p0
.end method

.method public getSlotDuration()I
    .registers 1

    .line 112
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSlotDuration:I

    return p0
.end method

.method public getSubSessionId()I
    .registers 1

    .line 78
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSubSessionId:I

    return p0
.end method

.method public getSubSessionKeyInfo()[B
    .registers 1

    .line 91
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mSubSessionKeyInfo:[B

    return-object p0
.end method

.method public getUwbConfigId()I
    .registers 1

    .line 83
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mUwbConfigId:I

    return p0
.end method

.method public getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;
    .registers 1

    .line 107
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mUwbRangeDataNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    return-object p0
.end method

.method public getUwbRangeLimitsConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;
    .registers 1

    .line 121
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mRangeLimitsConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    return-object p0
.end method

.method public isAoaDisabled()Z
    .registers 1

    .line 116
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->mIsAoaDisabled:Z

    return p0
.end method
