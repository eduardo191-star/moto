.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;
.super Landroid/os/Handler;
.source "MdnsServiceTypeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryTaskHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/os/Looper;)V
    .registers 3

    .line 277
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 278
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 284
    iget v2, v1, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1d7

    const/4 v4, 0x2

    const/4 v5, 0x3

    if-eq v2, v4, :cond_41

    .line 392
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    if-eq v2, v5, :cond_29

    .line 397
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unrecognized event "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 392
    :cond_29
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetserviceCache(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    move-result-object v1

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetcacheKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    move-result-object v2

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetclock(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v0

    .line 393
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    .line 392
    invoke-virtual {v1, v2, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->removeExpiredServicesAndNotifyListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V

    return-void

    .line 308
    :cond_41
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetmdnsQueryScheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    move-result-object v2

    if-nez v2, :cond_53

    .line 309
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Query result should not be triggered in receive-only mode"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 312
    :cond_53
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    .line 316
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgettaskArgs(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move-result-object v2

    iget-wide v6, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->sessionId:J

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetcurrentSessionId(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)J

    move-result-wide v8

    cmp-long v2, v6, v8

    if-eqz v2, :cond_69

    goto/16 :goto_1d6

    .line 320
    :cond_69
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgettransactionId(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_97

    const/4 v2, 0x0

    .line 321
    :goto_71
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetlisteners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    if-ge v2, v4, :cond_97

    .line 322
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetlisteners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/util/ArrayMap;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgetqueriedSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Ljava/util/List;

    move-result-object v6

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgettransactionId(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)I

    move-result v7

    invoke-interface {v4, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onDiscoveryQuerySent(Ljava/util/List;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_71

    .line 327
    :cond_97
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetfeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v2

    iget-boolean v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsOptimizedExpiredServiceRemovalEnabled:Z

    if-nez v2, :cond_a6

    .line 328
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$mtryRemoveServiceAfterTtlExpires(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)V

    .line 332
    :cond_a6
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetclock(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v10

    .line 333
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2, v10, v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fputlastSentTime(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;J)V

    .line 334
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2, v10, v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$mgetMinRemainingTtl(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;J)J

    move-result-wide v8

    .line 335
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetmdnsQueryScheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    move-result-object v6

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgettaskArgs(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move-result-object v2

    iget-object v7, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->config:Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetlastSentTime(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)J

    move-result-wide v12

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgettaskArgs(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move-result-object v2

    iget-wide v14, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->sessionId:J

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsearchOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object v2

    .line 342
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getQueryMode()I

    move-result v16

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsearchOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object v2

    .line 343
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->numOfQueriesBeforeBackoff()I

    move-result v17

    const/16 v18, 0x0

    .line 336
    invoke-virtual/range {v6 .. v18}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->scheduleNextRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJJIIZ)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move-result-object v2

    .line 346
    invoke-static {v2, v10, v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$smcalculateTimeToNextTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)J

    move-result-wide v6

    .line 347
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v4

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgettransactionId(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)I

    move-result v8

    .line 349
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-wide v12, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->sessionId:J

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    filled-new-array {v8, v9, v12}, [Ljava/lang/Object;

    move-result-object v8

    .line 347
    const-string v9, "Query sent with transactionId: %d. Next run: sessionId: %d, in %d ms"

    invoke-static {v9, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 350
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetscheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    move-result-object v4

    .line 353
    iget-object v8, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    if-eqz v4, :cond_124

    .line 351
    invoke-static {v8, v2, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$msetDelayedTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)V

    goto :goto_13b

    .line 353
    :cond_124
    invoke-static {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetdependencies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    move-result-object v4

    iget-object v8, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgethandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/os/Handler;

    move-result-object v8

    iget-object v9, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgethandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/os/Handler;

    move-result-object v9

    .line 355
    invoke-virtual {v9, v3, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 353
    invoke-virtual {v4, v8, v2, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V

    .line 358
    :goto_13b
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetfeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v2

    iget-boolean v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsOptimizedExpiredServiceRemovalEnabled:Z

    if-eqz v2, :cond_1d6

    .line 360
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgetqueriedBaseType(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Z

    move-result v2

    if-eqz v2, :cond_15d

    .line 361
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetserviceCache(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    move-result-object v6

    .line 363
    sget-object v8, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetcacheKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    move-result-object v9

    const/4 v7, 0x0

    .line 361
    invoke-virtual/range {v6 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->updateFirstQueryTimeForCachedServices(Ljava/lang/String;Ljava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V

    .line 365
    :cond_15d
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgetqueriedSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_17b

    .line 366
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetserviceCache(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    move-result-object v6

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgetqueriedSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Ljava/util/List;

    move-result-object v8

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetcacheKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    move-result-object v9

    const/4 v7, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->updateFirstQueryTimeForCachedServices(Ljava/lang/String;Ljava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V

    .line 370
    :cond_17b
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->-$$Nest$fgetresolvedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_183
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 371
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetserviceCache(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    move-result-object v6

    .line 372
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v7

    .line 373
    sget-object v8, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetcacheKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    move-result-object v9

    .line 371
    invoke-virtual/range {v6 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->updateFirstQueryTimeForCachedServices(Ljava/lang/String;Ljava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;J)V

    goto :goto_183

    .line 378
    :cond_1a5
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetscheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    move-result-object v1

    .line 383
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    if-eqz v1, :cond_1bd

    .line 379
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetscheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    move-result-object v6

    const/4 v10, 0x0

    const-wide/16 v11, 0x7d0

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-interface/range {v6 .. v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->sendDelayedMessage(IIILjava/lang/Object;J)Z

    return-void

    .line 383
    :cond_1bd
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetdependencies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    move-result-object v1

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgethandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/os/Handler;

    move-result-object v2

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgethandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/os/Handler;

    move-result-object v0

    .line 385
    invoke-virtual {v0, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v3, 0x7d0

    .line 383
    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V

    :cond_1d6
    :goto_1d6
    return-void

    .line 286
    :cond_1d7
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetmdnsQueryScheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    move-result-object v2

    if-nez v2, :cond_1e9

    .line 287
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Query task should not be triggered in receive-only mode"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 290
    :cond_1e9
    iget-object v1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    .line 295
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsocketKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$mmakeResponsesForResolve(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object v5

    .line 296
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 297
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$mgetAllDiscoverySubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/util/Set;

    move-result-object v6

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetlisteners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/util/ArrayMap;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$smneedSendDiscoveryQueries(Landroid/util/ArrayMap;)Z

    move-result v7

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    .line 298
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$mgetExistingServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/util/List;

    move-result-object v8

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsearchOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->onlyUseIpv6OnIpv6OnlyNetworks()Z

    move-result v9

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsocketKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    move-result-object v10

    invoke-direct/range {v2 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;Ljava/util/Collection;Ljava/util/Collection;ZLjava/util/Collection;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    .line 301
    :try_start_223
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetexecutor(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_22c
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_223 .. :try_end_22c} :catch_22d

    return-void

    .line 303
    :catch_22d
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    const-string v1, "Submit a query task after the executor service is shut down"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void
.end method
