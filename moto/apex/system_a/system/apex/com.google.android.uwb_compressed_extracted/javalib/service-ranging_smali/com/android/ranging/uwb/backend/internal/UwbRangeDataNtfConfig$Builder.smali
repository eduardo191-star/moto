.class public Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;
.super Ljava/lang/Object;
.source "UwbRangeDataNtfConfig.java"


# instance fields
.field private mNtfProximityFar:I

.field private mNtfProximityNear:I

.field private mRangeDataConfigType:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 63
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mRangeDataConfigType:I

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mNtfProximityNear:I

    const/16 v0, 0x4e20

    .line 65
    iput v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mNtfProximityFar:I

    return-void
.end method


# virtual methods
.method public build()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;
    .registers 5

    .line 83
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mRangeDataConfigType:I

    iget v2, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mNtfProximityNear:I

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mNtfProximityFar:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;-><init>(IIILcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig-IA;)V

    return-object v0
.end method

.method public setNtfProximityFar(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;
    .registers 2

    .line 78
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mNtfProximityFar:I

    return-object p0
.end method

.method public setNtfProximityNear(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;
    .registers 2

    .line 73
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mNtfProximityNear:I

    return-object p0
.end method

.method public setRangeDataConfigType(I)Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;
    .registers 2

    .line 68
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->mRangeDataConfigType:I

    return-object p0
.end method
