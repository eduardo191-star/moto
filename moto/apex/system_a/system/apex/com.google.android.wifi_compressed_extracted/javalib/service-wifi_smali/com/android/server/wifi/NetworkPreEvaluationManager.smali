.class public Lcom/android/server/wifi/NetworkPreEvaluationManager;
.super Ljava/lang/Object;
.source "NetworkPreEvaluationManager.java"


# static fields
.field static final PRE_EVALUATION_TIMEOUT_MS:J


# instance fields
.field private mCallBack:Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mHandler:Landroid/os/Handler;

.field private mPreEvaluationEnabledMap:Ljava/util/Map;

.field private mVerboseLogEnabled:Z

.field private final mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide/16 v0, 0xf

    .line 41
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->PRE_EVALUATION_TIMEOUT_MS:J

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiGlobals;Landroid/os/Handler;)V
    .registers 6

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mVerboseLogEnabled:Z

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mPreEvaluationEnabledMap:Ljava/util/Map;

    .line 57
    iput-object p2, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 59
    iput-object p3, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 60
    iput-object p4, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private getPreEvaluationEnabled(Ljava/lang/String;)Z
    .registers 9

    .line 79
    iget-object v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mPreEvaluationEnabledMap:Ljava/util/Map;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, p1, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v0, v3, v1

    const/4 v1, 0x0

    if-gtz v0, :cond_18

    return v1

    .line 83
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    const-wide/16 v2, 0x1

    invoke-static {v2, v3}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    cmp-long v0, v5, v2

    if-lez v0, :cond_49

    .line 85
    iget-object v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mPreEvaluationEnabledMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Deleting pre-evaluation request for profileKey="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because it is older than 1 hour"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkPreEvaluationManager;->vlogd(Ljava/lang/String;)V

    return v1

    :cond_49
    const/4 p0, 0x1

    return p0
.end method

.method private vlogd(Ljava/lang/String;)V
    .registers 3

    .line 149
    iget-boolean p0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mVerboseLogEnabled:Z

    if-nez p0, :cond_5

    return-void

    .line 152
    :cond_5
    const-string p0, "NetworkPreEvaluationManager"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 145
    iput-boolean p1, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mVerboseLogEnabled:Z

    return-void
.end method

.method public isPreEvaluationNeeded(Ljava/lang/String;Z)Z
    .registers 4

    .line 101
    iget-object v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isPreEvaluationEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    if-nez p2, :cond_1a

    iget-object p2, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mWifiDataStall:Lcom/android/server/wifi/WifiDataStall;

    .line 103
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiDataStall;->isCellularDataAvailable()Z

    move-result p2

    if-eqz p2, :cond_1a

    .line 104
    invoke-direct {p0, p1}, Lcom/android/server/wifi/NetworkPreEvaluationManager;->getPreEvaluationEnabled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public setPreEvaluationEnabled(Ljava/lang/String;Z)V
    .registers 6

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setPreEvaluation: profileKey="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/NetworkPreEvaluationManager;->vlogd(Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mPreEvaluationEnabledMap:Ljava/util/Map;

    if-eqz p2, :cond_2b

    .line 72
    iget-object p0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 74
    :cond_2b
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public stopPreEvaluation(Ljava/lang/String;Z)V
    .registers 4

    .line 130
    iget-object v0, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mCallBack:Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;

    if-eqz v0, :cond_13

    if-nez p1, :cond_7

    goto :goto_13

    :cond_7
    if-eqz p2, :cond_d

    .line 134
    invoke-interface {v0, p1}, Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;->onPass(Ljava/lang/String;)V

    goto :goto_10

    .line 136
    :cond_d
    invoke-interface {v0, p1}, Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;->onFail(Ljava/lang/String;)V

    :goto_10
    const/4 p1, 0x0

    .line 138
    iput-object p1, p0, Lcom/android/server/wifi/NetworkPreEvaluationManager;->mCallBack:Lcom/android/server/wifi/NetworkPreEvaluationManager$PreEvaluationResultCallback;

    :cond_13
    :goto_13
    return-void
.end method
