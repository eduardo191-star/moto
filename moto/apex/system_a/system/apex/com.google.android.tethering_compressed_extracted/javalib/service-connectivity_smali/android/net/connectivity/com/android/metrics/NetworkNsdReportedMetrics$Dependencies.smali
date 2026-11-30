.class public Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics$Dependencies;
.super Ljava/lang/Object;
.source "NetworkNsdReportedMetrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public makeRandomGenerator()Ljava/util/Random;
    .registers 1

    .line 89
    new-instance p0, Ljava/util/Random;

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    return-object p0
.end method

.method public statsWrite(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;)V
    .registers 22

    .line 65
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getIsLegacy()Z

    move-result v1

    .line 66
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getClientId()I

    move-result v2

    .line 67
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getTransactionId()I

    move-result v3

    .line 68
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getIsKnownService()Z

    move-result v4

    .line 69
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getType()Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->getNumber()I

    move-result v5

    .line 70
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getEventDurationMillisec()J

    move-result-wide v6

    .line 71
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getQueryResult()Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;->getNumber()I

    move-result v8

    .line 72
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getFoundServiceCount()I

    move-result v9

    .line 73
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getFoundCallbackCount()I

    move-result v10

    .line 74
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getLostCallbackCount()I

    move-result v11

    .line 75
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getRepliedRequestsCount()I

    move-result v12

    .line 76
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getSentQueryCount()I

    move-result v13

    .line 77
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getSentPacketCount()I

    move-result v14

    .line 78
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getConflictDuringProbingCount()I

    move-result v15

    .line 79
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getConflictAfterProbingCount()I

    move-result v16

    .line 80
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getRandomNumber()I

    move-result v17

    .line 81
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getUid()I

    move-result v18

    .line 82
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->getCachedServiceExpiredCount()I

    move-result v19

    const/16 v0, 0x20f

    .line 64
    invoke-static/range {v0 .. v19}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write(IZIIZIJIIIIIIIIIIII)V

    return-void
.end method
