.class public Lcom/android/permission/util/ThrottledRunnable;
.super Ljava/lang/Object;
.source "ThrottledRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mIntervalMillis:J

.field private final mLock:Ljava/lang/Object;

.field private final mRunnable:Ljava/lang/Runnable;

.field private mScheduledUptimeMillis:J


# direct methods
.method public constructor <init>(Landroid/os/Handler;JLjava/lang/Runnable;)V
    .registers 6

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/permission/util/ThrottledRunnable;->mLock:Ljava/lang/Object;

    .line 51
    iput-object p1, p0, Lcom/android/permission/util/ThrottledRunnable;->mHandler:Landroid/os/Handler;

    .line 52
    iput-wide p2, p0, Lcom/android/permission/util/ThrottledRunnable;->mIntervalMillis:J

    .line 53
    iput-object p4, p0, Lcom/android/permission/util/ThrottledRunnable;->mRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 58
    iget-object v0, p0, Lcom/android/permission/util/ThrottledRunnable;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 59
    :try_start_3
    iget-object v1, p0, Lcom/android/permission/util/ThrottledRunnable;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/permission/util/ThrottledRunnable;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 61
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    goto :goto_37

    .line 63
    :cond_11
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 64
    iget-wide v3, p0, Lcom/android/permission/util/ThrottledRunnable;->mScheduledUptimeMillis:J

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-eqz v5, :cond_2a

    iget-wide v5, p0, Lcom/android/permission/util/ThrottledRunnable;->mIntervalMillis:J

    add-long v7, v3, v5

    cmp-long v7, v1, v7

    if-lez v7, :cond_26

    goto :goto_2a

    :cond_26
    add-long/2addr v3, v5

    .line 70
    iput-wide v3, p0, Lcom/android/permission/util/ThrottledRunnable;->mScheduledUptimeMillis:J

    goto :goto_2c

    .line 67
    :cond_2a
    :goto_2a
    iput-wide v1, p0, Lcom/android/permission/util/ThrottledRunnable;->mScheduledUptimeMillis:J

    .line 72
    :goto_2c
    iget-object v1, p0, Lcom/android/permission/util/ThrottledRunnable;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/permission/util/ThrottledRunnable;->mRunnable:Ljava/lang/Runnable;

    iget-wide v3, p0, Lcom/android/permission/util/ThrottledRunnable;->mScheduledUptimeMillis:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 73
    monitor-exit v0

    return-void

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_f

    throw p0
.end method
