.class Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;
.super Ljava/lang/Object;
.source "NetworkStatsObservers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StatsContext"
.end annotation


# instance fields
.field mActiveIfaces:Landroid/util/ArrayMap;

.field mActiveUidIfaces:Landroid/util/ArrayMap;

.field mCurrentTime:J

.field mUidSnapshot:Landroid/net/NetworkStats;

.field mXtSnapshot:Landroid/net/NetworkStats;


# direct methods
.method constructor <init>(Landroid/net/NetworkStats;Landroid/net/NetworkStats;Landroid/util/ArrayMap;Landroid/util/ArrayMap;J)V
    .registers 7

    .line 473
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 474
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mXtSnapshot:Landroid/net/NetworkStats;

    .line 475
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mUidSnapshot:Landroid/net/NetworkStats;

    .line 476
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mActiveIfaces:Landroid/util/ArrayMap;

    .line 477
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mActiveUidIfaces:Landroid/util/ArrayMap;

    .line 478
    iput-wide p5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;->mCurrentTime:J

    return-void
.end method
