.class public Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;
.super Ljava/lang/Object;
.source "ControllerMetricsStats.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "ControllerMetricsStats"

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;


# instance fields
.field private blacklist mBatteryChargedStartTimeSec:I

.field private blacklist mBatteryLevelWhenServiceOn:I

.field private final blacklist mBatteryStatusReceiver:Landroid/content/BroadcastReceiver;

.field private final blacklist mContext:Landroid/content/Context;

.field private blacklist mIsBatteryCharged:Ljava/lang/Boolean;

.field private blacklist mIsSatelliteModemOn:Z

.field private blacklist mSatelliteOnTimeMillis:J

.field private blacklist mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

.field private blacklist mTotalBatteryChargeTimeSec:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$mupdateSatelliteBatteryChargeTime(Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->updateSatelliteBatteryChargeTime(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smlogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mIsBatteryCharged:Ljava/lang/Boolean;

    .line 375
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats$1;-><init>(Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;)V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryStatusReceiver:Landroid/content/BroadcastReceiver;

    .line 97
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mContext:Landroid/content/Context;

    .line 98
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/metrics/SatelliteStats;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/metrics/SatelliteStats;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mIsBatteryCharged:Ljava/lang/Boolean;

    .line 375
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats$1;-><init>(Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;)V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryStatusReceiver:Landroid/content/BroadcastReceiver;

    .line 111
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mContext:Landroid/content/Context;

    .line 112
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    return-void
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;
    .registers 1

    .line 56
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    if-nez v0, :cond_9

    .line 57
    const-string v0, "ControllerMetricsStats was not yet initialized."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->loge(Ljava/lang/String;)V

    .line 59
    :cond_9
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    return-object v0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 0
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 409
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;)Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;
    .registers 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 69
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    if-nez v0, :cond_b

    .line 70
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    .line 72
    :cond_b
    sget-object p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    return-object p0
.end method

.method public static blacklist make(Landroid/content/Context;Lcom/android/internal/telephony/metrics/SatelliteStats;)Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;
    .registers 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/android/internal/telephony/metrics/SatelliteStats;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 85
    sget-object v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    if-nez v0, :cond_b

    .line 86
    new-instance v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    invoke-direct {v0, p0, p1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/metrics/SatelliteStats;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    .line 88
    :cond_b
    sget-object p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->sInstance:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    return-object p0
.end method

.method private blacklist updateSatelliteBatteryChargeTime(Z)V
    .registers 6

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSatelliteBatteryChargeTime("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 331
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mIsBatteryCharged:Ljava/lang/Boolean;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq p1, v0, :cond_47

    .line 332
    :cond_23
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mIsBatteryCharged:Ljava/lang/Boolean;

    const-wide/16 v0, 0x3e8

    if-eqz p1, :cond_36

    .line 336
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->getCurrentTime()J

    move-result-wide v2

    div-long/2addr v2, v0

    long-to-int p1, v2

    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryChargedStartTimeSec:I

    goto :goto_47

    .line 339
    :cond_36
    iget p1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mTotalBatteryChargeTimeSec:I

    .line 340
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->getCurrentTime()J

    move-result-wide v2

    div-long/2addr v2, v0

    long-to-int v0, v2

    iget v1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryChargedStartTimeSec:I

    sub-int/2addr v0, v1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mTotalBatteryChargeTimeSec:I

    const/4 p1, 0x0

    .line 342
    iput p1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryChargedStartTimeSec:I

    :cond_47
    :goto_47
    return-void
.end method


# virtual methods
.method public blacklist captureTotalBatteryChargeTimeSec()I
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 280
    iget v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mTotalBatteryChargeTimeSec:I

    const/4 v1, 0x0

    .line 281
    iput v1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mTotalBatteryChargeTimeSec:I

    return v0
.end method

.method public blacklist captureTotalBatteryConsumptionPercent(Landroid/content/Context;)I
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    const/4 v0, 0x0

    .line 364
    :try_start_1
    const-class v1, Landroid/os/BatteryManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/BatteryManager;

    const/4 v1, 0x4

    .line 366
    invoke-virtual {p1, v1}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result p1

    .line 367
    iget p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryLevelWhenServiceOn:I

    sub-int/2addr p0, p1

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0
    :try_end_15
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_15} :catch_16

    return p0

    .line 369
    :catch_16
    const-string p0, "BatteryManager is null"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->loge(Ljava/lang/String;)V

    return v0
.end method

.method public blacklist captureTotalServiceUpTimeSec()I
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 272
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->getCurrentTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteOnTimeMillis:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    .line 273
    iput-wide v2, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteOnTimeMillis:J

    const-wide/16 v2, 0x3e8

    .line 274
    div-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method public blacklist getCurrentTime()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 399
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist isSatelliteModemOn()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 394
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mIsSatelliteModemOn:Z

    return p0
.end method

.method public blacklist onSatelliteDisabled()V
    .registers 5

    .line 305
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->isSatelliteModemOn()Z

    move-result v0

    if-eqz v0, :cond_51

    const/4 v0, 0x0

    .line 306
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mIsSatelliteModemOn:Z

    .line 308
    const-string v0, "unregister BatteryStatusReceiver"

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 309
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryStatusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 311
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->captureTotalServiceUpTimeSec()I

    move-result v0

    .line 312
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->captureTotalBatteryConsumptionPercent(Landroid/content/Context;)I

    move-result v1

    .line 313
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->captureTotalBatteryChargeTimeSec()I

    move-result v2

    .line 316
    new-instance v3, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {v3}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    .line 318
    invoke-virtual {v3, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setTotalServiceUptimeSec(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object v0

    .line 319
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setTotalBatteryConsumptionPercent(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object v0

    .line 320
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setTotalBatteryChargedTimeSec(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object v0

    .line 321
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object v0

    .line 322
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSatelliteDisabled(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 323
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    :cond_51
    return-void
.end method

.method public blacklist onSatelliteEnabled()V
    .registers 3

    .line 287
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->isSatelliteModemOn()Z

    move-result v0

    if-nez v0, :cond_25

    const/4 v0, 0x1

    .line 288
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mIsSatelliteModemOn:Z

    .line 290
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->startCaptureBatteryLevel()V

    .line 293
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->getCurrentTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteOnTimeMillis:J

    .line 296
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 298
    const-string v1, "register BatteryStatusReceiver"

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 299
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryStatusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, p0, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_25
    return-void
.end method

.method public blacklist reportAllowedSatelliteAccessCount(Z)V
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_d

    .line 246
    new-instance p1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    .line 247
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfAllowedSatelliteAccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object p1

    goto :goto_16

    .line 249
    :cond_d
    new-instance p1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    .line 250
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDisallowedSatelliteAccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object p1

    .line 252
    :goto_16
    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reportAllowedSatelliteAccessCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 254
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportDeprovisionCount(I)V
    .registers 4
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    if-nez p1, :cond_11

    .line 227
    new-instance p1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    .line 228
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDeprovisionSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object p1

    .line 229
    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    goto :goto_1e

    .line 231
    :cond_11
    new-instance p1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    .line 232
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDeprovisionFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    .line 235
    :goto_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reportDeprovisionCount(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 236
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportFailedSatelliteAccessCheckCount()V
    .registers 4

    .line 262
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    const/4 v1, 0x1

    .line 264
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfSatelliteAccessCheckFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object v0

    .line 265
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reportFailedSatelliteAccessCheckCount:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 266
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportIncomingDatagramCount(IZ)V
    .registers 5
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 187
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    const/4 v1, 0x1

    if-eqz p2, :cond_12

    if-nez p1, :cond_e

    .line 191
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDemoModeIncomingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_1b

    .line 193
    :cond_e
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDemoModeIncomingDatagramFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_1b

    :cond_12
    if-nez p1, :cond_18

    .line 197
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfIncomingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_1b

    .line 199
    :cond_18
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfIncomingDatagramFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    .line 202
    :goto_1b
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    .line 203
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "reportIncomingDatagramCount(): "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 204
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportOutgoingDatagramFailCount(IZ)V
    .registers 5
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 162
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    const/4 v1, 0x1

    if-eqz p2, :cond_c

    .line 166
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDemoModeOutgoingDatagramFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_f

    .line 168
    :cond_c
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfOutgoingDatagramFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    .line 171
    :goto_f
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result p2

    if-eqz p2, :cond_19

    .line 172
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDatagramTypeSosSmsFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_26

    :cond_19
    const/4 p2, 0x2

    if-ne p1, p2, :cond_20

    .line 174
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDatagramTypeLocationSharingFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_26

    :cond_20
    const/4 p2, 0x3

    if-ne p1, p2, :cond_26

    .line 176
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDatagramTypeKeepAliveFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    .line 179
    :cond_26
    :goto_26
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    .line 180
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "reportOutgoingDatagramFailCount(): "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 181
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportOutgoingDatagramSuccessCount(IZ)V
    .registers 5
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 137
    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    const/4 v1, 0x1

    if-eqz p2, :cond_c

    .line 141
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDemoModeOutgoingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_f

    .line 143
    :cond_c
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfOutgoingDatagramSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    .line 146
    :goto_f
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result p2

    if-eqz p2, :cond_19

    .line 147
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDatagramTypeSosSmsSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_2a

    :cond_19
    const/4 p2, 0x2

    if-ne p1, p2, :cond_20

    .line 149
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDatagramTypeLocationSharingSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    goto :goto_2a

    :cond_20
    const/4 p2, 0x3

    if-ne p1, p2, :cond_2a

    .line 151
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfDatagramTypeKeepAliveSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    .line 154
    :cond_2a
    :goto_2a
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    .line 155
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "reportServiceEnablementSuccessCount(): "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 156
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportProvisionCount(I)V
    .registers 4
    .param p1    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x1

    if-nez p1, :cond_11

    .line 211
    new-instance p1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    .line 212
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfProvisionSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object p1

    .line 213
    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    goto :goto_1e

    .line 215
    :cond_11
    new-instance p1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    .line 216
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfProvisionFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object p1

    .line 217
    invoke-virtual {p1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object p1

    .line 219
    :goto_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reportProvisionCount(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 220
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportServiceEnablementFailCount()V
    .registers 3

    .line 127
    const-string v0, "reportServiceEnablementSuccessCount()"

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 128
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    const/4 v1, 0x1

    .line 130
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfSatelliteServiceEnablementsFail(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object v0

    .line 131
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object v0

    .line 128
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist reportServiceEnablementSuccessCount()V
    .registers 3

    .line 118
    const-string v0, "reportServiceEnablementSuccessCount()"

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V

    .line 119
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mSatelliteStats:Lcom/android/internal/telephony/metrics/SatelliteStats;

    new-instance v0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;-><init>()V

    const/4 v1, 0x1

    .line 121
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->setCountOfSatelliteServiceEnablementsSuccess(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;

    move-result-object v0

    .line 122
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;

    move-result-object v0

    .line 119
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteControllerMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteControllerParams;)V

    return-void
.end method

.method public blacklist startCaptureBatteryLevel()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 351
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mContext:Landroid/content/Context;

    const-class v1, Landroid/os/BatteryManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    const/4 v1, 0x4

    .line 353
    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryLevelWhenServiceOn:I

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sBatteryLevelWhenServiceOn = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->mBatteryLevelWhenServiceOn:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->logd(Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_27} :catch_28

    goto :goto_2d

    .line 356
    :catch_28
    const-string p0, "BatteryManager is null"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->loge(Ljava/lang/String;)V

    :goto_2d
    return-void
.end method
