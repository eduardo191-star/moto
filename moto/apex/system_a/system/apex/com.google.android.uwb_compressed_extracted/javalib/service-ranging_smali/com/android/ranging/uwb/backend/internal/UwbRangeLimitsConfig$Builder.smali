.class public Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;
.super Ljava/lang/Object;
.source "UwbRangeLimitsConfig.java"


# instance fields
.field private mRangeMaxNumberOfMeasurements:I

.field private mRangeMaxRangingRoundRetries:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->mRangeMaxNumberOfMeasurements:I

    .line 62
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->mRangeMaxRangingRoundRetries:I

    return-void
.end method


# virtual methods
.method public build()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;
    .registers 4

    .line 75
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->mRangeMaxNumberOfMeasurements:I

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->mRangeMaxRangingRoundRetries:I

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;-><init>(IILcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig-IA;)V

    return-object v0
.end method

.method public setRangeMaxNumberOfMeasurements(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;
    .registers 2

    .line 65
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig$Builder;->mRangeMaxNumberOfMeasurements:I

    return-object p0
.end method
