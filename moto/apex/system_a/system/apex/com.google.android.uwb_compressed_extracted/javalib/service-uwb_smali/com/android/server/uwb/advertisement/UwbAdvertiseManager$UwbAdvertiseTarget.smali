.class public Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;
.super Ljava/lang/Object;
.source "UwbAdvertiseManager.java"


# instance fields
.field private mIsVarianceCalculated:Z

.field private mLastMeasuredTime:J

.field private final mMacAddress:J

.field private final mRecentAoaAzimuth:Ljava/util/ArrayList;

.field private final mRecentAoaElevation:Ljava/util/ArrayList;

.field private mVarianceOfAzimuth:D

.field private mVarianceOfElevation:D

.field final synthetic this$0:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;


# direct methods
.method public static synthetic $r8$lambda$qsZBWBhfUTRvA_mSDYy0lCxuNZY(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;Ljava/lang/Double;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->lambda$isWithinCriterionAngle$1(Ljava/lang/Double;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vzBKf9hHvP5OnTjYPF1OozruZpE(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;Ljava/lang/Double;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->lambda$isWithinCriterionAngle$0(Ljava/lang/Double;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcalculateAoaVariance(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->calculateAoaVariance(Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetLastUpdatedTime(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)J
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->getLastUpdatedTime()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mgetVarianceOfAzimuth(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)D
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->getVarianceOfAzimuth()D

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mgetVarianceOfElevation(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)D
    .registers 3

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->getVarianceOfElevation()D

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$misWithinCriterionAngle(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->isWithinCriterionAngle()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateLastMeasuredTime(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->updateLastMeasuredTime(J)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;J)V
    .registers 4

    .line 176
    iput-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->this$0:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 169
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    .line 170
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaElevation:Ljava/util/ArrayList;

    .line 177
    iput-wide p2, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mMacAddress:J

    const/4 p1, 0x0

    .line 178
    iput-boolean p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mIsVarianceCalculated:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;JLcom/android/server/uwb/advertisement/UwbAdvertiseManager-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;-><init>(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;J)V

    return-void
.end method

.method private calculateAoaVariance(Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V
    .registers 6

    .line 182
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaAzimuth()F

    move-result v0

    float-to-double v0, v0

    .line 183
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getAoaElevation()F

    move-result p1

    float-to-double v2, p1

    .line 185
    iget-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 186
    iget-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaElevation:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    iget-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->this$0:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-static {p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;)Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/DeviceConfigFacade;->getAdvertiseArraySizeToCheck()I

    move-result p1

    .line 189
    iget-object v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->this$0:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-static {v0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;)Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->getAdvertiseArrayStartIndexToCalVariance()I

    move-result v0

    .line 190
    iget-object v1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->this$0:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-static {v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;)Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/DeviceConfigFacade;->getAdvertiseArrayEndIndexToCalVariance()I

    move-result v1

    .line 192
    iget-object v2, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    if-le v2, p1, :cond_4d

    .line 193
    iget-object v2, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 194
    iget-object v2, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaElevation:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 197
    :cond_4d
    iget-object v2, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v2, p1, :cond_93

    .line 198
    iget-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    .line 200
    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    .line 201
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v2, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda0;-><init>()V

    .line 202
    invoke-interface {p1, v2}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    .line 203
    invoke-interface {p1}, Ljava/util/stream/DoubleStream;->toArray()[D

    move-result-object p1

    .line 204
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->getVariance([D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mVarianceOfAzimuth:D

    .line 205
    iget-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaElevation:Ljava/util/ArrayList;

    .line 207
    invoke-virtual {p1, v0, v1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object p1

    .line 208
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda0;-><init>()V

    .line 209
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    .line 210
    invoke-interface {p1}, Ljava/util/stream/DoubleStream;->toArray()[D

    move-result-object p1

    .line 211
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->getVariance([D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mVarianceOfElevation:D

    const/4 p1, 0x1

    .line 212
    iput-boolean p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mIsVarianceCalculated:Z

    return-void

    .line 214
    :cond_93
    iput-boolean v3, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mIsVarianceCalculated:Z

    return-void
.end method

.method private getAverage([D)D
    .registers 6

    const-wide/16 v0, 0x0

    const/4 p0, 0x0

    .line 265
    :goto_3
    array-length v2, p1

    if-ge p0, v2, :cond_c

    aget-wide v2, p1, p0

    add-double/2addr v0, v2

    add-int/lit8 p0, p0, 0x1

    goto :goto_3

    .line 267
    :cond_c
    array-length p0, p1

    int-to-double p0, p0

    div-double/2addr v0, p0

    return-wide v0
.end method

.method private getLastUpdatedTime()J
    .registers 3

    .line 254
    iget-wide v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mLastMeasuredTime:J

    return-wide v0
.end method

.method private getVariance([D)D
    .registers 10

    .line 271
    array-length v0, p1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_7

    const-wide/high16 p0, 0x7ff8000000000000L    # Double.NaN

    return-wide p0

    .line 275
    :cond_7
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->getAverage([D)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const/4 p0, 0x0

    .line 277
    :goto_e
    array-length v4, p1

    if-ge p0, v4, :cond_1e

    .line 278
    aget-wide v4, p1, p0

    sub-double/2addr v4, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    add-double/2addr v2, v4

    add-int/lit8 p0, p0, 0x1

    goto :goto_e

    .line 280
    :cond_1e
    array-length p0, p1

    int-to-double p0, p0

    div-double/2addr v2, p0

    return-wide v2
.end method

.method private getVarianceOfAzimuth()D
    .registers 3

    .line 246
    iget-wide v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mVarianceOfAzimuth:D

    return-wide v0
.end method

.method private getVarianceOfElevation()D
    .registers 3

    .line 250
    iget-wide v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mVarianceOfElevation:D

    return-wide v0
.end method

.method private isWithinCriterionAngle()Z
    .registers 3

    .line 226
    iget-object v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)V

    .line 227
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 228
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    .line 229
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 p0, 0x0

    return p0

    .line 232
    :cond_1b
    iget-object v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaElevation:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)V

    .line 233
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 234
    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    .line 235
    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private isWithinCriterionAngle(D)Z
    .registers 5

    .line 219
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->this$0:Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-static {p0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;)Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getAdvertiseAoaCriteriaAngle()I

    move-result p0

    int-to-double v0, p0

    cmpg-double p0, p1, v0

    if-gtz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$isWithinCriterionAngle$0(Ljava/lang/Double;)Z
    .registers 4

    .line 227
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->isWithinCriterionAngle(D)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private synthetic lambda$isWithinCriterionAngle$1(Ljava/lang/Double;)Z
    .registers 4

    .line 233
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->isWithinCriterionAngle(D)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private updateLastMeasuredTime(J)V
    .registers 3

    .line 242
    iput-wide p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mLastMeasuredTime:J

    return-void
.end method


# virtual methods
.method public isVarianceCalculated()Z
    .registers 1

    .line 259
    iget-boolean p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mIsVarianceCalculated:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " mMacAddress : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mMacAddress:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mVarOfAzimuth : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mVarianceOfAzimuth:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", mVarOfElevation : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mVarianceOfElevation:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", mRecentAoaAzimuth : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaAzimuth:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRecentAoaElevation : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->mRecentAoaElevation:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
