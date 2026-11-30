.class final Lcom/android/x/ranging/com/google/common/eventbus/Subscriber$SynchronizedSubscriber;
.super Lcom/android/x/ranging/com/google/common/eventbus/Subscriber;
.source "Subscriber.java"


# virtual methods
.method invokeSubscriberMethod(Ljava/lang/Object;)V
    .registers 2

    .line 141
    monitor-enter p0

    .line 142
    :try_start_1
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/eventbus/Subscriber;->invokeSubscriberMethod(Ljava/lang/Object;)V

    .line 143
    monitor-exit p0

    return-void

    :catchall_6
    move-exception p1

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_6

    throw p1
.end method
