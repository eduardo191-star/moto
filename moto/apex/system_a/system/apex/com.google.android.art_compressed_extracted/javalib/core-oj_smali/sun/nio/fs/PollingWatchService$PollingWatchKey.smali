.class Lsun/nio/fs/PollingWatchService$PollingWatchKey;
.super Lsun/nio/fs/AbstractWatchKey;
.source "PollingWatchService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/PollingWatchService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PollingWatchKey"
.end annotation


# instance fields
.field private blacklist entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/nio/file/Path;",
            "Lsun/nio/fs/PollingWatchService$CacheEntry;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist events:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Ljava/nio/file/WatchEvent$Kind<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final blacklist fileKey:Ljava/lang/Object;

.field private blacklist poller:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field

.field final synthetic blacklist this$0:Lsun/nio/fs/PollingWatchService;

.field private blacklist tickCount:I

.field private volatile blacklist valid:Z


# direct methods
.method constructor blacklist <init>(Lsun/nio/fs/PollingWatchService;Ljava/nio/file/Path;Lsun/nio/fs/PollingWatchService;Ljava/lang/Object;)V
    .registers 13
    .param p2, "dir"    # Ljava/nio/file/Path;
    .param p3, "watcher"    # Lsun/nio/fs/PollingWatchService;
    .param p4, "fileKey"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 267
    iput-object p1, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->this$0:Lsun/nio/fs/PollingWatchService;

    .line 268
    invoke-direct {p0, p2, p3}, Lsun/nio/fs/AbstractWatchKey;-><init>(Ljava/nio/file/Path;Lsun/nio/fs/AbstractWatchService;)V

    .line 269
    iput-object p4, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->fileKey:Ljava/lang/Object;

    .line 270
    const/4 p1, 0x1

    iput-boolean p1, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->valid:Z

    .line 271
    const/4 p1, 0x0

    iput p1, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->tickCount:I

    .line 272
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->entries:Ljava/util/Map;

    .line 275
    :try_start_14
    invoke-static {p2}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object p1
    :try_end_18
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_14 .. :try_end_18} :catch_4f

    .line 276
    .local p1, "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    :try_start_18
    invoke-interface {p1}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/file/Path;

    .line 278
    .local v1, "entry":Ljava/nio/file/Path;
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    .line 279
    invoke-static {v1, v2}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v2

    .line 280
    .local v2, "lastModified":J
    iget-object v4, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->entries:Ljava/util/Map;

    invoke-interface {v1}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v5

    new-instance v6, Lsun/nio/fs/PollingWatchService$CacheEntry;

    iget v7, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->tickCount:I

    invoke-direct {v6, v2, v3, v7}, Lsun/nio/fs/PollingWatchService$CacheEntry;-><init>(JI)V

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_46
    .catchall {:try_start_18 .. :try_end_46} :catchall_48

    .line 281
    nop

    .end local v1    # "entry":Ljava/nio/file/Path;
    .end local v2    # "lastModified":J
    goto :goto_1c

    .line 275
    :catchall_48
    move-exception v0

    goto :goto_51

    .line 282
    :cond_4a
    :try_start_4a
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_4d
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_4a .. :try_end_4d} :catch_4f

    .line 284
    .end local p1    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    nop

    .line 285
    return-void

    .line 282
    :catch_4f
    move-exception p1

    goto :goto_5d

    .line 275
    .restart local p1    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    :goto_51
    if-eqz p1, :cond_5b

    :try_start_53
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5b

    :catchall_57
    move-exception v1

    :try_start_58
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5b
    :goto_5b
    nop

    .end local p0    # "this":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    .end local p2    # "dir":Ljava/nio/file/Path;
    .end local p3    # "watcher":Lsun/nio/fs/PollingWatchService;
    .end local p4    # "fileKey":Ljava/lang/Object;
    throw v0
    :try_end_5d
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_58 .. :try_end_5d} :catch_4f

    .line 282
    .end local p1    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    .restart local p0    # "this":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    .restart local p2    # "dir":Ljava/nio/file/Path;
    .restart local p3    # "watcher":Lsun/nio/fs/PollingWatchService;
    .restart local p4    # "fileKey":Ljava/lang/Object;
    :goto_5d
    nop

    .line 283
    .local p1, "e":Ljava/nio/file/DirectoryIteratorException;
    invoke-virtual {p1}, Ljava/nio/file/DirectoryIteratorException;->getCause()Ljava/io/IOException;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public whitelist test-api cancel()V
    .registers 4

    .line 323
    const/4 v0, 0x0

    iput-boolean v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->valid:Z

    .line 324
    iget-object v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->this$0:Lsun/nio/fs/PollingWatchService;

    invoke-static {v0}, Lsun/nio/fs/PollingWatchService;->-$$Nest$fgetmap(Lsun/nio/fs/PollingWatchService;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    .line 325
    :try_start_a
    iget-object v1, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->this$0:Lsun/nio/fs/PollingWatchService;

    invoke-static {v1}, Lsun/nio/fs/PollingWatchService;->-$$Nest$fgetmap(Lsun/nio/fs/PollingWatchService;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p0}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->fileKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_a .. :try_end_18} :catchall_1c

    .line 327
    invoke-virtual {p0}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->disable()V

    .line 328
    return-void

    .line 326
    :catchall_1c
    move-exception v1

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw v1
.end method

