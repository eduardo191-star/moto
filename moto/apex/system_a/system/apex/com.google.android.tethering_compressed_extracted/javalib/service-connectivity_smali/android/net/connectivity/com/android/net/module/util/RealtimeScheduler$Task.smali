.class abstract Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;
.super Ljava/lang/Object;
.source "RealtimeScheduler.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "Task"
.end annotation


# instance fields
.field private final mCreatedTimeNs:J

.field private final mRunTimeMs:J


# direct methods
.method constructor <init>(J)V
    .registers 5

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->mCreatedTimeNs:J

    .line 90
    iput-wide p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->mRunTimeMs:J

    return-void
.end method


# virtual methods
.method public compareTo(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;)I
    .registers 7

    .line 102
    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->mRunTimeMs:J

    iget-wide v2, p1, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->mRunTimeMs:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    .line 103
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    .line 105
    :cond_d
    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->mCreatedTimeNs:J

    iget-wide p0, p1, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->mCreatedTimeNs:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 82
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->compareTo(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;)I

    move-result p0

    return p0
.end method

.method public getRunTimeMs()J
    .registers 3

    .line 112
    iget-wide v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->mRunTimeMs:J

    return-wide v0
.end method

.method abstract post(Landroid/os/Handler;)V
.end method
