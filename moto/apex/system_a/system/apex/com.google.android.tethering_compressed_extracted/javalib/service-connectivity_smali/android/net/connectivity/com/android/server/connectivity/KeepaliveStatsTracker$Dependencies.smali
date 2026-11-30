.class public Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;
.super Ljava/lang/Object;
.source "KeepaliveStatsTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getElapsedRealtime()J
    .registers 3

    .line 279
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public writeStats(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;)V
    .registers 9

    .line 291
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getDurationPerNumOfKeepalive()Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object v1

    .line 292
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getKeepaliveLifetimePerCarrier()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object v2

    .line 293
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getKeepaliveRequests()I

    move-result v3

    .line 294
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getAutomaticKeepaliveRequests()I

    move-result v4

    .line 295
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getDistinctUserCount()I

    move-result v5

    .line 296
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->getUidList()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v6

    const/16 v0, 0x28a

    .line 289
    invoke-static/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write(I[B[BIII[I)V

    return-void
.end method
