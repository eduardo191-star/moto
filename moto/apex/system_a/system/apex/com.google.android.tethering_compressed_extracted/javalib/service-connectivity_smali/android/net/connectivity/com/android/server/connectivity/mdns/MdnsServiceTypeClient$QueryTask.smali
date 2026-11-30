.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;
.super Ljava/lang/Object;
.source "MdnsServiceTypeClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "QueryTask"
.end annotation


# instance fields
.field private final existingServices:Ljava/util/List;

.field private final onlyUseIpv6OnIpv6OnlyNetworks:Z

.field private final sendDiscoveryQueries:Z

.field private final servicesToResolve:Ljava/util/List;

.field private final socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

.field private final subtypes:Ljava/util/List;

.field private final taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;Ljava/util/Collection;Ljava/util/Collection;ZLjava/util/Collection;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 11

    .line 1092
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1081
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->servicesToResolve:Ljava/util/List;

    .line 1082
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->subtypes:Ljava/util/List;

    .line 1084
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->existingServices:Ljava/util/List;

    .line 1093
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    .line 1094
    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1095
    invoke-interface {v0, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1096
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->sendDiscoveryQueries:Z

    .line 1097
    invoke-interface {v1, p6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1098
    iput-boolean p7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    .line 1099
    iput-object p8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 1106
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsocketClient(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetserviceType(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->subtypes:Ljava/util/List;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-boolean v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    iget-boolean v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->sendDiscoveryQueries:Z

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->servicesToResolve:Ljava/util/List;

    iget-object v9, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetclock(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object v9

    iget-object v10, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v10

    iget-object v11, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetdependencies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    move-result-object v11

    iget-object v12, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->existingServices:Ljava/util/List;

    iget-object v13, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetfeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v13

    .line 1120
    invoke-virtual {v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isQueryWithKnownAnswerEnabled()Z

    move-result v13

    invoke-direct/range {v0 .. v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/lang/String;Ljava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;ZZLjava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;Ljava/util/Collection;Z)V

    .line 1121
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/EnqueueMdnsQueryCallable;->call()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    move-result-object v0
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3f} :catch_40

    goto :goto_62

    :catch_40
    move-exception v0

    .line 1123
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetsharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v1

    const-string v2, ","

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->subtypes:Ljava/util/List;

    .line 1124
    invoke-static {v2, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 1123
    const-string v3, "Failed to run EnqueueMdnsQueryCallable for subtype: %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1125
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->taskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;->createFailedQueryResult(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;

    move-result-object v0

    .line 1127
    :goto_62
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgetdependencies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgethandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/os/Handler;

    move-result-object v2

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->-$$Nest$fgethandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/os/Handler;

    move-result-object p0

    const/4 v3, 0x2

    invoke-virtual {p0, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->sendMessage(Landroid/os/Handler;Landroid/os/Message;)V

    return-void
.end method
