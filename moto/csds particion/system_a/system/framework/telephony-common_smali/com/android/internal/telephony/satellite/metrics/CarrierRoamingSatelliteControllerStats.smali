.class public Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;
.super Ljava/lang/Object;
.source "CarrierRoamingSatelliteControllerStats.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "CarrierRoamingSatelliteControllerStats"

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;


# instance fields
.field private blacklist mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    return-void
.end method

.method public static blacklist getOrCreateInstance()Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;
    .registers 1

    .line 44
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    if-nez v0, :cond_10

    .line 45
    const-string v0, "Create new CarrierRoamingSatelliteControllerStats."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->logd(Ljava/lang/String;)V

    .line 46
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    invoke-direct {v0}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    .line 48
    :cond_10
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    return-object v0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 84
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public blacklist reportConfigDataSource(I)V
    .registers 3

    .line 53
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;-><init>()V

    .line 55
    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->setConfigDataSource(I)Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    move-result-object p1

    .line 56
    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;

    move-result-object p1

    .line 53
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onCarrierRoamingSatelliteControllerStatsMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;)V

    return-void
.end method

.method public blacklist reportCountOfEntitlementStatusQueryRequest()V
    .registers 3

    .line 61
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;-><init>()V

    const/4 v1, 0x1

    .line 63
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->setCountOfEntitlementStatusQueryRequest(I)Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;

    move-result-object v0

    .line 61
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onCarrierRoamingSatelliteControllerStatsMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;)V

    return-void
.end method

.method public blacklist reportCountOfSatelliteConfigUpdateRequest()V
    .registers 3

    .line 69
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;-><init>()V

    const/4 v1, 0x1

    .line 71
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->setCountOfSatelliteConfigUpdateRequest(I)Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;

    move-result-object v0

    .line 69
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onCarrierRoamingSatelliteControllerStatsMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;)V

    return-void
.end method

.method public blacklist reportCountOfSatelliteNotificationDisplayed()V
    .registers 3

    .line 77
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;-><init>()V

    const/4 v1, 0x1

    .line 79
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->setCountOfSatelliteNotificationDisplayed(I)Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;

    move-result-object v0

    .line 77
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onCarrierRoamingSatelliteControllerStatsMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$CarrierRoamingSatelliteControllerStatsParams;)V

    return-void
.end method
