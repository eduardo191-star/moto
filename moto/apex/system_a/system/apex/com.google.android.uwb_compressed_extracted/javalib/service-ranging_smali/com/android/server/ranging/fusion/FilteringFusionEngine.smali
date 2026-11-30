.class public Lcom/android/server/ranging/fusion/FilteringFusionEngine;
.super Lcom/android/server/ranging/fusion/FusionEngine;
.source "FilteringFusionEngine.java"


# instance fields
.field private final mFilters:Ljava/util/EnumMap;

.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mUseAoa:Z


# direct methods
.method public static synthetic $r8$lambda$EzT3AvtXX8ypnmzbXSyGed1dzWU(Landroid/ranging/RangingData$Builder;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Landroid/ranging/RangingMeasurement;)V
    .registers 6

    .line 168
    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    iget p1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    float-to-double v1, p1

    .line 170
    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object p1

    .line 171
    invoke-virtual {p2}, Landroid/ranging/RangingMeasurement;->getConfidence()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/ranging/RangingMeasurement$Builder;->setConfidence(I)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object p1

    .line 172
    invoke-virtual {p1}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object p1

    .line 168
    invoke-virtual {p0, p1}, Landroid/ranging/RangingData$Builder;->setAzimuth(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    return-void
.end method

.method public static synthetic $r8$lambda$hXkV_t45OIUAusC6OXHQv6e_yTE(Landroid/ranging/RangingData$Builder;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Landroid/ranging/RangingMeasurement;)V
    .registers 6

    .line 174
    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    iget p1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    float-to-double v1, p1

    .line 176
    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object p1

    .line 177
    invoke-virtual {p2}, Landroid/ranging/RangingMeasurement;->getConfidence()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/ranging/RangingMeasurement$Builder;->setConfidence(I)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object p1

    .line 178
    invoke-virtual {p1}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object p1

    .line 174
    invoke-virtual {p0, p1}, Landroid/ranging/RangingData$Builder;->setElevation(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;ZLcom/android/server/ranging/RangingInjector;)V
    .registers 4

    .line 79
    invoke-direct {p0, p1}, Lcom/android/server/ranging/fusion/FusionEngine;-><init>(Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;)V

    .line 80
    iput-object p3, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 81
    new-instance p1, Ljava/util/EnumMap;

    const-class p3, Lcom/android/server/ranging/RangingTechnology;

    invoke-direct {p1, p3}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object p1, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    .line 82
    iput-boolean p2, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mUseAoa:Z

    return-void
.end method


# virtual methods
.method public addDataSource(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 3

    .line 196
    iget-object v0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    invoke-virtual {v0, p1}, Ljava/util/EnumMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 197
    iget-object v0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->createFilter(Lcom/android/server/ranging/RangingTechnology;)Lcom/android/uwb/fusion/UwbFilterEngine;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    return-void
.end method

.method public createFilter(Lcom/android/server/ranging/RangingTechnology;)Lcom/android/uwb/fusion/UwbFilterEngine;
    .registers 10

    .line 92
    new-instance v0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    invoke-direct {v0}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;-><init>()V

    new-instance v1, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;

    new-instance v2, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;

    const/4 v3, 0x5

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct {v2, v3, v4}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;-><init>(IF)V

    new-instance v5, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;

    invoke-direct {v5, v3, v4}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;-><init>(IF)V

    new-instance v3, Lcom/android/uwb/fusion/filtering/MedAvgFilter;

    const/4 v4, 0x3

    const/4 v6, 0x0

    invoke-direct {v3, v4, v6}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;-><init>(IF)V

    invoke-direct {v1, v2, v5, v3}, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;-><init>(Lcom/android/uwb/fusion/filtering/IFilter;Lcom/android/uwb/fusion/filtering/IFilter;Lcom/android/uwb/fusion/filtering/IFilter;)V

    .line 93
    invoke-virtual {v0, v1}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->setFilter(Lcom/android/uwb/fusion/filtering/IPositionFilter;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    move-result-object v0

    .line 105
    iget-boolean v1, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mUseAoa:Z

    if-eqz v1, :cond_67

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    if-ne p1, v1, :cond_67

    .line 106
    new-instance p1, Lcom/android/uwb/fusion/pose/RotationPoseSource;

    iget-object p0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 107
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getContext()Landroid/content/Context;

    move-result-object p0

    const/16 v1, 0x64

    invoke-direct {p1, p0, v1}, Lcom/android/uwb/fusion/pose/RotationPoseSource;-><init>(Landroid/content/Context;I)V

    .line 106
    invoke-virtual {v0, p1}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->setPoseSource(Lcom/android/uwb/fusion/pose/PoseSourceBase;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 109
    new-instance p0, Lcom/android/uwb/fusion/primers/AoaPrimer;

    invoke-direct {p0}, Lcom/android/uwb/fusion/primers/AoaPrimer;-><init>()V

    invoke-virtual {v0, p0}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 110
    new-instance p0, Lcom/android/uwb/fusion/primers/FovPrimer;

    invoke-static {}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->-$$Nest$sfgetPRIMER_FOV_RADS()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/uwb/fusion/primers/FovPrimer;-><init>(F)V

    invoke-virtual {v0, p0}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 111
    new-instance v1, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;

    invoke-static {}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->-$$Nest$sfgetFRONT_AZIMUTH_RADS_PER_SEC()F

    move-result v2

    invoke-static {}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->-$$Nest$sfgetBACK_AZIMUTH_RADS_PER_SEC()F

    move-result v3

    invoke-static {}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$FilterConfig;->-$$Nest$sfgetMIRROR_SCORE_STD_RADS()F

    move-result v6

    const v7, 0x3da3d70a    # 0.08f

    const/4 v4, 0x5

    const/4 v5, 0x1

    invoke-direct/range {v1 .. v7}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;-><init>(FFIZFF)V

    invoke-virtual {v0, v1}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 118
    :cond_67
    invoke-virtual {v0}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->build()Lcom/android/uwb/fusion/UwbFilterEngine;

    move-result-object p0

    return-object p0
.end method

.method public feed(Landroid/ranging/RangingData;)V
    .registers 9

    .line 136
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getAzimuth()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 137
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getElevation()Landroid/ranging/RangingMeasurement;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    .line 139
    new-instance v2, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda0;-><init>()V

    .line 140
    invoke-virtual {v0, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    new-instance v4, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda0;-><init>()V

    .line 141
    invoke-virtual {v1, v4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->floatValue()F

    move-result v3

    .line 142
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object v4

    invoke-virtual {v4}, Landroid/ranging/RangingMeasurement;->getMeasurement()D

    move-result-wide v4

    double-to-float v4, v4

    .line 139
    invoke-static {v2, v3, v4}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v2

    .line 144
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    .line 145
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v4

    const/4 v5, 0x1

    .line 143
    invoke-virtual {v2, v3, v4, v5}, Lcom/android/uwb/fusion/math/SphericalVector;->toAnnotated(ZZZ)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object v2

    .line 149
    iget-object v3, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    sget-object v4, Lcom/android/server/ranging/RangingTechnology;->TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 150
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getRangingTechnology()I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 149
    invoke-virtual {v3, v4}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/uwb/fusion/UwbFilterEngine;

    .line 151
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getTimestampMillis()J

    move-result-wide v4

    invoke-virtual {v3, v2, v4, v5}, Lcom/android/uwb/fusion/UwbFilterEngine;->add(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;J)V

    .line 152
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getTimestampMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/android/uwb/fusion/UwbFilterEngine;->compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object v2

    if-nez v2, :cond_7a

    return-void

    .line 157
    :cond_7a
    new-instance v3, Landroid/ranging/RangingData$Builder;

    invoke-direct {v3}, Landroid/ranging/RangingData$Builder;-><init>()V

    .line 158
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getRangingTechnology()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/ranging/RangingData$Builder;->setRangingTechnology(I)Landroid/ranging/RangingData$Builder;

    move-result-object v3

    .line 159
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getTimestampMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Landroid/ranging/RangingData$Builder;->setTimestampMillis(J)Landroid/ranging/RangingData$Builder;

    move-result-object v3

    new-instance v4, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v4}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    iget v5, v2, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    float-to-double v5, v5

    .line 162
    invoke-virtual {v4, v5, v6}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v4

    .line 163
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object v5

    invoke-virtual {v5}, Landroid/ranging/RangingMeasurement;->getConfidence()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/ranging/RangingMeasurement$Builder;->setConfidence(I)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v4

    .line 164
    invoke-virtual {v4}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v4

    .line 160
    invoke-virtual {v3, v4}, Landroid/ranging/RangingData$Builder;->setDistance(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    move-result-object v3

    .line 167
    iget-boolean v4, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mUseAoa:Z

    if-eqz v4, :cond_cf

    invoke-virtual {p1}, Landroid/ranging/RangingData;->getRangingTechnology()I

    move-result v4

    sget-object v5, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v5}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result v5

    if-ne v4, v5, :cond_cf

    .line 168
    new-instance v4, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3, v2}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda1;-><init>(Landroid/ranging/RangingData$Builder;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)V

    invoke-virtual {v0, v4}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 174
    new-instance v0, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda2;

    invoke-direct {v0, v3, v2}, Lcom/android/server/ranging/fusion/FilteringFusionEngine$$ExternalSyntheticLambda2;-><init>(Landroid/ranging/RangingData$Builder;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)V

    invoke-virtual {v1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 182
    :cond_cf
    invoke-virtual {p1}, Landroid/ranging/RangingData;->hasRssi()Z

    move-result v0

    if-eqz v0, :cond_dc

    .line 183
    invoke-virtual {p1}, Landroid/ranging/RangingData;->getRssi()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/ranging/RangingData$Builder;->setRssi(I)Landroid/ranging/RangingData$Builder;

    .line 186
    :cond_dc
    invoke-virtual {v3}, Landroid/ranging/RangingData$Builder;->build()Landroid/ranging/RangingData;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/android/server/ranging/fusion/FusionEngine;->feed(Landroid/ranging/RangingData;)V

    return-void
.end method

.method public getDataSources()Ljava/util/Set;
    .registers 1

    .line 191
    iget-object p0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    invoke-virtual {p0}, Ljava/util/EnumMap;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public removeDataSource(Lcom/android/server/ranging/RangingTechnology;)V
    .registers 2

    .line 203
    iget-object p0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    invoke-virtual {p0, p1}, Ljava/util/EnumMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/uwb/fusion/UwbFilterEngine;

    if-eqz p0, :cond_d

    .line 205
    invoke-virtual {p0}, Lcom/android/uwb/fusion/UwbFilterEngine;->close()V

    :cond_d
    return-void
.end method

.method public start(Lcom/android/server/ranging/fusion/FusionEngine$Callback;)V
    .registers 2

    .line 123
    invoke-super {p0, p1}, Lcom/android/server/ranging/fusion/FusionEngine;->start(Lcom/android/server/ranging/fusion/FusionEngine$Callback;)V

    return-void
.end method

.method public stop()V
    .registers 3

    .line 128
    iget-object v0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    invoke-virtual {v0}, Ljava/util/EnumMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/uwb/fusion/UwbFilterEngine;

    .line 129
    invoke-virtual {v1}, Lcom/android/uwb/fusion/UwbFilterEngine;->close()V

    goto :goto_a

    .line 131
    :cond_1a
    iget-object p0, p0, Lcom/android/server/ranging/fusion/FilteringFusionEngine;->mFilters:Ljava/util/EnumMap;

    invoke-virtual {p0}, Ljava/util/EnumMap;->clear()V

    return-void
.end method
