.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;
.super Ljava/lang/Object;
.source "MdnsDiscoveryManager.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$SocketCreationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleRegisterListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

.field final synthetic val$listener:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

.field final synthetic val$searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

.field final synthetic val$serviceType:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$kBHGIvZHOh2McICqS8L2h8w7B8E(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->lambda$onSocketDestroyed$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)V
    .registers 5

    .line 212
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$serviceType:Ljava/lang/String;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$listener:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onSocketDestroyed$0(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V
    .registers 2

    .line 242
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$mhandleRemoveCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    return-void
.end method


# virtual methods
.method public onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 8

    .line 249
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$serviceType:Ljava/lang/String;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$listener:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    const/4 v5, 0x1

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$mstartServiceSearchIfApplicable(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Z)V

    return-void
.end method

.method public onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 8

    .line 215
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$serviceType:Ljava/lang/String;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$listener:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    const/4 v5, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$mstartServiceSearchIfApplicable(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Z)V

    return-void
.end method

.method public onSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 4

    .line 226
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$fgetdiscoveryExecutor(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->ensureRunningOnHandlerThread()V

    .line 227
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$fgetperSocketServiceTypeClients(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->val$serviceType:Ljava/lang/String;

    .line 228
    invoke-virtual {v0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->get(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;

    move-result-object p1

    if-nez p1, :cond_18

    goto :goto_59

    .line 231
    :cond_18
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->notifySocketDestroyed()V

    .line 232
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$fgetexecutorProvider(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;->shutdownExecutorService(Ljava/util/concurrent/ScheduledExecutorService;)V

    .line 233
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$fgetperSocketServiceTypeClients(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$PerSocketServiceTypeClients;->remove(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)V

    .line 238
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$fgetmdnsFeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isCachedServicesRemovalEnabled()Z

    move-result v0

    if-eqz v0, :cond_59

    .line 240
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getCacheKey()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    move-result-object p1

    .line 241
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$fgetdiscoveryExecutor(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->-$$Nest$fgetmdnsFeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object p0

    .line 243
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->getCachedServicesRetentionTime()J

    move-result-wide p0

    .line 241
    invoke-virtual {v0, v1, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->executeDelayed(Ljava/lang/Runnable;J)V

    :cond_59
    :goto_59
    return-void
.end method
