.class public final Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/indexer/IndexerLocalService;


# instance fields
.field public synthetic this$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;


# virtual methods
.method public final doUpdateForUser(Landroid/os/UserHandle;Landroid/os/CancellationSignal;)V
    .registers 4

    .line 1
    :try_start_0
    iget-object p2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;->this$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 2
    .line 3
    invoke-static {p2}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->-$$Nest$fgetmAppOpenEventIndexersLocked(Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;)Ljava/util/Map;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    monitor-enter p2
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_2e

    .line 8
    :try_start_7
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;->this$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 9
    .line 10
    invoke-static {v0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->-$$Nest$fgetmAppOpenEventIndexersLocked(Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;)Ljava/util/Map;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    check-cast p1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 19
    .line 20
    if-eqz p1, :cond_2a

    .line 21
    .line 22
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;->this$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 23
    .line 24
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mCallback:Ljava/lang/Runnable;

    .line 25
    .line 26
    const/4 v0, 0x0

    .line 27
    if-eqz p0, :cond_22

    .line 28
    .line 29
    invoke-virtual {p1, p0, v0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->updateAsync(Ljava/lang/Runnable;Z)V

    .line 30
    .line 31
    .line 32
    goto :goto_2a

    .line 33
    :catchall_20
    move-exception p0

    .line 34
    goto :goto_2c

    .line 35
    :cond_22
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda1;

    .line 36
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1, p0, v0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->updateAsync(Ljava/lang/Runnable;Z)V

    .line 41
    .line 42
    .line 43
    :cond_2a
    :goto_2a
    monitor-exit p2

    .line 44
    return-void

    .line 45
    :goto_2c
    monitor-exit p2
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_20

    .line 46
    :try_start_2d
    throw p0
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_2e} :catch_2e

    .line 47
    :catch_2e
    move-exception p0

    .line 48
    const-string p1, "AppSearchAppOpenEventIn"

    .line 49
    .line 50
    const-string p2, "AppOpenEventIndexerManagerService.doUpdateForUser() failed "

    .line 51
    .line 52
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .line 54
    .line 55
    return-void
.end method
