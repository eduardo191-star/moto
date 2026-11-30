.class public Lcom/android/server/perf/config/PerfConfig$Optimization;
.super Ljava/lang/Object;
.source "PerfConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/perf/config/PerfConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Optimization"
.end annotation


# instance fields
.field thermal:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    .line 173
    return-void
.end method


# virtual methods
.method public copy()Lcom/android/server/perf/config/PerfConfig$Optimization;
    .registers 3

    .line 180
    new-instance v0, Lcom/android/server/perf/config/PerfConfig$Optimization;

    invoke-direct {v0}, Lcom/android/server/perf/config/PerfConfig$Optimization;-><init>()V

    .line 181
    .local v0, "opt":Lcom/android/server/perf/config/PerfConfig$Optimization;
    iget v1, p0, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    iput v1, v0, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    .line 182
    return-object v0
.end method

.method public getThermalPolicy()I
    .registers 2

    .line 176
    iget v0, p0, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    return v0
.end method

.method public overrideOpt(Lcom/android/server/perf/config/PerfConfig$Optimization;)Lcom/android/server/perf/config/PerfConfig$Optimization;
    .registers 3
    .param p1, "org"    # Lcom/android/server/perf/config/PerfConfig$Optimization;

    .line 186
    iget v0, p1, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    iput v0, p0, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    .line 187
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 193
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 194
    const-string v2, "thermal:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/server/perf/config/PerfConfig$Optimization;->thermal:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 195
    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
