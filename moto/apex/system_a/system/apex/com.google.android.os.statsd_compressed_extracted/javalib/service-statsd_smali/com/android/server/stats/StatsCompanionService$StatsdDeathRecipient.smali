.class Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;
.super Ljava/lang/Object;
.source "StatsCompanionService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mReceiversToUnregister:Ljava/util/List;

.field private final mStatsd:Landroid/os/IStatsd;

.field final synthetic this$0:Lcom/android/server/stats/StatsCompanionService;


# direct methods
.method constructor <init>(Lcom/android/server/stats/StatsCompanionService;Landroid/os/IStatsd;Ljava/util/List;)V
    .registers 4

    .line 810
    iput-object p1, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 811
    iput-object p2, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->mStatsd:Landroid/os/IStatsd;

    .line 812
    iput-object p3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->mReceiversToUnregister:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 12

    .line 819
    const-string v0, "StatsCompanionService"

    const-string v1, "Statsd is dead - erase all my knowledge, except pullers"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 820
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetsStatsdLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 821
    :try_start_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 822
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeathTimeMillis(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashSet;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1a
    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    .line 823
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long v5, v1, v5

    .line 824
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetMILLIS_IN_A_DAY()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-lez v5, :cond_1a

    .line 825
    iget-object v5, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v5}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeathTimeMillis(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashSet;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_1a

    :catchall_3e
    move-exception p0

    goto/16 :goto_f1

    .line 828
    :cond_41
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeletedFiles(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4f
    :goto_4f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_76

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    .line 829
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long v5, v1, v5

    .line 830
    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetMILLIS_IN_A_DAY()J

    move-result-wide v7

    const-wide/16 v9, 0x7

    mul-long/2addr v7, v9

    cmp-long v5, v5, v7

    if-lez v5, :cond_4f

    .line 831
    iget-object v5, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v5}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeletedFiles(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashMap;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4f

    .line 834
    :cond_76
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeathTimeMillis(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashSet;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 835
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeathTimeMillis(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashSet;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    const/16 v4, 0xa

    if-lt v3, v4, :cond_c6

    .line 836
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeathTimeMillis(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashSet;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashSet;->clear()V

    .line 837
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/misc/stats-service"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_c6

    .line 838
    array-length v4, v3

    if-lez v4, :cond_c6

    const/4 v4, 0x0

    .line 839
    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 840
    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_c6

    .line 841
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmDeletedFiles(Lcom/android/server/stats/StatsCompanionService;)Ljava/util/HashMap;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v3, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 848
    :cond_c6
    iget-object v1, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->mReceiversToUnregister:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_cc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/BroadcastReceiver;

    .line 849
    iget-object v3, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {v3}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$fgetmContext(Lcom/android/server/stats/StatsCompanionService;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_cc

    .line 855
    :cond_e2
    iget-object v1, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->mStatsd:Landroid/os/IStatsd;

    invoke-static {}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$sfgetsStatsd()Landroid/os/IStatsd;

    move-result-object v2

    if-ne v1, v2, :cond_ef

    .line 856
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService$StatsdDeathRecipient;->this$0:Lcom/android/server/stats/StatsCompanionService;

    invoke-static {p0}, Lcom/android/server/stats/StatsCompanionService;->-$$Nest$mstatsdNotReadyLocked(Lcom/android/server/stats/StatsCompanionService;)V

    .line 858
    :cond_ef
    monitor-exit v0

    return-void

    :goto_f1
    monitor-exit v0
    :try_end_f2
    .catchall {:try_start_c .. :try_end_f2} :catchall_3e

    throw p0
.end method
