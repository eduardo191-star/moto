.class public Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;
.super Ljava/lang/Object;
.source "RangingTimingParams.java"


# instance fields
.field private final mHoppingEnabled:Z

.field private final mInitiationTimeMs:I

.field private final mRangingIntervalFast:I

.field private final mRangingIntervalInfrequent:I

.field private final mRangingIntervalNormal:I

.field private final mSlotDurationRstu:I

.field private final mSlotPerRangingRound:I


# direct methods
.method constructor <init>(IIIIIIZ)V
    .registers 8

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalNormal:I

    .line 39
    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalFast:I

    .line 40
    iput p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalInfrequent:I

    .line 41
    iput p4, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mSlotPerRangingRound:I

    .line 42
    iput p5, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mSlotDurationRstu:I

    .line 43
    iput p6, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mInitiationTimeMs:I

    .line 44
    iput-boolean p7, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mHoppingEnabled:Z

    return-void
.end method


# virtual methods
.method public getInitiationTimeMs()I
    .registers 1

    .line 68
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mInitiationTimeMs:I

    return p0
.end method

.method public getRangingInterval(I)I
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_16

    const/4 v0, 0x2

    if-eq p1, v0, :cond_13

    const/4 v0, 0x3

    if-ne p1, v0, :cond_c

    .line 83
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalFast:I

    return p0

    .line 85
    :cond_c
    const-string p0, "Argument updateRate is invalid."

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 81
    :cond_13
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalInfrequent:I

    return p0

    .line 79
    :cond_16
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalNormal:I

    return p0
.end method

.method public getRangingIntervalFast()I
    .registers 1

    .line 52
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalFast:I

    return p0
.end method

.method public getRangingIntervalInfrequent()I
    .registers 1

    .line 56
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalInfrequent:I

    return p0
.end method

.method public getRangingIntervalNormal()I
    .registers 1

    .line 48
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mRangingIntervalNormal:I

    return p0
.end method

.method public getSlotPerRangingRound()I
    .registers 1

    .line 60
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mSlotPerRangingRound:I

    return p0
.end method

.method public isHoppingEnabled()Z
    .registers 1

    .line 72
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTimingParams;->mHoppingEnabled:Z

    return p0
.end method