.method blacklist disable()V
    .registers 3

    .line 315
    monitor-enter p0

    .line 316
    :try_start_1
    iget-object v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->poller:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_e

    .line 317
    iget-object v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->poller:Ljava/util/concurrent/ScheduledFuture;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_e

    .line 318
    :catchall_c
    move-exception v0

    goto :goto_10

    :cond_e
    :goto_e
    monitor-exit p0

    .line 319
    return-void

    .line 318
    :goto_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_c

    throw v0
.end method

.method blacklist enable(Ljava/util/Set;J)V
    .registers 12
    .param p2, "period"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Ljava/nio/file/WatchEvent$Kind<",
            "*>;>;J)V"
        }
    .end annotation

    .line 302
    .local p1, "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    monitor-enter p0

    .line 304
    :try_start_1
    iput-object p1, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->events:Ljava/util/Set;

    .line 307
    new-instance v0, Lsun/nio/fs/PollingWatchService$PollingWatchKey$1;

    invoke-direct {v0, p0}, Lsun/nio/fs/PollingWatchService$PollingWatchKey$1;-><init>(Lsun/nio/fs/PollingWatchService$PollingWatchKey;)V

    move-object v2, v0

    .line 308
    .local v2, "thunk":Ljava/lang/Runnable;
    iget-object v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->this$0:Lsun/nio/fs/PollingWatchService;

    invoke-static {v0}, Lsun/nio/fs/PollingWatchService;->-$$Nest$fgetscheduledExecutor(Lsun/nio/fs/PollingWatchService;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_1e

    .line 309
    move-wide v5, p2

    move-wide v3, p2

    .end local p2    # "period":J
    .local v3, "period":J
    :try_start_13
    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p2

    iput-object p2, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->poller:Ljava/util/concurrent/ScheduledFuture;

    .line 310
    .end local v2    # "thunk":Ljava/lang/Runnable;
    monitor-exit p0

    .line 311
    return-void

    .line 310
    :catchall_1b
    move-exception v0

    move-object p2, v0

    goto :goto_21

    .end local v3    # "period":J
    .restart local p2    # "period":J
    :catchall_1e
    move-exception v0

    move-wide v3, p2

    move-object p2, v0

    .end local p2    # "period":J
    .restart local v3    # "period":J
    :goto_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_13 .. :try_end_22} :catchall_1b

    throw p2
.end method

.method blacklist fileKey()Ljava/lang/Object;
    .registers 2

    .line 288
    iget-object v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->fileKey:Ljava/lang/Object;

    return-object v0
.end method

.method blacklist invalidate()V
    .registers 2

    .line 297
    const/4 v0, 0x0

    iput-boolean v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->valid:Z

    .line 298
    return-void
.end method

.method public whitelist test-api isValid()Z
    .registers 2

    .line 293
    iget-boolean v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->valid:Z

    return v0
.end method

