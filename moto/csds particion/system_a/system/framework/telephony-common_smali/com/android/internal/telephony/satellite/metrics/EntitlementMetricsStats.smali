.class public Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;
.super Ljava/lang/Object;
.source "EntitlementMetricsStats.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "EntitlementMetricsStats"

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;


# instance fields
.field private blacklist mEntitlementStatus:I

.field private blacklist mIsRetry:Z

.field private blacklist mResult:I

.field private blacklist mSubId:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist getCarrierId(I)I
    .registers 2

    .line 95
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result p0

    .line 96
    invoke-static {p0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 97
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result p0

    goto :goto_10

    :cond_f
    const/4 p0, -0x1

    :goto_10
    return p0
.end method

.method public static blacklist getOrCreateInstance()Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;
    .registers 1

    .line 49
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;

    if-nez v0, :cond_10

    .line 50
    const-string v0, "Create new EntitlementMetricsStats."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->logd(Ljava/lang/String;)V

    .line 51
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;

    invoke-direct {v0}, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;

    .line 53
    :cond_10
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;

    return-object v0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 101
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist reportEntitlementMetrics()V
    .registers 3

    .line 78
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;-><init>()V

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mSubId:I

    .line 80
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->getCarrierId(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->setCarrierId(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mResult:I

    .line 81
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->setResult(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mEntitlementStatus:I

    .line 82
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->setEntitlementStatus(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;

    move-result-object v0

    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mIsRetry:Z

    .line 83
    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->setIsRetry(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 84
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->setCount(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;

    move-result-object p0

    .line 85
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;

    move-result-object p0

    .line 86
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteEntitlementMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;)V

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reportEntitlementMetrics: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->logd(Ljava/lang/String;)V

    .line 89
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->getOrCreateInstance()Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;

    move-result-object p0

    .line 90
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteControllerStats;->reportCountOfEntitlementStatusQueryRequest()V

    return-void
.end method


# virtual methods
.method public blacklist reportError(IIZ)V
    .registers 4

    .line 69
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mSubId:I

    .line 70
    iput p2, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mResult:I

    .line 71
    iput-boolean p3, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mIsRetry:Z

    const/4 p1, 0x0

    .line 72
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mEntitlementStatus:I

    .line 73
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->reportEntitlementMetrics()V

    return-void
.end method

.method public blacklist reportSuccess(IIZ)V
    .registers 4

    .line 60
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mSubId:I

    const/16 p1, 0xc8

    .line 61
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mResult:I

    .line 62
    iput p2, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mEntitlementStatus:I

    .line 63
    iput-boolean p3, p0, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->mIsRetry:Z

    .line 64
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/metrics/EntitlementMetricsStats;->reportEntitlementMetrics()V

    return-void
.end method
