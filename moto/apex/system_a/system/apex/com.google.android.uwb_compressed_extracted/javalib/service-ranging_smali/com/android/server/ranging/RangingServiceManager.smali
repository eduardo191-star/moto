.class public final Lcom/android/server/ranging/RangingServiceManager;
.super Ljava/lang/Object;
.source "RangingServiceManager.java"

# interfaces
.implements Landroid/app/ActivityManager$OnUidImportanceListener;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mAdapterExecutor:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

.field final mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

.field final mNonPrivilegedUidToSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

.field private final mSessions:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$247zY9eafn8XrZhS1XGz9N_iits(Ljava/lang/Integer;)Ljava/util/List;
    .registers 1

    .line 504
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$4PkKdulJS0dlhRyg11Kz-AFs_Es(Lcom/android/server/ranging/session/RangingSession;Z)V
    .registers 2

    .line 143
    invoke-interface {p0, p1}, Lcom/android/server/ranging/session/RangingSession;->appForegroundStateUpdated(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAdapterExecutor(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mAdapterExecutor:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/RangingServiceManager;)Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingTaskManager(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSessions(Lcom/android/server/ranging/RangingServiceManager;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/RangingServiceManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 76
    const-class v0, Lcom/android/server/ranging/RangingServiceManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/RangingServiceManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/ranging/RangingInjector;Landroid/app/ActivityManager;Landroid/os/Looper;)V
    .registers 6

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    .line 110
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mNonPrivilegedUidToSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 112
    new-instance v0, Lcom/android/server/uwb/util/LruList;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/android/server/uwb/util/LruList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

    .line 118
    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 119
    iput-object p2, p0, Lcom/android/server/ranging/RangingServiceManager;->mActivityManager:Landroid/app/ActivityManager;

    .line 120
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors;->listeningDecorator(Ljava/util/concurrent/ExecutorService;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager;->mAdapterExecutor:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    .line 121
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 122
    new-instance p1, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    invoke-direct {p1, p0, p3}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;-><init>(Lcom/android/server/ranging/RangingServiceManager;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    .line 123
    invoke-direct {p0}, Lcom/android/server/ranging/RangingServiceManager;->registerUidImportanceTransitions()V

    return-void
.end method

.method private registerUidImportanceTransitions()V
    .registers 3

    .line 149
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mActivityManager:Landroid/app/ActivityManager;

    const/16 v1, 0x7d

    invoke-virtual {v0, p0, v1}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    return-void
.end method


# virtual methods
.method public addRawPeer(Landroid/ranging/SessionHandle;Landroid/ranging/raw/RawResponderRangingConfig;)V
    .registers 5

    .line 176
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 177
    sget-object p0, Lcom/android/server/ranging/RangingServiceManager;->TAG:Ljava/lang/String;

    const-string p1, "Failed to add peer. Ranging session not found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 180
    :cond_10
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;

    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    .line 181
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/ranging/session/RangingSession;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p1, v1}, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;-><init>(Landroid/ranging/raw/RawResponderRangingConfig;Lcom/android/server/ranging/session/RangingSession;Landroid/ranging/RangingDevice;)V

    .line 182
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    sget-object p1, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_ADD_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    invoke-virtual {p0, p1, v0}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->enqueueTask(Lcom/android/server/ranging/RangingServiceManager$RangingTask;Ljava/lang/Object;)V

    return-void
.end method

.method public deviceOobClosed(Landroid/ranging/oob/OobHandle;)V
    .registers 2

    .line 246
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getOobController()Lcom/android/server/ranging/oob/OobController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/OobController;->handleOobClosed(Landroid/ranging/oob/OobHandle;)V

    return-void
.end method

.method public deviceOobDisconnected(Landroid/ranging/oob/OobHandle;)V
    .registers 2

    .line 228
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getOobController()Lcom/android/server/ranging/oob/OobController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/OobController;->handleOobDeviceDisconnected(Landroid/ranging/oob/OobHandle;)V

    return-void
.end method

.method public deviceOobReconnected(Landroid/ranging/oob/OobHandle;)V
    .registers 2

    .line 237
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getOobController()Lcom/android/server/ranging/oob/OobController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/OobController;->handleOobDeviceReconnected(Landroid/ranging/oob/OobHandle;)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 526
    const-string v0, "---- Dump of RangingServiceManager ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 527
    const-string v1, "Active sessions: "

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 528
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/RangingSession;

    .line 529
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/ranging/session/RangingSession;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_14

    .line 531
    :cond_24
    const-string v1, "Recently closed sessions: "

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 532
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager;->mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

    invoke-virtual {v1}, Lcom/android/server/uwb/util/LruList;->getEntries()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_33
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/RangingSession;

    .line 533
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/ranging/session/RangingSession;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_33

    .line 535
    :cond_43
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 536
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/ranging/CapabilitiesProvider;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public onUidImportance(II)V
    .registers 7

    .line 128
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mNonPrivilegedUidToSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v0

    .line 129
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager;->mNonPrivilegedUidToSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_15

    .line 132
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    goto :goto_47

    .line 135
    :cond_15
    invoke-static {p2}, Lcom/android/server/ranging/RangingInjector;->isNonExistentAppOrService(I)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 136
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mNonPrivilegedUidToSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    monitor-exit v0

    return-void

    .line 140
    :cond_26
    invoke-static {p2}, Lcom/android/server/ranging/RangingInjector;->isForegroundAppOrServiceImportance(I)Z

    move-result p1

    .line 141
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/session/RangingSession;

    .line 142
    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    new-instance v3, Lcom/android/server/ranging/RangingServiceManager$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p1}, Lcom/android/server/ranging/RangingServiceManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/session/RangingSession;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2e

    .line 145
    :cond_45
    monitor-exit v0

    return-void

    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_3 .. :try_end_48} :catchall_13

    throw p0
.end method

.method public oobDataReceived(Landroid/ranging/oob/OobHandle;[B)V
    .registers 3

    .line 219
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getOobController()Lcom/android/server/ranging/oob/OobController;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/ranging/oob/OobController;->handleOobDataReceived(Landroid/ranging/oob/OobHandle;[B)V

    return-void
.end method

.method public reconfigureInterval(Landroid/ranging/SessionHandle;I)V
    .registers 5

    .line 196
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 197
    sget-object v0, Lcom/android/server/ranging/RangingServiceManager;->TAG:Ljava/lang/String;

    const-string v1, "Failed to reconfigure ranging interval. Ranging session not found"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    :cond_f
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    sget-object v1, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_RECONFIGURE_INTERVAL:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    .line 200
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 199
    invoke-virtual {v0, v1, p0, p2}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->enqueueTask(Lcom/android/server/ranging/RangingServiceManager$RangingTask;Ljava/lang/Object;I)V

    return-void
.end method

.method public registerCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
    .registers 4

    .line 154
    sget-object v0, Lcom/android/server/ranging/RangingServiceManager;->TAG:Ljava/lang/String;

    const-string v1, "Registering ranging capabilities callback"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 156
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object p0

    .line 157
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/CapabilitiesProvider;->registerCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V

    return-void
.end method

.method public registerOobSendDataListener(Landroid/ranging/oob/IOobSendDataListener;)V
    .registers 2

    .line 255
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getOobController()Lcom/android/server/ranging/oob/OobController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/OobController;->registerDataSender(Landroid/ranging/oob/IOobSendDataListener;)V

    return-void
.end method

.method public removePeer(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V
    .registers 5

    .line 186
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 187
    sget-object p0, Lcom/android/server/ranging/RangingServiceManager;->TAG:Ljava/lang/String;

    const-string p1, "Failed to remove peer. Ranging session not found"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 190
    :cond_10
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;

    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/ranging/session/RangingSession;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, p2}, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;-><init>(Landroid/ranging/raw/RawResponderRangingConfig;Lcom/android/server/ranging/session/RangingSession;Landroid/ranging/RangingDevice;)V

    .line 192
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    sget-object p1, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_REMOVE_DEVICE:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    invoke-virtual {p0, p1, v0}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->enqueueTask(Lcom/android/server/ranging/RangingServiceManager$RangingTask;Ljava/lang/Object;)V

    return-void
.end method

.method public startRanging(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Landroid/ranging/RangingPreference;Landroid/ranging/IRangingCallbacks;)V
    .registers 6

    .line 170
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Landroid/ranging/RangingPreference;Landroid/ranging/IRangingCallbacks;)V

    .line 172
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    sget-object p1, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_START_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    invoke-virtual {p0, p1, v0}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->enqueueTask(Lcom/android/server/ranging/RangingServiceManager$RangingTask;Ljava/lang/Object;)V

    return-void
.end method

.method public startSession(Landroid/ranging/RangingConfig;Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;Lcom/android/server/ranging/session/RangingSession;)V
    .registers 8

    .line 499
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-static {p2}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;

    move-result-object v1

    .line 500
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/RangingInjector;->getAnyNonPrivilegedAppInAttributionSource(Landroid/content/AttributionSource;)Landroid/content/AttributionSource;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 502
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager;->mNonPrivilegedUidToSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v1

    .line 503
    :try_start_f
    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager;->mNonPrivilegedUidToSessionsTable:Ljava/util/concurrent/ConcurrentHashMap;

    .line 504
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v3, Lcom/android/server/ranging/RangingServiceManager$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/server/ranging/RangingServiceManager$$ExternalSyntheticLambda1;-><init>()V

    .line 503
    invoke-virtual {v2, v0, v3}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 505
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 506
    monitor-exit v1

    goto :goto_2c

    :catchall_29
    move-exception p0

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_29

    throw p0

    .line 508
    :cond_2c
    :goto_2c
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    invoke-static {p2}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object p2

    invoke-interface {p0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    invoke-interface {p3, p1}, Lcom/android/server/ranging/session/RangingSession;->start(Landroid/ranging/RangingConfig;)V

    return-void
.end method

.method public stopRanging(Landroid/ranging/SessionHandle;)V
    .registers 3

    .line 204
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager;->mSessions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/ranging/session/RangingSession;

    if-nez p1, :cond_12

    .line 206
    sget-object p0, Lcom/android/server/ranging/RangingServiceManager;->TAG:Ljava/lang/String;

    const-string p1, "stopRanging for nonexistent session"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 209
    :cond_12
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingTaskManager:Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    sget-object v0, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->TASK_STOP_RANGING:Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    invoke-virtual {p0, v0, p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->enqueueTask(Lcom/android/server/ranging/RangingServiceManager$RangingTask;Ljava/lang/Object;)V

    return-void
.end method

.method public unregisterCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V
    .registers 2

    .line 161
    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 162
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object p0

    .line 163
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/CapabilitiesProvider;->unregisterCapabilitiesCallback(Landroid/ranging/IRangingCapabilitiesCallback;)V

    return-void
.end method
