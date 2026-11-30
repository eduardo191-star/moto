.class Lcom/android/server/wm/SnapshotPersistQueue$1;
.super Ljava/lang/Thread;
.source "SnapshotPersistQueue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/SnapshotPersistQueue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/wm/SnapshotPersistQueue;


# direct methods
.method constructor <init>(Lcom/android/server/wm/SnapshotPersistQueue;Ljava/lang/String;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/wm/SnapshotPersistQueue;
    .param p2, "arg1"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 171
    iput-object p1, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 173
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 176
    :goto_5
    const/4 v0, 0x0

    .line 177
    .local v0, "isReadyToWrite":Z
    iget-object v1, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v1}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmLock(Lcom/android/server/wm/SnapshotPersistQueue;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 178
    :try_start_d
    iget-object v2, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v2}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmPaused(Lcom/android/server/wm/SnapshotPersistQueue;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 179
    const/4 v2, 0x0

    .local v2, "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    goto :goto_41

    .line 181
    .end local v2    # "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    :cond_17
    iget-object v2, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v2}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmWriteQueue(Lcom/android/server/wm/SnapshotPersistQueue;)Ljava/util/ArrayDeque;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;

    .line 182
    .restart local v2    # "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    if-eqz v2, :cond_41

    .line 183
    iget-object v3, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v3}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmUserManagerInternal(Lcom/android/server/wm/SnapshotPersistQueue;)Lcom/android/server/pm/UserManagerInternal;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;->isReady(Lcom/android/server/pm/UserManagerInternal;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 184
    const/4 v0, 0x1

    .line 185
    invoke-virtual {v2}, Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;->onDequeuedLocked()V

    goto :goto_41

    .line 191
    .end local v2    # "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    :catchall_36
    move-exception v2

    goto :goto_87

    .line 187
    .restart local v2    # "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    :cond_38
    iget-object v3, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v3}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmWriteQueue(Lcom/android/server/wm/SnapshotPersistQueue;)Ljava/util/ArrayDeque;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 191
    :cond_41
    :goto_41
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_d .. :try_end_42} :catchall_36

    .line 192
    if-eqz v2, :cond_4e

    .line 193
    if-eqz v0, :cond_49

    .line 194
    invoke-virtual {v2}, Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;->write()V

    .line 196
    :cond_49
    const-wide/16 v3, 0x64

    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    .line 198
    :cond_4e
    iget-object v1, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v1}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmLock(Lcom/android/server/wm/SnapshotPersistQueue;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 199
    :try_start_55
    iget-object v1, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v1}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmWriteQueue(Lcom/android/server/wm/SnapshotPersistQueue;)Ljava/util/ArrayDeque;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    .line 200
    .local v1, "writeQueueEmpty":Z
    if-nez v1, :cond_6d

    iget-object v4, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v4}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmPaused(Lcom/android/server/wm/SnapshotPersistQueue;)Z

    move-result v4

    if-nez v4, :cond_6d

    .line 201
    monitor-exit v3
    :try_end_6a
    .catchall {:try_start_55 .. :try_end_6a} :catchall_6b

    goto :goto_5

    .line 209
    .end local v1    # "writeQueueEmpty":Z
    :catchall_6b
    move-exception v1

    goto :goto_85

    .line 204
    .restart local v1    # "writeQueueEmpty":Z
    :cond_6d
    :try_start_6d
    iget-object v4, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v4, v1}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fputmQueueIdling(Lcom/android/server/wm/SnapshotPersistQueue;Z)V

    .line 205
    iget-object v4, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-static {v4}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fgetmLock(Lcom/android/server/wm/SnapshotPersistQueue;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V

    .line 206
    iget-object v4, p0, Lcom/android/server/wm/SnapshotPersistQueue$1;->this$0:Lcom/android/server/wm/SnapshotPersistQueue;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/android/server/wm/SnapshotPersistQueue;->-$$Nest$fputmQueueIdling(Lcom/android/server/wm/SnapshotPersistQueue;Z)V
    :try_end_81
    .catch Ljava/lang/InterruptedException; {:try_start_6d .. :try_end_81} :catch_82
    .catchall {:try_start_6d .. :try_end_81} :catchall_6b

    .line 208
    goto :goto_83

    .line 207
    :catch_82
    move-exception v4

    .line 209
    .end local v1    # "writeQueueEmpty":Z
    :goto_83
    :try_start_83
    monitor-exit v3

    .line 210
    .end local v0    # "isReadyToWrite":Z
    .end local v2    # "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    goto :goto_5

    .line 209
    .restart local v0    # "isReadyToWrite":Z
    .restart local v2    # "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    :goto_85
    monitor-exit v3
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_6b

    throw v1

    .line 191
    .end local v2    # "next":Lcom/android/server/wm/SnapshotPersistQueue$WriteQueueItem;
    :goto_87
    :try_start_87
    monitor-exit v1
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_36

    throw v2
.end method
