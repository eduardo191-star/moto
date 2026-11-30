.class public Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
.super Ljava/lang/Object;
.source "SatelliteStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCellularServiceState:I

.field private blacklist mCountOfTimerStarted:I

.field private blacklist mIsDisplaySosMessageSent:Z

.field private blacklist mIsImsRegistered:Z

.field private blacklist mIsMultiSim:Z

.field private blacklist mIsSatelliteAllowedInCurrentLocation:Z

.field private blacklist mRecommendingHandoverType:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCellularServiceState(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mCellularServiceState:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCountOfTimerStarted(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mCountOfTimerStarted:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsDisplaySosMessageSent(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsDisplaySosMessageSent:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsImsRegistered(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsImsRegistered:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsMultiSim(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsMultiSim:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSatelliteAllowedInCurrentLocation(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsSatelliteAllowedInCurrentLocation:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRecommendingHandoverType(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mRecommendingHandoverType:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 1195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1196
    iput-boolean v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsDisplaySosMessageSent:Z

    const/4 v1, -0x1

    .line 1197
    iput v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mCountOfTimerStarted:I

    .line 1198
    iput-boolean v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsImsRegistered:Z

    .line 1199
    iput v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mCellularServiceState:I

    .line 1200
    iput-boolean v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsMultiSim:Z

    .line 1201
    iput v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mRecommendingHandoverType:I

    .line 1202
    iput-boolean v0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsSatelliteAllowedInCurrentLocation:Z

    return-void
.end method


# virtual methods
.method public blacklist build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams;
    .registers 4

    .line 1275
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams;

    new-instance v1, Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-direct {v1}, Lcom/android/internal/telephony/metrics/SatelliteStats;-><init>()V

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams;-><init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams-IA;)V

    return-object v0
.end method

.method public blacklist setCellularServiceState(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
    .registers 2

    .line 1238
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mCellularServiceState:I

    return-object p0
.end method

.method public blacklist setCountOfTimerStarted(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
    .registers 2

    .line 1220
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mCountOfTimerStarted:I

    return-object p0
.end method

.method public blacklist setDisplaySosMessageSent(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
    .registers 2

    .line 1211
    iput-boolean p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsDisplaySosMessageSent:Z

    return-object p0
.end method

.method public blacklist setImsRegistered(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
    .registers 2

    .line 1229
    iput-boolean p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsImsRegistered:Z

    return-object p0
.end method

.method public blacklist setIsMultiSim(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
    .registers 2

    .line 1247
    iput-boolean p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsMultiSim:Z

    return-object p0
.end method

.method public blacklist setIsSatelliteAllowedInCurrentLocation(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
    .registers 2

    .line 1266
    iput-boolean p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mIsSatelliteAllowedInCurrentLocation:Z

    return-object p0
.end method

.method public blacklist setRecommendingHandoverType(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;
    .registers 2

    .line 1256
    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteSosMessageRecommenderParams$Builder;->mRecommendingHandoverType:I

    return-object p0
.end method
