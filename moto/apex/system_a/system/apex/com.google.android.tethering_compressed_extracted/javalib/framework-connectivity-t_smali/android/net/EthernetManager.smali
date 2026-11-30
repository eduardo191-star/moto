.class public Landroid/net/EthernetManager;
.super Ljava/lang/Object;
.source "EthernetManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/EthernetManager$Listener;,
        Landroid/net/EthernetManager$InterfaceStateListener;,
        Landroid/net/EthernetManager$TetheredInterfaceCallback;,
        Landroid/net/EthernetManager$TetheredInterfaceRequest;,
        Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;,
        Landroid/net/EthernetManager$TestInterfaceMode;,
        Landroid/net/EthernetManager$ListenerFlag;,
        Landroid/net/EthernetManager$Role;,
        Landroid/net/EthernetManager$InterfaceState;
    }
.end annotation


# static fields
.field public static final blacklist ETHERNET_STATE_DISABLED:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist ETHERNET_STATE_ENABLED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist LISTENER_FLAG_DEFAULT:I = 0x0

.field public static final blacklist LISTENER_FLAG_INCLUDE_NCM:I = 0x1

.field public static final blacklist ROLE_CLIENT:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist ROLE_NONE:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist ROLE_SERVER:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist STATE_ABSENT:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist STATE_LINK_DOWN:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field public static final blacklist STATE_LINK_UP:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end field

.field private static final greylist-max-o TAG:Ljava/lang/String; = "EthernetManager"

.field public static final blacklist TEST_INTERFACE_MODE_ETHERNET:I = 0x1

.field public static final blacklist TEST_INTERFACE_MODE_NCM:I = 0x2

.field public static final blacklist TEST_INTERFACE_MODE_NONE:I


# instance fields
.field private final blacklist mIfaceServiceListeners:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/net/EthernetManager$InterfaceStateListener;",
            "Landroid/net/IEthernetServiceListener;",
            ">;"
        }
    .end annotation
.end field

.field final blacklist mListenerLock:Ljava/lang/Object;

.field private final greylist-max-o mService:Landroid/net/IEthernetManager;

.field private final blacklist mStateServiceListeners:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/util/function/IntConsumer;",
            "Landroid/net/IEthernetServiceListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor greylist-max-o <init>(Landroid/content/Context;Landroid/net/IEthernetManager;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/IEthernetManager;

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/EthernetManager;->mIfaceServiceListeners:Landroid/util/ArrayMap;

    .line 59
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/EthernetManager;->mStateServiceListeners:Landroid/util/ArrayMap;

    .line 62
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/EthernetManager;->mListenerLock:Ljava/lang/Object;

    .line 184
    iput-object p2, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    .line 185
    return-void
.end method

