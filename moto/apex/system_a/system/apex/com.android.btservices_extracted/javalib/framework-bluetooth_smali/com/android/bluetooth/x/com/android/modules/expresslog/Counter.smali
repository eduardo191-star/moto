.class public final Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;
.super Ljava/lang/Object;
.source "Counter.java"


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist logIncrement(Ljava/lang/String;)V
    .registers 3
    .param p0, "metricId"    # Ljava/lang/String;

    .line 32
    const-wide/16 v0, 0x1

    invoke-static {p0, v0, v1}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;J)V

    .line 33
    return-void
.end method

.method public static blacklist logIncrement(Ljava/lang/String;J)V
    .registers 6
    .param p0, "metricId"    # Ljava/lang/String;
    .param p1, "amount"    # J

    .line 50
    nop

    .line 51
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/bluetooth/x/com/android/modules/expresslog/MetricIds;->getMetricIdHash(Ljava/lang/String;I)J

    move-result-wide v0

    .line 52
    .local v0, "metricIdHash":J
    const/16 v2, 0x210

    invoke-static {v2, v0, v1, p1, p2}, Lcom/android/bluetooth/x/com/android/modules/expresslog/StatsExpressLog;->write(IJJ)V

    .line 53
    return-void
.end method

.method public static blacklist logIncrementWithUid(Ljava/lang/String;I)V
    .registers 4
    .param p0, "metricId"    # Ljava/lang/String;
    .param p1, "uid"    # I

    .line 41
    const-wide/16 v0, 0x1

    invoke-static {p0, p1, v0, v1}, Lcom/android/bluetooth/x/com/android/modules/expresslog/Counter;->logIncrementWithUid(Ljava/lang/String;IJ)V

    .line 42
    return-void
.end method

.method public static blacklist logIncrementWithUid(Ljava/lang/String;IJ)V
    .registers 13
    .param p0, "metricId"    # Ljava/lang/String;
    .param p1, "uid"    # I
    .param p2, "amount"    # J

    .line 62
    nop

    .line 63
    const/4 v0, 0x3

    invoke-static {p0, v0}, Lcom/android/bluetooth/x/com/android/modules/expresslog/MetricIds;->getMetricIdHash(Ljava/lang/String;I)J

    move-result-wide v7

    .line 64
    .local v7, "metricIdHash":J
    const/16 v1, 0x284

    move-wide v2, v7

    move-wide v4, p2

    move v6, p1

    invoke-static/range {v1 .. v6}, Lcom/android/bluetooth/x/com/android/modules/expresslog/StatsExpressLog;->write(IJJI)V

    .line 66
    return-void
.end method