.method declared-synchronized blacklist poll()V
    .registers 11

    monitor-enter p0

    .line 335
    :try_start_1
    iget-boolean v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->valid:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_ac

    if-nez v0, :cond_7

    .line 336
    monitor-exit p0

    return-void

    .line 340
    :cond_7
    :try_start_7
    iget v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->tickCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->tickCount:I
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_ac

    .line 343
    const/4 v0, 0x0

    .line 345
    .local v0, "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    :try_start_e
    invoke-virtual {p0}, Lsun/nio/fs/AbstractWatchKey;->watchable()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object v1
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_16} :catch_fd
    .catchall {:try_start_e .. :try_end_16} :catchall_ac

    .line 351
    .end local v0    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    .local v1, "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    nop

    .line 355
    :try_start_17
    invoke-interface {v1}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1b
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_1f
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_17 .. :try_end_1f} :catch_b2
    .catchall {:try_start_17 .. :try_end_1f} :catchall_b0

    if-eqz v2, :cond_a8

    :try_start_21
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/file/Path;
    :try_end_27
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_21 .. :try_end_27} :catch_6c
    .catchall {:try_start_21 .. :try_end_27} :catchall_6a

    .line 356
    .local v2, "entry":Ljava/nio/file/Path;
    const-wide/16 v3, 0x0

    .line 358
    .local v3, "lastModified":J
    :try_start_29
    sget-object v5, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v5}, [Ljava/nio/file/LinkOption;

    move-result-object v5

    .line 359
    invoke-static {v2, v5}, Ljava/nio/file/Files;->getLastModifiedTime(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/FileTime;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/file/attribute/FileTime;->toMillis()J

    move-result-wide v5
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_37} :catch_a4
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_29 .. :try_end_37} :catch_6c
    .catchall {:try_start_29 .. :try_end_37} :catchall_6a

    .line 365
    .end local v3    # "lastModified":J
    .local v5, "lastModified":J
    nop

    .line 368
    :try_start_38
    iget-object v3, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsun/nio/fs/PollingWatchService$CacheEntry;

    .line 369
    .local v3, "e":Lsun/nio/fs/PollingWatchService$CacheEntry;
    if-nez v3, :cond_82

    .line 371
    iget-object v4, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v7

    new-instance v8, Lsun/nio/fs/PollingWatchService$CacheEntry;

    iget v9, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->tickCount:I

    invoke-direct {v8, v5, v6, v9}, Lsun/nio/fs/PollingWatchService$CacheEntry;-><init>(JI)V

    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    iget-object v4, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->events:Ljava/util/Set;

    sget-object v7, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_CREATE:Ljava/nio/file/WatchEvent$Kind;

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6e

    .line 376
    sget-object v4, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_CREATE:Ljava/nio/file/WatchEvent$Kind;

    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lsun/nio/fs/AbstractWatchKey;->signalEvent(Ljava/nio/file/WatchEvent$Kind;Ljava/lang/Object;)V

    .line 377
    goto :goto_1b

    .line 407
    .end local v2    # "entry":Ljava/nio/file/Path;
    .end local v3    # "e":Lsun/nio/fs/PollingWatchService$CacheEntry;
    .end local v5    # "lastModified":J
    :catchall_6a
    move-exception v0

    goto :goto_b4

    .line 401
    :catch_6c
    move-exception v0

    goto :goto_ba

    .line 383
    .restart local v2    # "entry":Ljava/nio/file/Path;
    .restart local v3    # "e":Lsun/nio/fs/PollingWatchService$CacheEntry;
    .restart local v5    # "lastModified":J
    :cond_6e
    iget-object v4, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->events:Ljava/util/Set;

    sget-object v7, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 384
    sget-object v4, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v7

    invoke-virtual {p0, v4, v7}, Lsun/nio/fs/AbstractWatchKey;->signalEvent(Ljava/nio/file/WatchEvent$Kind;Ljava/lang/Object;)V

    goto :goto_1b

    .line 391
    :cond_82
    invoke-static {v3}, Lsun/nio/fs/PollingWatchService$CacheEntry;->-$$Nest$fgetlastModified(Lsun/nio/fs/PollingWatchService$CacheEntry;)J

    move-result-wide v7

    cmp-long v4, v7, v5

    if-eqz v4, :cond_9d

    .line 392
    iget-object v4, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->events:Ljava/util/Set;

    sget-object v7, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    invoke-interface {v4, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9d

    .line 393
    sget-object v4, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    .line 394
    invoke-interface {v2}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v7

    .line 393
    invoke-virtual {p0, v4, v7}, Lsun/nio/fs/AbstractWatchKey;->signalEvent(Ljava/nio/file/WatchEvent$Kind;Ljava/lang/Object;)V

    .line 398
    :cond_9d
    iget v4, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->tickCount:I

    invoke-virtual {v3, v5, v6, v4}, Lsun/nio/fs/PollingWatchService$CacheEntry;->update(JI)V
    :try_end_a2
    .catch Ljava/nio/file/DirectoryIteratorException; {:try_start_38 .. :try_end_a2} :catch_6c
    .catchall {:try_start_38 .. :try_end_a2} :catchall_6a

    .line 400
    .end local v2    # "entry":Ljava/nio/file/Path;
    .end local v3    # "e":Lsun/nio/fs/PollingWatchService$CacheEntry;
    .end local v5    # "lastModified":J
    goto/16 :goto_1b

    .line 360
    .restart local v2    # "entry":Ljava/nio/file/Path;
    .local v3, "lastModified":J
    :catch_a4
    move-exception v5

    nop

    .line 364
    .local v5, "x":Ljava/io/IOException;
    goto/16 :goto_1b

    .line 408
    .end local v2    # "entry":Ljava/nio/file/Path;
    .end local v3    # "lastModified":J
    .end local v5    # "x":Ljava/io/IOException;
    :cond_a8
    :try_start_a8
    invoke-interface {v1}, Ljava/io/Closeable;->close()V
    :try_end_ab
    .catch Ljava/io/IOException; {:try_start_a8 .. :try_end_ab} :catch_ae
    .catchall {:try_start_a8 .. :try_end_ab} :catchall_ac

    .line 411
    goto :goto_be

    .line 334
    .end local v1    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    .end local p0    # "this":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    :catchall_ac
    move-exception v0

    goto :goto_107

    .line 409
    .restart local v1    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    :catch_ae
    move-exception v0

    .line 412
    goto :goto_be

    .line 407
    :catchall_b0
    move-exception v0

    goto :goto_b4

    .line 401
    :catch_b2
    move-exception v0

    goto :goto_ba

    .line 408
    :goto_b4
    :try_start_b4
    invoke-interface {v1}, Ljava/io/Closeable;->close()V
    :try_end_b7
    .catch Ljava/io/IOException; {:try_start_b4 .. :try_end_b7} :catch_b8
    .catchall {:try_start_b4 .. :try_end_b7} :catchall_ac

    .line 411
    goto :goto_b9

    .line 409
    :catch_b8
    move-exception v2

    .line 412
    :goto_b9
    :try_start_b9
    throw v0
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_ac

    .line 408
    :goto_ba
    :try_start_ba
    invoke-interface {v1}, Ljava/io/Closeable;->close()V
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_bd} :catch_ae
    .catchall {:try_start_ba .. :try_end_bd} :catchall_ac

    .line 411
    nop

    .line 415
    :goto_be
    :try_start_be
    iget-object v0, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->entries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 416
    .local v0, "i":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/nio/file/Path;Lsun/nio/fs/PollingWatchService$CacheEntry;>;>;"
    :goto_c8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_fb

    .line 417
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 418
    .local v2, "mapEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/nio/file/Path;Lsun/nio/fs/PollingWatchService$CacheEntry;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsun/nio/fs/PollingWatchService$CacheEntry;

    .line 419
    .local v3, "entry":Lsun/nio/fs/PollingWatchService$CacheEntry;
    invoke-virtual {v3}, Lsun/nio/fs/PollingWatchService$CacheEntry;->lastTickCount()I

    move-result v4

    iget v5, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->tickCount:I

    if-eq v4, v5, :cond_fa

    .line 420
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/file/Path;

    .line 422
    .local v4, "name":Ljava/nio/file/Path;
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 423
    iget-object v5, p0, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->events:Ljava/util/Set;

    sget-object v6, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_DELETE:Ljava/nio/file/WatchEvent$Kind;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_fa

    .line 424
    sget-object v5, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_DELETE:Ljava/nio/file/WatchEvent$Kind;

    invoke-virtual {p0, v5, v4}, Lsun/nio/fs/AbstractWatchKey;->signalEvent(Ljava/nio/file/WatchEvent$Kind;Ljava/lang/Object;)V
    :try_end_fa
    .catchall {:try_start_be .. :try_end_fa} :catchall_ac

    .line 427
    .end local v2    # "mapEntry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/nio/file/Path;Lsun/nio/fs/PollingWatchService$CacheEntry;>;"
    .end local v3    # "entry":Lsun/nio/fs/PollingWatchService$CacheEntry;
    .end local v4    # "name":Ljava/nio/file/Path;
    :cond_fa
    goto :goto_c8

    .line 428
    :cond_fb
    monitor-exit p0

    return-void

    .line 346
    .end local v1    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    .local v0, "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    :catch_fd
    move-exception v1

    nop

    .line 348
    .local v1, "x":Ljava/io/IOException;
    :try_start_ff
    invoke-virtual {p0}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->cancel()V

    .line 349
    invoke-virtual {p0}, Lsun/nio/fs/AbstractWatchKey;->signal()V
    :try_end_105
    .catchall {:try_start_ff .. :try_end_105} :catchall_ac

    .line 350
    monitor-exit p0

    return-void

    .line 334
    .end local v0    # "stream":Ljava/nio/file/DirectoryStream;, "Ljava/nio/file/DirectoryStream<Ljava/nio/file/Path;>;"
    .end local v1    # "x":Ljava/io/IOException;
    :goto_107
    :try_start_107
    monitor-exit p0
    :try_end_108
    .catchall {:try_start_107 .. :try_end_108} :catchall_ac

    throw v0
.end method
