.class public Lcom/android/server/wifi/WifiStateTracker;
.super Ljava/lang/Object;
.source "WifiStateTracker.java"


# instance fields
.field private final mBatteryStatsManager:Landroid/os/BatteryStatsManager;

.field private final mIfaceToWifiState:Ljava/util/Map;

.field private mLastReportedState:I


# direct methods
.method public constructor <init>(Landroid/os/BatteryStatsManager;)V
    .registers 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiStateTracker;->mIfaceToWifiState:Ljava/util/Map;

    const/4 v0, -0x1

    .line 62
    iput v0, p0, Lcom/android/server/wifi/WifiStateTracker;->mLastReportedState:I

    .line 59
    iput-object p1, p0, Lcom/android/server/wifi/WifiStateTracker;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    return-void
.end method

.method private getHighestPriorityState()I
    .registers 3

    .line 90
    iget-object p0, p0, Lcom/android/server/wifi/WifiStateTracker;->mIfaceToWifiState:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, -0x1

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 91
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_b

    :cond_20
    return v0
.end method

.method private informWifiStateBatteryStats(I)V
    .registers 3

    .line 66
    iget v0, p0, Lcom/android/server/wifi/WifiStateTracker;->mLastReportedState:I

    if-ne p1, v0, :cond_5

    goto :goto_e

    .line 69
    :cond_5
    iput p1, p0, Lcom/android/server/wifi/WifiStateTracker;->mLastReportedState:I

    .line 71
    invoke-static {p1}, Lcom/android/server/wifi/WifiStateTracker;->internalToBatteryStatsWifiState(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_f

    :goto_e
    return-void

    .line 77
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/android/server/wifi/WifiStateTracker;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/os/BatteryStatsManager;->reportWifiState(ILjava/lang/String;)V
    :try_end_15
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_f .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 79
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Battery stats executor is being shutdown "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/util/concurrent/RejectedExecutionException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStateTracker"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static internalToBatteryStatsWifiState(I)I
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_12

    const/4 v0, 0x2

    const/4 v1, 0x3

    if-eq p0, v0, :cond_11

    const/4 v0, 0x4

    if-eq p0, v1, :cond_10

    if-eq p0, v0, :cond_e

    const/4 p0, -0x1

    return p0

    :cond_e
    const/4 p0, 0x7

    return p0

    :cond_10
    return v0

    :cond_11
    return v1

    :cond_12
    return v0
.end method


# virtual methods
.method public updateState(Ljava/lang/String;I)V
    .registers 4

    .line 104
    iget-object v0, p0, Lcom/android/server/wifi/WifiStateTracker;->mIfaceToWifiState:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    invoke-direct {p0}, Lcom/android/server/wifi/WifiStateTracker;->getHighestPriorityState()I

    move-result p1

    .line 106
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiStateTracker;->informWifiStateBatteryStats(I)V

    return-void
.end method
