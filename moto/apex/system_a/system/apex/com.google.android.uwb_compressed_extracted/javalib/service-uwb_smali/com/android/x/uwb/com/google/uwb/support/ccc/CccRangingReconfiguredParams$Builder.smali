.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
.super Ljava/lang/Object;
.source "CccRangingReconfiguredParams.java"


# instance fields
.field private mRangeDataAoaAzimuthLower:Ljava/lang/Double;

.field private mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

.field private mRangeDataAoaElevationLower:Ljava/lang/Double;

.field private mRangeDataAoaElevationUpper:Ljava/lang/Double;

.field private mRangeDataNtfConfig:Ljava/lang/Integer;

.field private mRangeDataProximityFar:Ljava/lang/Integer;

.field private mRangeDataProximityNear:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 180
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    .line 181
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    .line 182
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    .line 183
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    .line 184
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    .line 185
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    .line 186
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;
    .registers 9

    .line 238
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    iget-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    iget-object v6, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    iget-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    invoke-direct/range {v0 .. v7}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)V

    return-object v0
.end method

.method public setRangeDataAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
    .registers 3

    .line 209
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaAzimuthLower:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
    .registers 3

    .line 217
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaAzimuthUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
    .registers 3

    .line 225
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaElevationLower:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
    .registers 3

    .line 233
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataAoaElevationUpper:Ljava/lang/Double;

    return-object p0
.end method

.method public setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
    .registers 2

    .line 189
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataNtfConfig:Ljava/lang/Integer;

    return-object p0
.end method

.method public setRangeDataProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
    .registers 2

    .line 201
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataProximityFar:Ljava/lang/Integer;

    return-object p0
.end method

.method public setRangeDataProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;
    .registers 2

    .line 195
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams$Builder;->mRangeDataProximityNear:Ljava/lang/Integer;

    return-object p0
.end method
