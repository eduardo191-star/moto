.class public final Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram;
.super Ljava/lang/Object;
.source "Histogram.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;,
        Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$ScaledRangeOptions;,
        Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$UniformOptions;
    }
.end annotation


# instance fields
.field private final blacklist mBinOptions:Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;

.field private final blacklist mMetricId:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;)V
    .registers 3
    .param p1, "metricId"    # Ljava/lang/String;
    .param p2, "binOptions"    # Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram;->mMetricId:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram;->mBinOptions:Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist logSample(F)V
    .registers 11
    .param p1, "sample"    # F

    .line 48
    iget-object v0, p0, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram;->mMetricId:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/android/bluetooth/x/com/android/modules/expresslog/MetricIds;->getMetricIdHash(Ljava/lang/String;I)J

    move-result-wide v0

    .line 49
    .local v0, "hash":J
    iget-object v2, p0, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram;->mBinOptions:Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;

    invoke-interface {v2, p1}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;->getBinForSample(F)I

    move-result v8

    .line 50
    .local v8, "binIndex":I
    const/16 v2, 0x251

    const-wide/16 v5, 0x1

    move-wide v3, v0

    move v7, v8

    invoke-static/range {v2 .. v7}, Lcom/android/bluetooth/x/com/android/modules/expresslog/StatsExpressLog;->write(IJJI)V

    .line 52
    return-void
.end method

.method public blacklist logSampleWithUid(IF)V
    .registers 13
    .param p1, "uid"    # I
    .param p2, "sample"    # F

    .line 61
    iget-object v0, p0, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram;->mMetricId:Ljava/lang/String;

    .line 62
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/android/bluetooth/x/com/android/modules/expresslog/MetricIds;->getMetricIdHash(Ljava/lang/String;I)J

    move-result-wide v0

    .line 63
    .local v0, "hash":J
    iget-object v2, p0, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram;->mBinOptions:Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;

    invoke-interface {v2, p2}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Histogram$BinOptions;->getBinForSample(F)I

    move-result v9

    .line 64
    .local v9, "binIndex":I
    const/16 v2, 0x292

    const-wide/16 v5, 0x1

    move-wide v3, v0

    move v7, v9

    move v8, p1

    invoke-static/range {v2 .. v8}, Lcom/android/bluetooth/x/com/android/modules/expresslog/StatsExpressLog;->write(IJJII)V

    .line 70
    return-void
.end method
