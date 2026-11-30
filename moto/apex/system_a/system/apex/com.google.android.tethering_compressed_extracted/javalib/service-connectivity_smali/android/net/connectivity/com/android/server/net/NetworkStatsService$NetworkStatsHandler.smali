.class final Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;
.super Landroid/os/Handler;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "NetworkStatsHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/os/Looper;)V
    .registers 3

    .line 578
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    .line 579
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 7

    .line 584
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_a2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_93

    if-eq v0, v1, :cond_59

    const/4 p1, 0x4

    if-eq v0, p1, :cond_f

    return-void

    .line 605
    :cond_f
    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.android.server.action.NETWORK_STATS_UPDATED"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 606
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 608
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 613
    :try_start_21
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v0

    .line 612
    invoke-static {v0}, Landroid/net/connectivity/com/android/networkstack/apishim/api34/BroadcastOptionsShimImpl;->newInstance(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;

    move-result-object v0

    .line 614
    invoke-interface {v0, v2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;->setDeliveryGroupPolicy(I)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;

    move-result-object v0

    .line 616
    invoke-interface {v0, v3}, Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;->setDeferralPolicy(I)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;

    move-result-object v0

    .line 618
    invoke-interface {v0}, Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;->toBundle()Landroid/os/Bundle;

    move-result-object v0
    :try_end_35
    .catch Landroid/net/connectivity/com/android/networkstack/apishim/common/UnsupportedApiLevelException; {:try_start_21 .. :try_end_35} :catch_36

    goto :goto_4b

    :catch_36
    move-exception v0

    .line 620
    const-string v1, "NetworkStats"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Using unsupported API"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    const/4 v0, 0x0

    .line 623
    :goto_4b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/content/Context;

    move-result-object p0

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v2, "android.permission.READ_NETWORK_USAGE_HISTORY"

    invoke-virtual {p0, p1, v1, v2, v0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void

    .line 590
    :cond_59
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmStatsLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 592
    :try_start_60
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmLastNetworkStateSnapshots(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)[Landroid/net/NetworkStateSnapshot;

    move-result-object v1

    if-nez v1, :cond_6c

    monitor-exit v0

    return-void

    :catchall_6a
    move-exception p0

    goto :goto_91

    .line 593
    :cond_6c
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmDefaultNetworks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)[Landroid/net/Network;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmLastNetworkStateSnapshots(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)[Landroid/net/NetworkStateSnapshot;

    move-result-object v3

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmActiveIface(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/String;

    move-result-object v4

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    .line 594
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object p0

    .line 593
    invoke-static {v1, v2, v3, v4, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mhandleNotifyNetworkStatus(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;[Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    .line 595
    monitor-exit v0

    return-void

    :goto_91
    monitor-exit v0
    :try_end_92
    .catchall {:try_start_60 .. :try_end_92} :catchall_6a

    throw p0

    .line 599
    :cond_93
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    .line 600
    invoke-virtual {p1, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object v0

    .line 599
    invoke-static {p1, v2, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mperformPoll(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    .line 601
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mregisterGlobalAlert(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    return-void

    .line 586
    :cond_a2
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object p1

    invoke-static {p0, v1, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mperformPoll(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    return-void
.end method
