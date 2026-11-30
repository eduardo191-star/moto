.class final Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;
.super Ljava/lang/Object;
.source "SharedLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/SharedLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LocalLog"
.end annotation


# instance fields
.field private final mLog:Ljava/util/Deque;

.field private final mMaxLines:I


# direct methods
.method constructor <init>(I)V
    .registers 3

    .line 255
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 256
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->mMaxLines:I

    .line 257
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0, p1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->mLog:Ljava/util/Deque;

    return-void
.end method


# virtual methods
.method declared-synchronized append(Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 261
    :try_start_1
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->mMaxLines:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_17

    if-gtz v0, :cond_7

    monitor-exit p0

    return-void

    .line 262
    :cond_7
    :goto_7
    :try_start_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->mLog:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->mMaxLines:I
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_17

    .line 265
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->mLog:Ljava/util/Deque;

    if-lt v0, v1, :cond_19

    .line 263
    :try_start_13
    invoke-interface {v2}, Ljava/util/Deque;->remove()Ljava/lang/Object;

    goto :goto_7

    :catchall_17
    move-exception p1

    goto :goto_36

    .line 265
    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z
    :try_end_34
    .catchall {:try_start_13 .. :try_end_34} :catchall_17

    .line 266
    monitor-exit p0

    return-void

    :goto_36
    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_17

    throw p1
.end method

.method declared-synchronized reverseDump(Ljava/io/PrintWriter;)V
    .registers 4

    monitor-enter p0

    .line 280
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/SharedLog$LocalLog;->mLog:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 281
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 282
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_17

    goto :goto_7

    :catchall_17
    move-exception p1

    goto :goto_1b

    .line 284
    :cond_19
    monitor-exit p0

    return-void

    :goto_1b
    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_17

    throw p1
.end method