.method private blacklist addServiceListener(Landroid/net/IEthernetServiceListener;I)V
    .registers 5
    .param p1, "listener"    # Landroid/net/IEthernetServiceListener;
    .param p2, "flags"    # I

    .line 339
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IEthernetManager;->addListener(Landroid/net/IEthernetServiceListener;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 342
    nop

    .line 344
    return-void

    .line 340
    :catch_7
    move-exception v0

    .line 341
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private blacklist makeNetworkInterfaceOutcomeReceiver(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/String;",
            "Landroid/net/EthernetNetworkManagementException;",
            ">;)",
            "Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;"
        }
    .end annotation

    .line 561
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/String;Landroid/net/EthernetNetworkManagementException;>;"
    if-eqz p2, :cond_7

    .line 562
    const-string v0, "Pass a non-null executor, or a null callback"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 565
    :cond_7
    if-nez p2, :cond_b

    .line 566
    const/4 v0, 0x0

    .local v0, "proxy":Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;
    goto :goto_10

    .line 568
    .end local v0    # "proxy":Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;
    :cond_b
    new-instance v0, Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;

    invoke-direct {v0, p1, p2}, Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;-><init>(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 570
    .restart local v0    # "proxy":Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;
    :goto_10
    return-object v0
.end method

.method private blacklist maybeRemoveServiceListener(Landroid/net/IEthernetServiceListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/IEthernetServiceListener;

    .line 375
    if-nez p1, :cond_3

    return-void

    .line 378
    :cond_3
    :try_start_3
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0, p1}, Landroid/net/IEthernetManager;->removeListener(Landroid/net/IEthernetServiceListener;)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_a

    .line 381
    nop

    .line 382
    return-void

    .line 379
    :catch_a
    move-exception v0

    .line 380
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method


# virtual methods
.method public blacklist addEthernetStateListener(Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Ljava/util/function/IntConsumer;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 732
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 733
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 734
    new-instance v0, Landroid/net/EthernetManager$3;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/EthernetManager$3;-><init>(Landroid/net/EthernetManager;Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V

    .line 744
    .local v0, "serviceListener":Landroid/net/IEthernetServiceListener$Stub;
    iget-object v1, p0, Landroid/net/EthernetManager;->mListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 745
    const/4 v2, 0x0

    :try_start_f
    invoke-direct {p0, v0, v2}, Landroid/net/EthernetManager;->addServiceListener(Landroid/net/IEthernetServiceListener;I)V

    .line 746
    iget-object v2, p0, Landroid/net/EthernetManager;->mStateServiceListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 747
    monitor-exit v1

    .line 748
    return-void

    .line 747
    :catchall_19
    move-exception v2

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_19

    throw v2
.end method

.method public blacklist addInterfaceStateListener(Ljava/util/concurrent/Executor;Landroid/net/EthernetManager$InterfaceStateListener;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/EthernetManager$InterfaceStateListener;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 284
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/EthernetManager;->addInterfaceStateListener(Ljava/util/concurrent/Executor;Landroid/net/EthernetManager$InterfaceStateListener;I)V

    .line 285
    return-void
.end method

.method public blacklist addInterfaceStateListener(Ljava/util/concurrent/Executor;Landroid/net/EthernetManager$InterfaceStateListener;I)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/net/EthernetManager$InterfaceStateListener;
    .param p3, "flags"    # I

    .line 314
    if-eqz p2, :cond_19

    if-eqz p1, :cond_19

    .line 318
    new-instance v0, Landroid/net/EthernetManager$1;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/EthernetManager$1;-><init>(Landroid/net/EthernetManager;Ljava/util/concurrent/Executor;Landroid/net/EthernetManager$InterfaceStateListener;)V

    .line 329
    .local v0, "serviceListener":Landroid/net/IEthernetServiceListener$Stub;
    iget-object v1, p0, Landroid/net/EthernetManager;->mListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 330
    :try_start_c
    invoke-direct {p0, v0, p3}, Landroid/net/EthernetManager;->addServiceListener(Landroid/net/IEthernetServiceListener;I)V

    .line 331
    iget-object v2, p0, Landroid/net/EthernetManager;->mIfaceServiceListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    monitor-exit v1

    .line 333
    return-void

    .line 332
    :catchall_16
    move-exception v2

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_16

    throw v2

    .line 315
    .end local v0    # "serviceListener":Landroid/net/IEthernetServiceListener$Stub;
    :cond_19
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "listener and executor must not be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-r addListener(Landroid/net/EthernetManager$Listener;)V
    .registers 3
    .param p1, "listener"    # Landroid/net/EthernetManager$Listener;

    .line 248
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/net/EthernetManager;->addListener(Landroid/net/EthernetManager$Listener;Ljava/util/concurrent/Executor;)V

    .line 249
    return-void
.end method

.method public greylist-max-r addListener(Landroid/net/EthernetManager$Listener;Ljava/util/concurrent/Executor;)V
    .registers 3
    .param p1, "listener"    # Landroid/net/EthernetManager$Listener;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;

    .line 262
    invoke-virtual {p0, p2, p1}, Landroid/net/EthernetManager;->addInterfaceStateListener(Ljava/util/concurrent/Executor;Landroid/net/EthernetManager$InterfaceStateListener;)V

    .line 263
    return-void
.end method

.method public whitelist disableInterface(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "iface"    # Ljava/lang/String;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/String;",
            "Landroid/net/EthernetNetworkManagementException;",
            ">;)V"
        }
    .end annotation

    .line 683
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/String;Landroid/net/EthernetNetworkManagementException;>;"
    const-string v0, "iface must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 684
    invoke-direct {p0, p2, p3}, Landroid/net/EthernetManager;->makeNetworkInterfaceOutcomeReceiver(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;

    move-result-object v0

    .line 687
    .local v0, "proxy":Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;
    :try_start_9
    iget-object v1, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v1, p1, v0}, Landroid/net/IEthernetManager;->disableInterface(Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_10

    .line 690
    nop

    .line 691
    return-void

    .line 688
    :catch_10
    move-exception v1

    .line 689
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public whitelist enableInterface(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "iface"    # Ljava/lang/String;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/String;",
            "Landroid/net/EthernetNetworkManagementException;",
            ">;)V"
        }
    .end annotation

    .line 647
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/String;Landroid/net/EthernetNetworkManagementException;>;"
    const-string v0, "iface must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 648
    invoke-direct {p0, p2, p3}, Landroid/net/EthernetManager;->makeNetworkInterfaceOutcomeReceiver(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;

    move-result-object v0

    .line 651
    .local v0, "proxy":Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;
    :try_start_9
    iget-object v1, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v1, p1, v0}, Landroid/net/IEthernetManager;->enableInterface(Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_10

    .line 654
    nop

    .line 655
    return-void

    .line 652
    :catch_10
    move-exception v1

    .line 653
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public greylist-max-r getAvailableInterfaces()[Ljava/lang/String;
    .registers 3

    .line 353
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0}, Landroid/net/IEthernetManager;->getAvailableInterfaces()[Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 354
    :catch_7
    move-exception v0

    .line 355
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-r getConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 4
    .param p1, "iface"    # Ljava/lang/String;

    .line 195
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0, p1}, Landroid/net/IEthernetManager;->getConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 196
    :catch_7
    move-exception v0

    .line 197
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getInterfaceList()Ljava/util/List;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 776
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0}, Landroid/net/IEthernetManager;->getInterfaceList()Ljava/util/List;

    move-result-object v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 777
    :catch_7
    move-exception v0

    .line 778
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public greylist-max-r isAvailable()Z
    .registers 2

    .line 220
    invoke-virtual {p0}, Landroid/net/EthernetManager;->getAvailableInterfaces()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public greylist-max-r isAvailable(Ljava/lang/String;)Z
    .registers 4
    .param p1, "iface"    # Ljava/lang/String;

    .line 232
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0, p1}, Landroid/net/IEthernetManager;->isAvailable(Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    .line 233
    :catch_7
    move-exception v0

    .line 234
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist removeEthernetStateListener(Ljava/util/function/IntConsumer;)V
    .registers 4
    .param p1, "listener"    # Ljava/util/function/IntConsumer;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 760
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 761
    iget-object v0, p0, Landroid/net/EthernetManager;->mListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 762
    :try_start_6
    iget-object v1, p0, Landroid/net/EthernetManager;->mStateServiceListeners:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/IEthernetServiceListener;

    invoke-direct {p0, v1}, Landroid/net/EthernetManager;->maybeRemoveServiceListener(Landroid/net/IEthernetServiceListener;)V

    .line 763
    monitor-exit v0

    .line 764
    return-void

    .line 763
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_6 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public blacklist removeInterfaceStateListener(Landroid/net/EthernetManager$InterfaceStateListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/EthernetManager$InterfaceStateListener;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 367
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    iget-object v0, p0, Landroid/net/EthernetManager;->mListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 369
    :try_start_6
    iget-object v1, p0, Landroid/net/EthernetManager;->mIfaceServiceListeners:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/IEthernetServiceListener;

    invoke-direct {p0, v1}, Landroid/net/EthernetManager;->maybeRemoveServiceListener(Landroid/net/IEthernetServiceListener;)V

    .line 370
    monitor-exit v0

    .line 371
    return-void

    .line 370
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_6 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public greylist-max-r removeListener(Landroid/net/EthernetManager$Listener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/EthernetManager$Listener;

    .line 392
    if-eqz p1, :cond_6

    .line 395
    invoke-virtual {p0, p1}, Landroid/net/EthernetManager;->removeInterfaceStateListener(Landroid/net/EthernetManager$InterfaceStateListener;)V

    .line 396
    return-void

    .line 393
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "listener must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist requestTetheredInterface(Ljava/util/concurrent/Executor;Landroid/net/EthernetManager$TetheredInterfaceCallback;)Landroid/net/EthernetManager$TetheredInterfaceRequest;
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/EthernetManager$TetheredInterfaceCallback;

    .line 508
    const-string v0, "Callback must be non-null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 509
    const-string v0, "Executor must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 510
    new-instance v0, Landroid/net/EthernetManager$2;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/EthernetManager$2;-><init>(Landroid/net/EthernetManager;Ljava/util/concurrent/Executor;Landroid/net/EthernetManager$TetheredInterfaceCallback;)V

    .line 523
    .local v0, "cbInternal":Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;
    :try_start_f
    iget-object v1, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v1, v0}, Landroid/net/IEthernetManager;->requestTetheredInterface(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_14} :catch_1e

    .line 526
    nop

    .line 527
    new-instance v1, Landroid/net/EthernetManager$TetheredInterfaceRequest;

    iget-object v2, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, Landroid/net/EthernetManager$TetheredInterfaceRequest;-><init>(Landroid/net/IEthernetManager;Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Landroid/net/EthernetManager-IA;)V

    return-object v1

    .line 524
    :catch_1e
    move-exception v1

    .line 525
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method public greylist-max-r setConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    .registers 5
    .param p1, "iface"    # Ljava/lang/String;
    .param p2, "config"    # Landroid/net/IpConfiguration;

    .line 208
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0, p1, p2}, Landroid/net/IEthernetManager;->setConfiguration(Ljava/lang/String;Landroid/net/IpConfiguration;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 211
    nop

    .line 212
    return-void

    .line 209
    :catch_7
    move-exception v0

    .line 210
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setEthernetEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 707
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0, p1}, Landroid/net/IEthernetManager;->setEthernetEnabled(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 710
    nop

    .line 711
    return-void

    .line 708
    :catch_7
    move-exception v0

    .line 709
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setIncludeTestInterfaces(I)V
    .registers 4
    .param p1, "mode"    # I

    .line 431
    :try_start_0
    iget-object v0, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v0, p1}, Landroid/net/IEthernetManager;->setIncludeTestInterfaces(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 434
    nop

    .line 435
    return-void

    .line 432
    :catch_7
    move-exception v0

    .line 433
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setIncludeTestInterfaces(Z)V
    .registers 3
    .param p1, "include"    # Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 445
    if-eqz p1, :cond_4

    .line 446
    const/4 v0, 0x3

    goto :goto_5

    .line 447
    :cond_4
    const/4 v0, 0x0

    :goto_5
    nop

    .line 448
    .local v0, "mode":I
    invoke-virtual {p0, v0}, Landroid/net/EthernetManager;->setIncludeTestInterfaces(I)V

    .line 449
    return-void
.end method

.method public whitelist updateConfiguration(Ljava/lang/String;Landroid/net/EthernetNetworkUpdateRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p1, "iface"    # Ljava/lang/String;
    .param p2, "request"    # Landroid/net/EthernetNetworkUpdateRequest;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/net/EthernetNetworkUpdateRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/String;",
            "Landroid/net/EthernetNetworkManagementException;",
            ">;)V"
        }
    .end annotation

    .line 610
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/String;Landroid/net/EthernetNetworkManagementException;>;"
    const-string v0, "iface must be non-null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 611
    const-string v0, "request must be non-null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 612
    invoke-direct {p0, p3, p4}, Landroid/net/EthernetManager;->makeNetworkInterfaceOutcomeReceiver(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;

    move-result-object v0

    .line 615
    .local v0, "proxy":Landroid/net/EthernetManager$NetworkInterfaceOutcomeReceiver;
    :try_start_e
    iget-object v1, p0, Landroid/net/EthernetManager;->mService:Landroid/net/IEthernetManager;

    invoke-interface {v1, p1, p2, v0}, Landroid/net/IEthernetManager;->updateConfiguration(Ljava/lang/String;Landroid/net/EthernetNetworkUpdateRequest;Landroid/net/connectivity/android/net/INetworkInterfaceOutcomeReceiver;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_13} :catch_15

    .line 618
    nop

    .line 619
    return-void

    .line 616
    :catch_15
    move-exception v1

    .line 617
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method
