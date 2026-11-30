.class public Lcom/android/server/perf/boost/TnPerfBoost$Request;
.super Ljava/lang/Object;
.source "TnPerfBoost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/perf/boost/TnPerfBoost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Request"
.end annotation


# instance fields
.field duration:I

.field mBoostHandle:I

.field final mPerfBoost:Lcom/android/server/perf/boost/TnPerfBoost;

.field thermalPolicy:I


# direct methods
.method public constructor <init>(Lcom/android/server/perf/boost/TnPerfBoost;)V
    .registers 3
    .param p1, "perfBoost"    # Lcom/android/server/perf/boost/TnPerfBoost;

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->duration:I

    .line 55
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->thermalPolicy:I

    .line 58
    iput-object p1, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mPerfBoost:Lcom/android/server/perf/boost/TnPerfBoost;

    .line 59
    return-void
.end method

.method private reset()V
    .registers 2

    .line 96
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->duration:I

    .line 97
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->thermalPolicy:I

    .line 98
    return-void
.end method


# virtual methods
.method public apply()V
    .registers 3

    .line 75
    iget v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    if-lez v0, :cond_e

    .line 76
    iget-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mPerfBoost:Lcom/android/server/perf/boost/TnPerfBoost;

    iget v1, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    invoke-static {v0, v1}, Lcom/android/server/perf/boost/TnPerfBoost;->-$$Nest$mperfLockRelease(Lcom/android/server/perf/boost/TnPerfBoost;I)V

    .line 77
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    .line 80
    :cond_e
    iget-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mPerfBoost:Lcom/android/server/perf/boost/TnPerfBoost;

    invoke-static {v0, p0}, Lcom/android/server/perf/boost/TnPerfBoost;->-$$Nest$mperfLockAcquire(Lcom/android/server/perf/boost/TnPerfBoost;Lcom/android/server/perf/boost/TnPerfBoost$Request;)I

    move-result v0

    iput v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    .line 81
    iget v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    if-nez v0, :cond_24

    .line 82
    const-string v0, "TnPerfService"

    const-string v1, "Failed to boost!"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-direct {p0}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->reset()V

    .line 85
    :cond_24
    return-void
.end method

.method public mtkGameModeEnable(II)V
    .registers 4
    .param p1, "enable"    # I
    .param p2, "pid"    # I

    .line 101
    iget-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mPerfBoost:Lcom/android/server/perf/boost/TnPerfBoost;

    invoke-static {v0, p1, p2}, Lcom/android/server/perf/boost/TnPerfBoost;->-$$Nest$mmtkGameModeEnable(Lcom/android/server/perf/boost/TnPerfBoost;II)V

    .line 102
    return-void
.end method

.method public release()V
    .registers 3

    .line 88
    iget v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    if-lez v0, :cond_11

    .line 89
    iget-object v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mPerfBoost:Lcom/android/server/perf/boost/TnPerfBoost;

    iget v1, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    invoke-static {v0, v1}, Lcom/android/server/perf/boost/TnPerfBoost;->-$$Nest$mperfLockRelease(Lcom/android/server/perf/boost/TnPerfBoost;I)V

    .line 90
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->mBoostHandle:I

    .line 91
    invoke-direct {p0}, Lcom/android/server/perf/boost/TnPerfBoost$Request;->reset()V

    .line 93
    :cond_11
    return-void
.end method

.method public setDuration(I)Lcom/android/server/perf/boost/TnPerfBoost$Request;
    .registers 2
    .param p1, "duration"    # I

    .line 62
    iput p1, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->duration:I

    .line 63
    return-object p0
.end method

.method public setThermalPolicy(I)Lcom/android/server/perf/boost/TnPerfBoost$Request;
    .registers 4
    .param p1, "policy"    # I

    .line 67
    invoke-static {}, Lcom/android/server/perf/boost/TnPerfBoost;->-$$Nest$sfgetDEBUG()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Update thermal policy to:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPerfBoost"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :cond_1e
    iput p1, p0, Lcom/android/server/perf/boost/TnPerfBoost$Request;->thermalPolicy:I

    .line 71
    return-object p0
.end method
