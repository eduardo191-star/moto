.class public Landroid/net/connectivity/com/android/server/NsdService;
.super Landroid/net/nsd/INsdManager$Stub;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;,
        Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;,
        Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;,
        Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;,
        Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;,
        Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;,
        Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;,
        Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;,
        Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;,
        Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;,
        Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;,
        Landroid/net/connectivity/com/android/server/NsdService$Dependencies;,
        Landroid/net/connectivity/com/android/server/NsdService$PickerListener;,
        Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;,
        Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;,
        Landroid/net/connectivity/com/android/server/NsdService$ResolutionListener;,
        Landroid/net/connectivity/com/android/server/NsdService$ServiceInfoListener;,
        Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;,
        Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;,
        Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;,
        Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;,
        Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;,
        Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;,
        Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;,
        Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;,
        Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;
    }
.end annotation


# static fields
.field public static final DBG:Z

.field static final DEFAULT_RUNNING_APP_ACTIVE_IMPORTANCE_CUTOFF:I = 0x64

.field private static final LOGGER:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field static final MDNS_CONFIG_RUNNING_APP_ACTIVE_IMPORTANCE_CUTOFF:Ljava/lang/String; = "mdns_config_running_app_active_importance_cutoff"

.field static final NO_TRANSACTION:I = -0x1


# instance fields
.field private final mAdvertiser:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

.field private final mCleanupDelayMs:J

.field private mClientNumberId:I

.field private final mClients:Ljava/util/HashMap;

.field private final mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

.field private final mEnablePicker:Z

.field private final mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

.field private mHeldMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

.field private mIsDaemonStarted:Z

.field private mIsMonitoringSocketsStarted:Z

.field private mLegacyClientCount:I

.field private final mMDnsEventCallback:Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;

.field private final mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

.field private final mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final mMdnsSocketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

.field private final mMdnsSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

.field private final mOffloadEngines:Landroid/os/RemoteCallbackList;

.field private final mPermissionManager:Landroid/permission/PermissionManager;

.field private final mRunningAppActiveImportanceCutoff:I

.field private final mRunningAppActiveUids:Landroid/util/ArraySet;

.field private final mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

.field private mUniqueId:I

.field private final mWifiLockRequiredNetworks:Landroid/util/ArraySet;


# direct methods
.method public static synthetic $r8$lambda$3Jag2TT2jOTI69vBeu9tRENkRHo(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$NkEY1O23f7gXWjUiEzDLmMN5AFM(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->lambda$dump$3(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$u6MgbepUSJOQIefwX5hlUdHgPHs(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->lambda$dump$2(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zK3KrHctRNow3Sg4bND1xgxdTzY(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->lambda$new$1()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAdvertiser(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mAdvertiser:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMdnsDiscoveryManager(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceLogs(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTransactionIdToClientInfoMap(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiLockRequiredNetworks(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/util/ArraySet;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mWifiLockRequiredNetworks:Landroid/util/ArraySet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mbuildNsdServiceInfoFromMdnsEvent(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/NsdService;->buildNsdServiceInfoFromMdnsEvent(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckDataDeliveryPermissions(Landroid/net/connectivity/com/android/server/NsdService;II)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->checkDataDeliveryPermissions(II)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mfinishDataDelivery(Landroid/net/connectivity/com/android/server/NsdService;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->finishDataDelivery(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetLocalNetworkPermissionError(Landroid/net/connectivity/com/android/server/NsdService;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->getLocalNetworkPermissionError()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleDaemonCleanup(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->handleDaemonCleanup()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleDaemonStartup(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->handleDaemonStartup(Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleDiscoverServices(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleDiscoverServices(ILandroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleInjectProxyOffloadEngineResponse(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->handleInjectProxyOffloadEngineResponse(Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleMDnsServiceEvent(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/Object;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceEvent(IILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleMdnsDiscoveryManagerEvent(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/Object;)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/NsdService;->handleMdnsDiscoveryManagerEvent(IILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleRegisterClient(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleRegisterClient(ILandroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRegisterOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->handleRegisterOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRegisterService(Landroid/net/connectivity/com/android/server/NsdService;IZLandroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/NsdService;->handleRegisterService(IZLandroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRegisterServiceCallback(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleRegisterServiceCallback(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleResolveService(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleResolveService(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleStopDiscovery(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleStopDiscovery(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleStopResolution(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleStopResolution(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUidImportanceChanged(Landroid/net/connectivity/com/android/server/NsdService;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleUidImportanceChanged(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUnregisterClient(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->handleUnregisterClient(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUnregisterOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/android/net/nsd/IOffloadEngine;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->handleUnregisterOffloadEngine(Landroid/net/connectivity/android/net/nsd/IOffloadEngine;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUnregisterService(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleUnregisterService(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUnregisterServiceCallback(Landroid/net/connectivity/com/android/server/NsdService;ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->handleUnregisterServiceCallback(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhasFallbackPermission(Landroid/net/connectivity/com/android/server/NsdService;II)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->hasFallbackPermission(II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msendOffloadServiceInfosUpdate(Landroid/net/connectivity/com/android/server/NsdService;Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/NsdService;->sendOffloadServiceInfosUpdate(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/NsdService;->stopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopResolveService(Landroid/net/connectivity/com/android/server/NsdService;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->stopResolveService(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstopServiceDiscovery(Landroid/net/connectivity/com/android/server/NsdService;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->stopServiceDiscovery(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$munregisterService(Landroid/net/connectivity/com/android/server/NsdService;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->unregisterService(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateMulticastLock(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->updateMulticastLock()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 233
    const-string v0, "NsdService"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    .line 244
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "serviceDiscovery"

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(Ljava/lang/String;)V

    sput-object v0, Landroid/net/connectivity/com/android/server/NsdService;->LOGGER:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;J)V
    .registers 11

    .line 2413
    new-instance v5, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    invoke-direct {v5}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService;-><init>(Landroid/content/Context;Landroid/os/Looper;JLandroid/net/connectivity/com/android/server/NsdService$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;JLandroid/net/connectivity/com/android/server/NsdService$Dependencies;)V
    .registers 14

    .line 2417
    invoke-direct {p0}, Landroid/net/nsd/INsdManager$Stub;-><init>()V

    .line 265
    sget-object v6, Landroid/net/connectivity/com/android/server/NsdService;->LOGGER:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "NsdService"

    invoke-virtual {v6, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const/4 v1, 0x0

    .line 268
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsDaemonStarted:Z

    .line 269
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsMonitoringSocketsStarted:Z

    .line 274
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    .line 277
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    .line 284
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mWifiLockRequiredNetworks:Landroid/util/ArraySet;

    .line 286
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mRunningAppActiveUids:Landroid/util/ArraySet;

    const/4 v2, 0x1

    .line 292
    iput v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mUniqueId:I

    .line 294
    iput v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mLegacyClientCount:I

    .line 296
    iput v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClientNumberId:I

    .line 298
    new-instance v3, Landroid/os/RemoteCallbackList;

    invoke-direct {v3}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    .line 2418
    iput-wide p3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mCleanupDelayMs:J

    .line 2419
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    .line 2420
    new-instance p3, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    invoke-direct {p3, p0, p2}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/os/Looper;)V

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    .line 2421
    new-instance p4, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda0;

    invoke-direct {p4, p0}, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/NsdService;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2423
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p4

    const/4 v7, 0x0

    if-eqz p4, :cond_58

    move-object p4, v7

    goto :goto_60

    :cond_58
    const-class p4, Landroid/net/connectivity/android/net/nsd/MDnsManager;

    invoke-virtual {p1, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/net/connectivity/android/net/nsd/MDnsManager;

    :goto_60
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    .line 2424
    new-instance p4, Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;

    invoke-direct {p4, p3}, Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;)V

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsEventCallback:Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;

    .line 2425
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    .line 2426
    new-instance p4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    invoke-direct {p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;-><init>()V

    const-string v3, "nsd_force_disable_mdns_offload"

    .line 2427
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsMdnsOffloadFeatureEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "include_inet_address_records_in_probing"

    .line 2429
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIncludeInetAddressRecordsInProbing(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_expired_services_removal"

    .line 2431
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsExpiredServicesRemovalEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_limit_label_count"

    .line 2433
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsLabelCountLimitEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_known_answer_suppression"

    .line 2435
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsKnownAnswerSuppressionEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_unicast_reply_enabled"

    .line 2437
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsUnicastReplyEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_aggressive_query_mode"

    .line 2439
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsAggressiveQueryModeEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    .line 2441
    const-string v3, "com.android.tethering.flags.nsd_query_with_known_answer"

    invoke-virtual {p5, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {p4, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsQueryWithKnownAnswerEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    .line 2445
    invoke-virtual {p5, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {p4, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsAccurateDelayCallbackEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    .line 2447
    invoke-virtual {p5, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsOptimizedExpiredServiceRemovalEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_avoid_advertising_empty_txt_records"

    .line 2449
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setAvoidAdvertisingEmptyTxtRecords(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_cached_services_removal"

    .line 2451
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsCachedServicesRemovalEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_cached_services_retention_time"

    const/16 v4, 0x2710

    .line 2453
    invoke-virtual {p5, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->getDeviceConfigPropertyInt(Ljava/lang/String;I)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {p4, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setCachedServicesRetentionTime(J)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_use_short_hostnames"

    .line 2456
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsShortHostnamesEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_cache_flush_per_address_type"

    .line 2458
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsCacheFlushPerAddressTypeEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "nsd_ignore_temporary_ipv6_addresses"

    .line 2460
    invoke-virtual {p5, p1, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsIgnoreTemporaryIPv6AddressesEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v3, "com.android.tethering.mainline.beta.nsd_selective_mdns_response_offload"

    .line 2462
    invoke-virtual {p5, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {p4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsSelectiveMdnsResponseOffloadEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    .line 2466
    invoke-virtual {p5, p1}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isSupportTetheringAndP2pGoLocalAgent(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_128

    const-string v3, "com.android.tethering.flags.nsd_use_network_callback_for_local_networks"

    .line 2467
    invoke-virtual {p5, v3}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_128

    move v1, v2

    .line 2465
    :cond_128
    invoke-virtual {p4, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setUseNetworkCallbackForLocalNetworksEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    const-string v1, "com.android.tethering.flags.nsd_mdns_scan_offload"

    .line 2469
    invoke-virtual {p5, v1}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p4, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setIsMdnsScanOffloadEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/NsdService$1;-><init>(Landroid/net/connectivity/com/android/server/NsdService;)V

    .line 2471
    invoke-virtual {p4, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->setOverrideProvider(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    move-result-object p4

    .line 2485
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-result-object v5

    iput-object v5, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    .line 2486
    const-string p4, "com.android.tethering.flags.nsd_service_picker"

    invoke-virtual {p5, p4}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result p4

    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mEnablePicker:Z

    .line 2488
    const-string p4, "MdnsSocketProvider"

    .line 2489
    invoke-virtual {v6, p4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v3

    new-instance v4, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;

    invoke-direct {v4, p0, v7}, Landroid/net/connectivity/com/android/server/NsdService$SocketRequestMonitor;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V

    move-object v1, p1

    move-object v2, p2

    move-object v0, p5

    .line 2488
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->makeMdnsSocketProvider(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    move-result-object p4

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    .line 2496
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p4}, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V

    invoke-virtual {p3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2500
    const-string v1, "mdns_config_running_app_active_importance_cutoff"

    const/16 v2, 0x64

    invoke-virtual {p5, v1, v2}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->getDeviceConfigInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mRunningAppActiveImportanceCutoff:I

    .line 2503
    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    .line 2504
    new-instance v3, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;

    invoke-direct {v3, p0, p3, v7}, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/NsdService-IA;)V

    invoke-virtual {v2, v3, v1}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    .line 2507
    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;

    invoke-direct {v1, p0, v7}, Landroid/net/connectivity/com/android/server/NsdService$MdnsOffloadCallback;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 2508
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    const-string v3, "MdnsMultinetworkSocketClient"

    .line 2510
    invoke-virtual {v6, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v3

    invoke-direct {v2, p2, p4, v3, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsSocketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    move-object v4, v5

    move-object v5, v1

    .line 2511
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;-><init>()V

    const-string v3, "MdnsDiscoveryManager"

    .line 2512
    invoke-virtual {v6, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v3

    .line 2511
    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->makeMdnsDiscoveryManager(Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    move-result-object v1

    move-object v0, v5

    move-object v5, v4

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    .line 2514
    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/NsdService;)V

    invoke-virtual {p3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2515
    new-instance v3, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;

    invoke-direct {v3, p0, v7}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserCallback;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V

    const-string p3, "MdnsAdvertiser"

    .line 2516
    invoke-virtual {v6, p3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v4

    move-object v6, p1

    move-object v1, p2

    move-object v2, p4

    move-object v7, v0

    move-object v0, p5

    .line 2515
    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->makeMdnsAdvertiser(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mAdvertiser:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    .line 2518
    const-class p2, Landroid/permission/PermissionManager;

    .line 2519
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/permission/PermissionManager;

    .line 2518
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object p2, p1

    check-cast p2, Landroid/permission/PermissionManager;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 2520
    invoke-virtual {p5}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->makeClock()Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    return-void
.end method

.method private buildNsdServiceInfoFromMdnsEvent(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;
    .registers 11

    .line 2048
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getServiceType()[Ljava/lang/String;

    move-result-object v0

    .line 2050
    array-length v1, v0

    const/4 v2, 0x0

    if-eqz v1, :cond_9d

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget-object v1, v0, v1

    const-string v3, "local"

    .line 2051
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_9d

    .line 2056
    :cond_17
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x0

    .line 2057
    invoke-static {v0, v3, v1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v0

    .line 2056
    const-string v1, "."

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    if-eq p2, v3, :cond_3d

    const/4 v3, 0x5

    if-eq p2, v3, :cond_3d

    const/16 v3, 0x11

    if-eq p2, v3, :cond_30

    goto :goto_4c

    .line 2070
    :cond_30
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4c

    .line 2065
    :cond_3d
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2076
    :goto_4c
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getServiceInstanceName()Ljava/lang/String;

    move-result-object p2

    .line 2077
    new-instance v1, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v1, p2, v0}, Landroid/net/nsd/NsdServiceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2079
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getCreationCapabilitiesBits()J

    move-result-wide v3

    const-wide v5, 0x1000000000L

    and-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long p2, v3, v5

    if-eqz p2, :cond_78

    .line 2083
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean p2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mUseNetworkCallbackForLocalNetworks:Z

    if-eqz p2, :cond_7c

    const-wide/32 v3, 0x14d4c1f0

    .line 2085
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->getUid()I

    move-result p2

    .line 2084
    invoke-static {v3, v4, p2}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result p2

    if-eqz p2, :cond_7c

    .line 2086
    :cond_78
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v2

    :cond_7c
    if-nez v2, :cond_81

    const/16 p2, 0x63

    goto :goto_83

    .line 2096
    :cond_81
    iget p2, v2, Landroid/net/Network;->netId:I

    .line 2097
    :goto_83
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getInterfaceIndex()I

    move-result p3

    .line 2094
    invoke-static {v1, p2, p3}, Landroid/net/connectivity/com/android/server/NsdService;->setServiceNetworkForCallback(Landroid/net/nsd/NsdServiceInfo;II)V

    .line 2098
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getSubtypes()Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->dedupSubtypeLabels(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/nsd/NsdServiceInfo;->setSubtypes(Ljava/util/Set;)V

    .line 2099
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getExpirationTime()Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/nsd/NsdServiceInfo;->setExpirationTime(Ljava/time/Instant;)V

    return-object v1

    .line 2052
    :cond_9d
    :goto_9d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "MdnsServiceInfo type does not end in .local: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2053
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2052
    const-string p1, "NsdService"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method private cancelStop()V
    .registers 2

    .line 944
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private checkDataDeliveryPermissions(II)I
    .registers 4

    .line 824
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->getAttributionSource(II)Landroid/content/AttributionSource;

    move-result-object p2

    .line 825
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->getLocalNetworkPermission(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_19

    .line 826
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_19

    .line 829
    :cond_11
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mPermissionManager:Landroid/permission/PermissionManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroid/permission/PermissionManager;->checkPermissionForStartDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_19
    :goto_19
    const/4 p0, 0x0

    return p0
.end method

.method public static checkHostname(Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x1

    return p0

    .line 2383
    :cond_4
    const-string v0, "^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,61}[a-zA-Z0-9])?$"

    .line 2384
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method private static checkPublicKey([B)Z
    .registers 5

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 2399
    :cond_4
    array-length v1, p0

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-ge v1, v2, :cond_a

    return v3

    :cond_a
    const/4 v1, 0x2

    .line 2402
    aget-byte p0, p0, v1

    const/4 v1, 0x3

    if-ne p0, v1, :cond_11

    return v0

    :cond_11
    return v3
.end method

.method private static checkSubtypeLabel(Ljava/lang/String;)Z
    .registers 2

    .line 2408
    const-string v0, "^_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method private checkSubtypeLabels(Ljava/util/Set;)Z
    .registers 5

    .line 1050
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v1, 0x64

    const/4 v2, 0x0

    if-le v0, v1, :cond_26

    .line 1051
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Too many subtypes: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1052
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " (max = 100)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1051
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return v2

    .line 1057
    :cond_26
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1058
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->checkSubtypeLabel(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2a

    .line 1059
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Subtype "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is invalid"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return v2

    :cond_55
    const/4 p0, 0x1

    return p0
.end method

.method private checkTtl(Ljava/time/Duration;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z
    .registers 9

    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    .line 1080
    :cond_4
    invoke-virtual {p1}, Ljava/time/Duration;->toSeconds()J

    move-result-wide v1

    .line 1081
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->getUid()I

    move-result p1

    const/16 p2, 0x3e8

    if-ne p1, p2, :cond_13

    const-wide/16 v3, 0x0

    goto :goto_15

    :cond_13
    const-wide/16 v3, 0x1e

    :goto_15
    if-ne p1, p2, :cond_1d

    const-wide p1, 0xffffffffL

    goto :goto_20

    :cond_1d
    const-wide/32 p1, 0x8ca0

    :goto_20
    cmp-long v5, v1, v3

    if-ltz v5, :cond_2a

    cmp-long v5, v1, p1

    if-lez v5, :cond_29

    goto :goto_2a

    :cond_29
    return v0

    .line 1093
    :cond_2a
    :goto_2a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "ttlSeconds exceeds allowed range (value = "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", allowedRange = ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " ])"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/NsdService;
    .registers 5

    .line 2744
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "NsdService"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 2745
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 2746
    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    const-wide/16 v2, 0x2710

    invoke-direct {v1, p0, v0, v2, v3}, Landroid/net/connectivity/com/android/server/NsdService;-><init>(Landroid/content/Context;Landroid/os/Looper;J)V

    return-object v1
.end method

.method private dedupSubtypeLabels(Ljava/util/Collection;)Ljava/util/Set;
    .registers 4

    .line 1067
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 1068
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1069
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 1071
    :cond_21
    new-instance p1, Landroid/util/ArraySet;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {p1, p0}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method

.method private discoverServices(ILandroid/net/nsd/DiscoveryRequest;)Z
    .registers 7

    .line 3227
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    const/4 v1, 0x0

    const-string v2, "NsdService"

    if-nez v0, :cond_d

    .line 3228
    const-string p0, "discoverServices: mMDnsManager is null"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3232
    :cond_d
    invoke-virtual {p2}, Landroid/net/nsd/DiscoveryRequest;->getServiceType()Ljava/lang/String;

    move-result-object v0

    .line 3233
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->getNetworkInterfaceIndex(Landroid/net/nsd/DiscoveryRequest;)I

    move-result v3

    .line 3234
    invoke-virtual {p2}, Landroid/net/nsd/DiscoveryRequest;->getNetwork()Landroid/net/Network;

    move-result-object p2

    if-eqz p2, :cond_23

    if-nez v3, :cond_23

    .line 3235
    const-string p0, "Interface to discover service on not found"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3238
    :cond_23
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    invoke-virtual {p0, p1, v0, v3}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->discover(ILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private finishDataDelivery(II)V
    .registers 4

    .line 847
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->getAttributionSource(II)Landroid/content/AttributionSource;

    move-result-object p2

    .line 848
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->getLocalNetworkPermission(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_16

    .line 849
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_16

    .line 852
    :cond_11
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mPermissionManager:Landroid/permission/PermissionManager;

    invoke-virtual {p0, p1, p2}, Landroid/permission/PermissionManager;->finishDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;)V

    :cond_16
    :goto_16
    return-void
.end method

.method private getAddrInfo(ILjava/lang/String;I)Z
    .registers 4

    .line 3354
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    if-nez p0, :cond_d

    .line 3355
    const-string p0, "NsdService"

    const-string p1, "getAddrInfo: mMDnsManager is null"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 3358
    :cond_d
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->getServiceAddress(ILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private static getAttributionSource(II)Landroid/content/AttributionSource;
    .registers 3

    .line 3041
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 3042
    new-instance v0, Landroid/content/AttributionSource$Builder;

    invoke-direct {v0, p0}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    invoke-virtual {v0, p1}, Landroid/content/AttributionSource$Builder;->setPid(I)Landroid/content/AttributionSource$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object p0

    return-object p0

    :cond_14
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getHostname(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)Ljava/lang/String;
    .registers 3

    .line 2271
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getHostName()[Ljava/lang/String;

    move-result-object p0

    .line 2273
    array-length v0, p0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1e

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object v0, p0, v0

    const-string v1, "local"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 2274
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    .line 2276
    :cond_1e
    const-string v0, "."

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getInetAddresses(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)Ljava/util/List;
    .registers 7

    .line 2247
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getIpv4Addresses()Ljava/util/List;

    move-result-object v0

    .line 2248
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getIpv6Addresses()Ljava/util/List;

    move-result-object v1

    .line 2249
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 2250
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "NsdService"

    if-eqz v3, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2252
    :try_start_28
    invoke-static {v3}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_2f} :catch_30

    goto :goto_1a

    :catch_30
    move-exception v3

    .line 2254
    const-string v5, "Invalid ipv4 address"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1a

    .line 2257
    :cond_37
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2259
    :try_start_47
    invoke-static {v1}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    check-cast v1, Ljava/net/Inet6Address;

    .line 2261
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getInterfaceIndex()I

    move-result v3

    invoke-static {v1, v3}, Landroid/net/connectivity/com/android/net/module/util/InetAddressUtils;->withScopeId(Ljava/net/Inet6Address;I)Ljava/net/Inet6Address;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_58
    .catch Ljava/lang/IllegalArgumentException; {:try_start_47 .. :try_end_58} :catch_59

    goto :goto_3b

    :catch_59
    move-exception v1

    .line 2263
    const-string v3, "Invalid ipv6 address"

    invoke-static {v4, v3, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3b

    :cond_60
    return-object v2
.end method

.method private getLocalNetworkPermission(I)Ljava/lang/String;
    .registers 4

    .line 799
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_f

    invoke-static {}, Landroid/net/connectivity/android/permission/flags/Flags;->accessLocalNetworkPermissionEnabled()Z

    move-result p0

    if-eqz p0, :cond_f

    .line 800
    const-string p0, "android.permission.ACCESS_LOCAL_NETWORK"

    return-object p0

    .line 801
    :cond_f
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_21

    const-wide/32 v0, 0x15c39559

    .line 803
    invoke-static {v0, v1, p1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result p0

    if-eqz p0, :cond_21

    .line 804
    const-string p0, "android.permission.NEARBY_WIFI_DEVICES"

    return-object p0

    .line 806
    :cond_21
    const-string p0, ""

    return-object p0
.end method

.method private getLocalNetworkPermissionError()I
    .registers 1

    .line 814
    invoke-static {}, Landroid/net/connectivity/android/permission/flags/Flags;->accessLocalNetworkPermissionEnabled()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x7

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private getMulticastLockNeededUid()I
    .registers 6

    .line 775
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mWifiLockRequiredNetworks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x0

    .line 779
    :goto_b
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_3c

    .line 780
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    .line 781
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mRunningAppActiveUids:Landroid/util/ArraySet;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_39

    .line 786
    :cond_2c
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mWifiLockRequiredNetworks:Landroid/util/ArraySet;

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->hasAnyJavaBackendRequestForNetworks(Landroid/util/ArraySet;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 787
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result p0

    return p0

    :cond_39
    :goto_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_3c
    return v1
.end method

.method private getNetworkInterfaceIndex(Landroid/net/Network;)I
    .registers 2

    .line 3304
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->getNetworkInterfaceName(Landroid/net/Network;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 3308
    :cond_8
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->getNetworkInterfaceIndexByName(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private getNetworkInterfaceIndex(Landroid/net/nsd/DiscoveryRequest;)I
    .registers 2

    .line 3292
    invoke-virtual {p1}, Landroid/net/nsd/DiscoveryRequest;->getNetwork()Landroid/net/Network;

    move-result-object p1

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return p0

    .line 3296
    :cond_8
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->getNetworkInterfaceIndex(Landroid/net/Network;)I

    move-result p0

    return p0
.end method

.method private getNetworkInterfaceIndex(Landroid/net/nsd/NsdServiceInfo;)I
    .registers 3

    .line 3274
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v0

    if-nez v0, :cond_13

    .line 3279
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getInterfaceIndex()I

    move-result p0

    if-eqz p0, :cond_11

    .line 3280
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getInterfaceIndex()I

    move-result p0

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0

    .line 3284
    :cond_13
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/NsdService;->getNetworkInterfaceIndex(Landroid/net/Network;)I

    move-result p0

    return p0
.end method

.method private getNetworkInterfaceIndexByName(Ljava/lang/String;)I
    .registers 5

    .line 3331
    const-string p0, "NsdService"

    const/4 v0, 0x0

    :try_start_3
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object v1
    :try_end_7
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_7} :catch_20

    if-nez v1, :cond_1b

    .line 3338
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Interface not found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 3342
    :cond_1b
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getIndex()I

    move-result p0

    return p0

    :catch_20
    move-exception p1

    .line 3333
    const-string v1, "Error querying interface"

    invoke-static {p0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private getNetworkInterfaceName(Landroid/net/Network;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 3315
    :cond_4
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_18

    .line 3317
    const-string p0, "NsdService"

    const-string p1, "No ConnectivityManager"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 3320
    :cond_18
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object p0

    if-nez p0, :cond_1f

    return-object v0

    .line 3325
    :cond_1f
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getUniqueId()I
    .registers 3

    .line 3192
    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mUniqueId:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mUniqueId:I

    if-nez v1, :cond_d

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mUniqueId:I

    return v0

    :cond_d
    return v1
.end method

.method private handleDaemonCleanup()V
    .registers 1

    .line 1803
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStopDaemon()V

    return-void
.end method

.method private handleDaemonStartup(Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 3

    .line 1807
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-eqz p1, :cond_1b

    .line 1809
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->cancelStop()V

    .line 1810
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$msetPreSClient(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1811
    iget p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mLegacyClientCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mLegacyClientCount:I

    .line 1812
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartDaemon()V

    :cond_1b
    return-void
.end method

.method private handleDiscoverServices(ILandroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;)V
    .registers 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    .line 1171
    sget-boolean v3, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v4, "NsdService"

    if-eqz v3, :cond_11

    const-string v5, "Discover services"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1172
    :cond_11
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object v6, v2, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez v5, :cond_23

    .line 1177
    const-string v0, "Unknown connector in discovery"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1181
    :cond_23
    iget-object v7, v2, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryArgs;->discoveryRequest:Landroid/net/nsd/DiscoveryRequest;

    .line 1183
    invoke-virtual {v7}, Landroid/net/nsd/DiscoveryRequest;->getServiceType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService;->parseTypeAndSubtype(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    if-nez v2, :cond_31

    const/4 v6, 0x0

    goto :goto_35

    .line 1184
    :cond_31
    iget-object v6, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    .line 1185
    :goto_35
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUseJavaBackend(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z

    move-result v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-nez v8, :cond_50

    iget-object v8, v0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    iget-object v11, v0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    .line 1186
    invoke-virtual {v8, v11}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isMdnsDiscoveryManagerEnabled(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_50

    .line 1187
    invoke-direct {v0, v6}, Landroid/net/connectivity/com/android/server/NsdService;->useDiscoveryManagerForType(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4e

    goto :goto_50

    :cond_4e
    move v8, v10

    goto :goto_51

    :cond_50
    :goto_50
    move v8, v9

    .line 1188
    :goto_51
    iget-boolean v11, v0, Landroid/net/connectivity/com/android/server/NsdService;->mEnablePicker:Z

    if-eqz v11, :cond_65

    .line 1189
    invoke-virtual {v7}, Landroid/net/nsd/DiscoveryRequest;->getFlags()J

    move-result-wide v11

    const-wide/16 v13, 0x1

    and-long/2addr v11, v13

    const-wide/16 v13, 0x0

    cmp-long v11, v11, v13

    if-eqz v11, :cond_63

    goto :goto_65

    :cond_63
    move v11, v10

    goto :goto_66

    :cond_65
    :goto_65
    move v11, v9

    .line 1190
    :goto_66
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v12

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v13

    invoke-direct {v0, v12, v13}, Landroid/net/connectivity/com/android/server/NsdService;->checkDataDeliveryPermissions(II)I

    move-result v12

    if-nez v12, :cond_76

    move v12, v9

    goto :goto_77

    :cond_76
    move v12, v10

    :goto_77
    if-nez v12, :cond_89

    .line 1192
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v13

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v14

    .line 1193
    invoke-direct {v0, v13, v14}, Landroid/net/connectivity/com/android/server/NsdService;->hasFallbackPermission(II)Z

    move-result v13

    if-eqz v13, :cond_89

    move v13, v9

    goto :goto_8a

    :cond_89
    move v13, v10

    :goto_8a
    if-nez v12, :cond_90

    if-nez v13, :cond_90

    move v14, v9

    goto :goto_91

    :cond_90
    move v14, v10

    :goto_91
    if-eqz v14, :cond_9b

    if-eqz v8, :cond_97

    if-eqz v11, :cond_9b

    .line 1200
    :cond_97
    invoke-virtual {v5, v1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesFailedPermissions(I)V

    return-void

    .line 1204
    :cond_9b
    invoke-direct {v0, v5}, Landroid/net/connectivity/com/android/server/NsdService;->requestLimitReached(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z

    move-result v11

    if-eqz v11, :cond_a6

    const/4 v0, 0x4

    .line 1205
    invoke-virtual {v5, v1, v0, v9, v12}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesFailedImmediately(IIZZ)V

    return-void

    :cond_a6
    move v11, v3

    .line 1210
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->getUniqueId()I

    move-result v3

    if-eqz v8, :cond_183

    if-eqz v6, :cond_b9

    .line 1212
    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v9, :cond_bc

    :cond_b9
    move-object v3, v5

    goto/16 :goto_17f

    .line 1218
    :cond_bc
    invoke-virtual {v7}, Landroid/net/nsd/DiscoveryRequest;->getSubtype()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_d7

    .line 1219
    iget-object v8, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_d7

    .line 1220
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    :cond_d7
    move-object v8, v4

    if-eqz v8, :cond_e5

    .line 1223
    invoke-static {v8}, Landroid/net/connectivity/com/android/server/NsdService;->checkSubtypeLabel(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_e5

    const/4 v0, 0x6

    .line 1224
    invoke-virtual {v5, v1, v0, v10, v12}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesFailedImmediately(IIZZ)V

    return-void

    .line 1229
    :cond_e5
    const-string v2, ".local"

    invoke-virtual {v6, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1230
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartMonitoringSockets()V

    .line 1232
    const-string v11, " for service type:"

    if-eqz v14, :cond_11a

    .line 1233
    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    const/4 v6, 0x0

    move v2, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;-><init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/connectivity/com/android/server/NsdService-IA;)V

    move-object v15, v4

    move v4, v3

    move-object v3, v5

    move-object v5, v15

    .line 1236
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->startPicker()V

    .line 1237
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v12, "Register a PickerListener "

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    goto :goto_13c

    :cond_11a
    move-object v2, v4

    move v4, v3

    move-object v3, v5

    move-object v5, v2

    move v2, v1

    move-object v1, v0

    .line 1240
    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;

    invoke-direct {v0, v1, v2, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryListener;-><init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;)V

    .line 1241
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v12, "Register a DiscoveryListener "

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    .line 1245
    :goto_13c
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v6

    .line 1246
    invoke-virtual {v7}, Landroid/net/nsd/DiscoveryRequest;->getNetwork()Landroid/net/Network;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v6

    .line 1247
    invoke-virtual {v6, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setRemoveExpiredService(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v6

    .line 1249
    iget-object v11, v1, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isAggressiveQueryModeEnabled()Z

    move-result v11

    if-eqz v11, :cond_155

    const/4 v10, 0x2

    .line 1248
    :cond_155
    invoke-virtual {v6, v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setQueryMode(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v6

    if-eqz v8, :cond_162

    .line 1255
    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->addSubtype(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    .line 1257
    :cond_162
    iget-object v8, v1, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    .line 1258
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object v6

    .line 1257
    invoke-virtual {v8, v5, v0, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->registerListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V

    .line 1261
    invoke-virtual {v7}, Landroid/net/nsd/DiscoveryRequest;->getNetwork()Landroid/net/Network;

    move-result-object v5

    move-object v6, v3

    move-object v3, v0

    move-object v0, v1

    move v1, v2

    move v2, v4

    move-object v4, v6

    move v6, v13

    .line 1259
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->storeDiscoveryManagerRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/Network;Z)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    move-result-object v0

    move-object v3, v4

    .line 1262
    invoke-virtual {v3, v1, v7, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesStarted(ILandroid/net/nsd/DiscoveryRequest;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void

    .line 1213
    :goto_17f
    invoke-virtual {v3, v1, v10, v10, v12}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesFailedImmediately(IIZZ)V

    return-void

    :cond_183
    move v2, v3

    move-object v3, v5

    .line 1264
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartDaemon()V

    .line 1265
    invoke-direct {v0, v2, v7}, Landroid/net/connectivity/com/android/server/NsdService;->discoverServices(ILandroid/net/nsd/DiscoveryRequest;)Z

    move-result v5

    if-eqz v5, :cond_1bf

    if-eqz v11, :cond_1b0

    .line 1267
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Discover "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1268
    invoke-virtual {v7}, Landroid/net/nsd/DiscoveryRequest;->getServiceType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1267
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1270
    :cond_1b0
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1272
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v5

    const/4 v4, 0x1

    .line 1270
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->storeLegacyRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;IJ)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    move-result-object v0

    .line 1273
    invoke-virtual {v3, v1, v7, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesStarted(ILandroid/net/nsd/DiscoveryRequest;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void

    .line 1276
    :cond_1bf
    invoke-direct {v0, v2}, Landroid/net/connectivity/com/android/server/NsdService;->stopServiceDiscovery(I)Z

    .line 1277
    invoke-virtual {v3, v1, v10, v9, v12}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesFailedImmediately(IIZZ)V

    return-void
.end method

.method private handleDiscoveryManagerResolveSucceeded(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;)V
    .registers 18

    move-object v9, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    .line 2176
    iget-object v5, v4, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mMdnsServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    .line 2177
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getPort()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/net/nsd/NsdServiceInfo;->setPort(I)V

    .line 2179
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object v0

    .line 2180
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v10, "NsdService"

    if-eqz v0, :cond_3d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2181
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2183
    :try_start_2e
    invoke-virtual {v5, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getAttributeAsBytes(Ljava/lang/String;)[B

    move-result-object v7

    invoke-virtual {v3, v0, v7}, Landroid/net/nsd/NsdServiceInfo;->setAttribute(Ljava/lang/String;[B)V
    :try_end_35
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_35} :catch_36

    goto :goto_1a

    :catch_36
    move-exception v0

    .line 2185
    const-string v7, "Invalid attribute"

    invoke-static {v10, v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1a

    .line 2188
    :cond_3d
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService;->getHostname(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/net/nsd/NsdServiceInfo;->setHostname(Ljava/lang/String;)V

    .line 2189
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService;->getInetAddresses(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)Ljava/util/List;

    move-result-object v0

    .line 2190
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-eqz v5, :cond_5a

    .line 2191
    invoke-virtual {v3, v0}, Landroid/net/nsd/NsdServiceInfo;->setHostAddresses(Ljava/util/List;)V

    .line 2192
    iget-boolean v0, v4, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mIsServiceFromCache:Z

    invoke-virtual {p4, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->setServiceFromCache(Z)V

    .line 2193
    invoke-virtual {p1, p3, v3, p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_70

    .line 2196
    :cond_5a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 2199
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {p4, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    .line 2200
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v8

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    move v5, p2

    move v2, p3

    .line 2196
    invoke-virtual/range {v1 .. v8}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailed(IIZIJZ)V

    .line 2204
    :goto_70
    instance-of v0, v9, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    if-nez v0, :cond_7a

    .line 2205
    const-string v0, "non-DiscoveryManager request in DiscoveryManager event"

    invoke-static {v10, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2208
    :cond_7a
    invoke-direct {p0, p4, p3, p2, p1}, Landroid/net/connectivity/com/android/server/NsdService;->stopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    return-void
.end method

.method private handleDiscoveryManagerServiceFound(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;)V
    .registers 6

    .line 2161
    iget-boolean p0, p5, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mIsServiceFromCache:Z

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    .line 2162
    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->setServiceFromCache(Z)V

    .line 2164
    :cond_8
    invoke-virtual {p1, p2, p4, p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceFound(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void
.end method

.method private handleDiscoveryManagerServiceLost(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 6

    .line 2170
    invoke-virtual {p1, p2, p4, p3, p5}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceLost(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;I)V

    return-void
.end method

.method private handleDiscoveryManagerServiceUpdated(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;)V
    .registers 10

    .line 2215
    iget-object p0, p5, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mMdnsServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    .line 2216
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getPort()I

    move-result v0

    invoke-virtual {p4, v0}, Landroid/net/nsd/NsdServiceInfo;->setPort(I)V

    .line 2218
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getAttributes()Ljava/util/Map;

    move-result-object v0

    .line 2219
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 2220
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2222
    :try_start_27
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getAttributeAsBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {p4, v1, v2}, Landroid/net/nsd/NsdServiceInfo;->setAttribute(Ljava/lang/String;[B)V
    :try_end_2e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_27 .. :try_end_2e} :catch_2f

    goto :goto_15

    :catch_2f
    move-exception v1

    .line 2224
    const-string v2, "NsdService"

    const-string v3, "Invalid attribute"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_15

    .line 2228
    :cond_38
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->getHostname(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/net/nsd/NsdServiceInfo;->setHostname(Ljava/lang/String;)V

    .line 2229
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->getInetAddresses(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)Ljava/util/List;

    move-result-object p0

    .line 2230
    invoke-virtual {p4, p0}, Landroid/net/nsd/NsdServiceInfo;->setHostAddresses(Ljava/util/List;)V

    .line 2231
    invoke-virtual {p1, p2, p4, p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceUpdated(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 2235
    iget-boolean p0, p5, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mIsServiceFromCache:Z

    if-eqz p0, :cond_51

    const/4 p0, 0x1

    .line 2236
    invoke-virtual {p3, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->setServiceFromCache(Z)V

    :cond_51
    return-void
.end method

.method private handleDiscoveryManagerServiceUpdatedLost(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;I)V
    .registers 5

    .line 2242
    invoke-virtual {p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceUpdatedLost(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;I)V

    return-void
.end method

.method private handleInjectProxyOffloadEngineResponse(Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;)V
    .registers 4

    .line 1764
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 1765
    iget-boolean v1, p1, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;->isServiceLost:Z

    .line 1766
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/NsdService$ProxyOffloadEngineResponse;->interfaceName:Ljava/lang/String;

    .line 1767
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {p0, v0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->handleProxyOffloadEngineResponse(Landroid/net/nsd/NsdServiceInfo;ZLjava/lang/String;)V

    return-void
.end method

.method private handleMDnsServiceDiscoveryFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 15

    .line 1917
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1920
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v7

    .line 1921
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v9

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v2, p1

    move v6, p2

    move v3, p3

    .line 1917
    invoke-virtual/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onDiscoverServicesFailed(IIZIJZ)V

    return-void
.end method

.method private handleMDnsServiceEvent(IILjava/lang/Object;)Z
    .registers 11

    .line 1817
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    const/4 v0, 0x0

    .line 1818
    const-string v1, "NsdService"

    if-nez v2, :cond_24

    .line 1820
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 1819
    const-string p1, "transactionId %d for %d has no client mapping"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1825
    :cond_24
    invoke-static {v2, p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mgetClientRequestId(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;I)I

    move-result v4

    if-gez v4, :cond_40

    .line 1831
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 1830
    const-string p1, "%d for transactionId %d that is no longer active"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1834
    :cond_40
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v5, :cond_5f

    .line 1836
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown client request. clientRequestId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 1839
    :cond_5f
    sget-boolean v3, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz v3, :cond_78

    .line 1841
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v3, v6}, [Ljava/lang/Object;

    move-result-object v3

    .line 1840
    const-string v6, "MDns service event code:%d transactionId=%d"

    invoke-static {v6, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_78
    packed-switch p1, :pswitch_data_b6

    :pswitch_7b
    return v0

    :pswitch_7c
    move-object v1, p0

    move v3, p2

    move-object v6, p3

    .line 1866
    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceGetAddrSuccess(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V

    goto :goto_b3

    :pswitch_83
    move-object v1, p0

    move v3, p2

    .line 1863
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceGetAddrFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_b3

    :pswitch_89
    move-object v1, p0

    move v3, p2

    move-object v6, p3

    .line 1856
    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceResolved(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V

    goto :goto_b3

    :pswitch_90
    move-object v1, p0

    move v3, p2

    .line 1860
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceResolutionFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_b3

    :pswitch_96
    move-object v1, p0

    move-object v6, p3

    .line 1851
    invoke-direct {v1, v2, v4, v5, v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceRegistered(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V

    goto :goto_b3

    :pswitch_9c
    move-object v1, p0

    move v3, p2

    .line 1854
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceRegistrationFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_b3

    :pswitch_a2
    move-object v1, p0

    move-object v6, p3

    .line 1846
    invoke-direct {v1, v2, v4, v5, v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceLost(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V

    goto :goto_b3

    :pswitch_a8
    move-object v1, p0

    move-object v6, p3

    .line 1844
    invoke-direct {v1, v2, v4, v5, v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceFound(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V

    goto :goto_b3

    :pswitch_ae
    move-object v1, p0

    move v3, p2

    .line 1849
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService;->handleMDnsServiceDiscoveryFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    :goto_b3
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_b6
    .packed-switch 0x25a
        :pswitch_ae
        :pswitch_a8
        :pswitch_a2
        :pswitch_9c
        :pswitch_96
        :pswitch_90
        :pswitch_89
        :pswitch_7b
        :pswitch_7b
        :pswitch_83
        :pswitch_7c
    .end packed-switch
.end method

.method private handleMDnsServiceFound(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V
    .registers 11

    .line 1877
    check-cast p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;

    .line 1878
    iget-object p0, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->serviceName:Ljava/lang/String;

    .line 1879
    iget-object v0, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->registrationType:Ljava/lang/String;

    .line 1880
    new-instance v1, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v1, p0, v0}, Landroid/net/nsd/NsdServiceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1881
    iget p0, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->netId:I

    int-to-long v2, p0

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_15

    goto :goto_19

    :cond_15
    const/16 v0, 0x33

    if-ne p0, v0, :cond_1a

    :goto_19
    return-void

    .line 1894
    :cond_1a
    iget p4, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->interfaceIdx:I

    invoke-static {v1, p0, p4}, Landroid/net/connectivity/com/android/server/NsdService;->setServiceNetworkForCallback(Landroid/net/nsd/NsdServiceInfo;II)V

    .line 1896
    invoke-virtual {p1, p2, v1, p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceFound(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void
.end method

.method private handleMDnsServiceGetAddrFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 15

    .line 2001
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->stopGetAddrInfo(I)Z

    .line 2002
    invoke-direct {p0, p3, p2, p1}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 2003
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 2006
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v7

    .line 2007
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v9

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v2, p1

    move v6, p2

    move v3, p3

    .line 2003
    invoke-virtual/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailed(IIZIJZ)V

    const/4 p0, 0x0

    .line 2008
    invoke-static {v2, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fputmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private handleMDnsServiceGetAddrSuccess(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V
    .registers 16

    .line 2014
    move-object v4, p5

    check-cast v4, Landroid/net/connectivity/android/net/mdns/aidl/GetAddressInfo;

    .line 2015
    iget-object v0, v4, Landroid/net/connectivity/android/net/mdns/aidl/GetAddressInfo;->address:Ljava/lang/String;

    .line 2016
    iget v5, v4, Landroid/net/connectivity/android/net/mdns/aidl/GetAddressInfo;->netId:I

    const/4 v9, 0x0

    .line 2019
    :try_start_8
    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0
    :try_end_c
    .catch Ljava/net/UnknownHostException; {:try_start_8 .. :try_end_c} :catch_d

    goto :goto_16

    :catch_d
    move-exception v0

    .line 2021
    const-string v6, "NsdService"

    const-string v7, "Invalid host in GET_ADDR_SUCCESS"

    invoke-static {v6, v7, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v9

    :goto_16
    if-eqz v5, :cond_32

    if-eqz v0, :cond_32

    .line 2028
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/net/nsd/NsdServiceInfo;->setHost(Ljava/net/InetAddress;)V

    .line 2029
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    iget v4, v4, Landroid/net/connectivity/android/net/mdns/aidl/GetAddressInfo;->interfaceIdx:I

    invoke-static {v0, v5, v4}, Landroid/net/connectivity/com/android/server/NsdService;->setServiceNetworkForCallback(Landroid/net/nsd/NsdServiceInfo;II)V

    .line 2031
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    invoke-virtual {p1, p3, v0, p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_48

    .line 2034
    :cond_32
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 2037
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual {p4, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v6

    .line 2038
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v8

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v1, p1

    move v5, p2

    move v2, p3

    .line 2034
    invoke-virtual/range {v1 .. v8}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailed(IIZIJZ)V

    .line 2040
    :goto_48
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->stopGetAddrInfo(I)Z

    .line 2041
    invoke-direct {p0, p3, p2, p1}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 2042
    invoke-static {p1, v9}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fputmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private handleMDnsServiceLost(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V
    .registers 8

    .line 1901
    check-cast p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;

    .line 1902
    iget-object p0, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->serviceName:Ljava/lang/String;

    .line 1903
    iget-object v0, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->registrationType:Ljava/lang/String;

    .line 1904
    iget v1, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->netId:I

    .line 1905
    new-instance v2, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v2, p0, v0}, Landroid/net/nsd/NsdServiceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1910
    iget p0, p4, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->interfaceIdx:I

    invoke-static {v2, v1, p0}, Landroid/net/connectivity/com/android/server/NsdService;->setServiceNetworkForCallback(Landroid/net/nsd/NsdServiceInfo;II)V

    const/4 p0, 0x2

    .line 1911
    invoke-virtual {p1, p2, v2, p3, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceLost(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;I)V

    return-void
.end method

.method private handleMDnsServiceRegistered(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V
    .registers 6

    .line 1926
    check-cast p4, Landroid/net/connectivity/android/net/mdns/aidl/RegistrationInfo;

    .line 1927
    iget-object p0, p4, Landroid/net/connectivity/android/net/mdns/aidl/RegistrationInfo;->serviceName:Ljava/lang/String;

    .line 1928
    new-instance p4, Landroid/net/nsd/NsdServiceInfo;

    const/4 v0, 0x0

    invoke-direct {p4, p0, v0}, Landroid/net/nsd/NsdServiceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1929
    invoke-virtual {p1, p2, p4, p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void
.end method

.method private handleMDnsServiceRegistrationFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 15

    .line 1934
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1937
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v7

    .line 1938
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v9

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v2, p1

    move v6, p2

    move v3, p3

    .line 1934
    invoke-virtual/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailed(IIZIJZ)V

    return-void
.end method

.method private handleMDnsServiceResolutionFailed(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V
    .registers 15

    .line 1988
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->stopResolveService(I)Z

    .line 1989
    invoke-direct {p0, p3, p2, p1}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1990
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1993
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p4, v0, v1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v7

    .line 1994
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v9

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v2, p1

    move v6, p2

    move v3, p3

    .line 1990
    invoke-virtual/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailed(IIZIJZ)V

    const/4 p0, 0x0

    .line 1995
    invoke-static {v2, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fputmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private handleMDnsServiceResolved(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Ljava/lang/Object;)V
    .registers 16

    .line 1943
    check-cast p5, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;

    .line 1945
    iget-object v0, p5, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;->serviceFullName:Ljava/lang/String;

    const/4 v1, 0x0

    move v2, v1

    .line 1946
    :goto_6
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_21

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2e

    if-eq v3, v4, :cond_21

    .line 1947
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_1e

    add-int/lit8 v2, v2, 0x1

    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 1952
    :cond_21
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_33

    .line 1953
    const-string p0, "Invalid service found "

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "NsdService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1957
    :cond_33
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/NsdService;->unescape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1958
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1959
    const-string v2, ".local."

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 1961
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v2

    .line 1962
    invoke-virtual {v2, v1}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    .line 1963
    invoke-virtual {v2, v0}, Landroid/net/nsd/NsdServiceInfo;->setServiceType(Ljava/lang/String;)V

    .line 1964
    iget v0, p5, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;->port:I

    invoke-virtual {v2, v0}, Landroid/net/nsd/NsdServiceInfo;->setPort(I)V

    .line 1965
    iget-object v0, p5, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;->txtRecord:[B

    invoke-virtual {v2, v0}, Landroid/net/nsd/NsdServiceInfo;->setTxtRecords([B)V

    .line 1968
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->stopResolveService(I)Z

    .line 1969
    invoke-direct {p0, p3, p2, p1}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1971
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->getUniqueId()I

    move-result v5

    .line 1972
    iget-object v0, p5, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;->hostname:Ljava/lang/String;

    iget p5, p5, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;->interfaceIdx:I

    invoke-direct {p0, v5, v0, p5}, Landroid/net/connectivity/com/android/server/NsdService;->getAddrInfo(ILjava/lang/String;I)Z

    move-result p5

    if-eqz p5, :cond_7c

    const/16 v7, 0xf

    .line 1973
    invoke-static {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmStartTimeMs(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)J

    move-result-wide v8

    move-object v3, p0

    move-object v6, p1

    move v4, p3

    invoke-direct/range {v3 .. v9}, Landroid/net/connectivity/com/android/server/NsdService;->storeLegacyRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;IJ)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    return-void

    :cond_7c
    move-object v3, p0

    move-object v0, p1

    move v1, p3

    .line 1976
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1979
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide p0

    invoke-virtual {p4, p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->calculateRequestDurationMs(J)J

    move-result-wide v5

    .line 1980
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->usingLocalNetworkPermission()Z

    move-result v7

    const/4 v2, 0x0

    const/4 v3, 0x1

    move v4, p2

    .line 1976
    invoke-virtual/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailed(IIZIJZ)V

    const/4 p0, 0x0

    .line 1981
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fputmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private handleMdnsDiscoveryManagerEvent(IILjava/lang/Object;)Z
    .registers 13

    .line 2105
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    .line 2106
    const-string v0, "NsdService"

    const/4 v1, 0x0

    if-nez v2, :cond_24

    .line 2108
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 2107
    const-string p1, "id %d for %d has no client mapping"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 2112
    :cond_24
    move-object v6, p3

    check-cast v6, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;

    .line 2113
    iget v3, v6, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mClientRequestId:I

    .line 2114
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p3

    invoke-virtual {p3, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p3

    move-object v4, p3

    check-cast v4, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v4, :cond_48

    .line 2116
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown client request. clientRequestId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_48
    const/16 p3, 0x3e8

    const/4 v0, 0x1

    if-ne p2, p3, :cond_51

    .line 2122
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->onQuerySent()V

    return v0

    .line 2127
    :cond_51
    iget-object p3, v6, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mMdnsServiceInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    invoke-direct {p0, p3, p2, v2}, Landroid/net/connectivity/com/android/server/NsdService;->buildNsdServiceInfoFromMdnsEvent(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v5

    if-nez v5, :cond_5a

    return v1

    .line 2131
    :cond_5a
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 2133
    invoke-static {p2}, Landroid/net/nsd/NsdManager;->nameOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    .line 2131
    const-string v8, "MdnsDiscoveryManager event code=%s transactionId=%d"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p3, v7}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    const/4 p3, 0x4

    if-eq p2, p3, :cond_a0

    const/4 p3, 0x5

    if-eq p2, p3, :cond_99

    const/16 p3, 0x11

    if-eq p2, p3, :cond_8f

    const/16 p1, 0x1d

    if-eq p2, p1, :cond_8a

    const/16 p1, 0x1e

    if-eq p2, p1, :cond_84

    return v1

    .line 2146
    :cond_84
    iget p1, v6, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mServiceRemovedReason:I

    invoke-direct {p0, v2, v3, v4, p1}, Landroid/net/connectivity/com/android/server/NsdService;->handleDiscoveryManagerServiceUpdatedLost(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;I)V

    goto :goto_a4

    :cond_8a
    move-object v1, p0

    .line 2143
    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleDiscoveryManagerServiceUpdated(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;)V

    goto :goto_a4

    :cond_8f
    move-object v1, p0

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move v4, v3

    move v3, p1

    .line 2141
    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/NsdService;->handleDiscoveryManagerResolveSucceeded(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;IILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;)V

    goto :goto_a4

    :cond_99
    move-object v1, p0

    .line 2138
    iget v6, v6, Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;->mServiceRemovedReason:I

    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleDiscoveryManagerServiceLost(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;I)V

    goto :goto_a4

    :cond_a0
    move-object v1, p0

    .line 2135
    invoke-direct/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->handleDiscoveryManagerServiceFound(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/NsdService$MdnsEvent;)V

    :goto_a4
    return v0
.end method

.method private handleRegisterClient(ILandroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;)V
    .registers 14

    .line 1774
    const-string v0, "Client"

    iget-object v3, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->callback:Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;

    .line 1776
    :try_start_4
    invoke-interface {v3}, Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object v2, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 1777
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->uid:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClientNumberId:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClientNumberId:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1778
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1780
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v4

    long-to-int v2, v4

    iget v4, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->uid:I

    .line 1779
    invoke-virtual {v1, v2, v4}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->makeNetworkNsdReportedMetrics(II)Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    move-result-object v9

    .line 1781
    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    iget v4, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->uid:I

    iget v5, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->pid:I

    iget-object v6, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->packageName:Ljava/lang/String;

    iget-boolean v7, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->useJavaBackend:Z

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 1782
    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v8

    const/4 v10, 0x0

    move-object v2, p0

    invoke-direct/range {v1 .. v10}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;IILjava/lang/String;ZLandroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;Landroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 1783
    iget-object p0, v2, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object p2, p2, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {p0, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_55} :catch_56

    return-void

    .line 1785
    :catch_56
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Client request id "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has already died"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NsdService"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleRegisterOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;)V
    .registers 4

    .line 1732
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mConnector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez v0, :cond_14

    .line 1734
    const-string p0, "NsdService"

    const-string p1, "Unknown connector in calls to register offload engine"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1737
    :cond_14
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mmarkIsOffloadEngine(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1739
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    iget-object v1, p1, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadEngine:Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    invoke-virtual {v0, v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    .line 1741
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService;->sendAllOffloadServiceInfos(Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;)V

    return-void
.end method

.method private handleRegisterService(IZLandroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;)V
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    .line 1322
    sget-boolean v3, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v4, "NsdService"

    if-eqz v3, :cond_11

    const-string v5, "Register service"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1323
    :cond_11
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object v6, v2, Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez v5, :cond_23

    .line 1328
    const-string v0, "Unknown connector in registration"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_23
    xor-int/lit8 v6, p2, 0x1

    .line 1334
    invoke-direct {v0, v5}, Landroid/net/connectivity/com/android/server/NsdService;->requestLimitReached(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_31

    const/4 v0, 0x4

    .line 1335
    invoke-virtual {v5, v1, v0, v8, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1339
    :cond_31
    iget-object v2, v2, Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;->advertisingRequest:Landroid/net/nsd/AdvertisingRequest;

    if-nez v2, :cond_3b

    .line 1341
    const-string v0, "Unknown advertisingRequest in registration"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1344
    :cond_3b
    invoke-virtual {v2}, Landroid/net/nsd/AdvertisingRequest;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v7

    .line 1345
    invoke-virtual {v7}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v9

    .line 1346
    invoke-static {v9}, Landroid/net/connectivity/com/android/server/NsdService;->parseTypeAndSubtype(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v10

    if-nez v10, :cond_4b

    const/4 v11, 0x0

    goto :goto_4f

    .line 1349
    :cond_4b
    iget-object v11, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    .line 1350
    :goto_4f
    invoke-virtual {v7}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_5a

    .line 1356
    sget-object v13, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {v7, v13}, Landroid/net/nsd/NsdServiceInfo;->setHostAddresses(Ljava/util/List;)V

    .line 1358
    :cond_5a
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUseJavaBackend(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z

    move-result v13

    const/4 v14, 0x0

    if-nez v13, :cond_71

    iget-object v13, v0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    iget-object v15, v0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    .line 1359
    invoke-virtual {v13, v15}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isMdnsAdvertiserEnabled(Landroid/content/Context;)Z

    move-result v13

    if-nez v13, :cond_71

    .line 1360
    invoke-direct {v0, v11}, Landroid/net/connectivity/com/android/server/NsdService;->useAdvertiserForType(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_73

    :cond_71
    move-object v3, v5

    goto :goto_b4

    .line 1462
    :cond_73
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartDaemon()V

    .line 1463
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->getUniqueId()I

    move-result v2

    .line 1464
    invoke-direct {v0, v2, v7}, Landroid/net/connectivity/com/android/server/NsdService;->registerService(ILandroid/net/nsd/NsdServiceInfo;)Z

    move-result v7

    if-eqz v7, :cond_ac

    if-eqz v3, :cond_9b

    .line 1466
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Register "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1469
    :cond_9b
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1470
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    move-wide/from16 v19, v3

    move-object v3, v5

    move-wide/from16 v5, v19

    const/16 v4, 0x9

    .line 1469
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->storeLegacyRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;IJ)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    return-void

    :cond_ac
    move-object v3, v5

    .line 1473
    invoke-direct {v0, v2}, Landroid/net/connectivity/com/android/server/NsdService;->unregisterService(I)Z

    .line 1474
    invoke-virtual {v3, v1, v14, v8, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    :goto_b4
    if-eqz v9, :cond_c5

    if-nez v11, :cond_c5

    .line 1362
    const-string v0, "Invalid service type: "

    invoke-virtual {v0, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1363
    invoke-virtual {v3, v1, v14, v14, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1369
    :cond_c5
    invoke-virtual {v2}, Landroid/net/nsd/AdvertisingRequest;->getFlags()J

    move-result-wide v15

    const-wide/16 v17, 0x1

    and-long v15, v15, v17

    const-wide/16 v17, 0x0

    cmp-long v5, v15, v17

    if-lez v5, :cond_d5

    move v5, v8

    goto :goto_d6

    :cond_d5
    move v5, v14

    :goto_d6
    if-eqz v5, :cond_fe

    .line 1373
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v9

    .line 1374
    invoke-virtual {v9, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v9, :cond_f9

    .line 1376
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid update on requestId: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    invoke-virtual {v3, v1, v14, v14, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1382
    :cond_f9
    invoke-static {v9}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v9

    goto :goto_102

    .line 1384
    :cond_fe
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->getUniqueId()I

    move-result v9

    :goto_102
    if-eqz v11, :cond_112

    .line 1388
    invoke-virtual {v7, v11}, Landroid/net/nsd/NsdServiceInfo;->setServiceType(Ljava/lang/String;)V

    .line 1390
    invoke-virtual {v7}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Landroid/net/connectivity/com/android/server/NsdService;->truncateServiceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1389
    invoke-virtual {v7, v11}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    .line 1393
    :cond_112
    invoke-static {v12}, Landroid/net/connectivity/com/android/server/NsdService;->checkHostname(Ljava/lang/String;)Z

    move-result v11

    const/4 v12, 0x6

    if-nez v11, :cond_11d

    .line 1394
    invoke-virtual {v3, v1, v12, v14, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1400
    :cond_11d
    invoke-virtual {v7}, Landroid/net/nsd/NsdServiceInfo;->getPublicKey()[B

    move-result-object v11

    invoke-static {v11}, Landroid/net/connectivity/com/android/server/NsdService;->checkPublicKey([B)Z

    move-result v11

    if-nez v11, :cond_144

    .line 1401
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid public key: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1403
    invoke-virtual {v7}, Landroid/net/nsd/NsdServiceInfo;->getPublicKey()[B

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1401
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1404
    invoke-virtual {v3, v1, v12, v14, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1411
    :cond_144
    new-instance v4, Landroid/util/ArraySet;

    invoke-virtual {v7}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object v11

    invoke-direct {v4, v11}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    if-eqz v10, :cond_16f

    .line 1412
    iget-object v10, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v10, :cond_16f

    .line 1413
    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_159
    :goto_159
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_16f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1414
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_159

    .line 1415
    invoke-interface {v4, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_159

    .line 1419
    :cond_16f
    invoke-direct {v0, v4}, Landroid/net/connectivity/com/android/server/NsdService;->dedupSubtypeLabels(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v4

    .line 1421
    invoke-direct {v0, v4}, Landroid/net/connectivity/com/android/server/NsdService;->checkSubtypeLabels(Ljava/util/Set;)Z

    move-result v10

    if-nez v10, :cond_17d

    .line 1422
    invoke-virtual {v3, v1, v12, v14, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1428
    :cond_17d
    invoke-virtual {v2}, Landroid/net/nsd/AdvertisingRequest;->getTtl()Ljava/time/Duration;

    move-result-object v10

    invoke-direct {v0, v10, v3}, Landroid/net/connectivity/com/android/server/NsdService;->checkTtl(Ljava/time/Duration;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z

    move-result v10

    if-nez v10, :cond_18b

    .line 1429
    invoke-virtual {v3, v1, v12, v14, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1435
    :cond_18b
    invoke-virtual {v2}, Landroid/net/nsd/AdvertisingRequest;->getFlags()J

    move-result-wide v10

    const-wide/high16 v15, 0x4000000000000000L    # 2.0

    and-long/2addr v10, v15

    cmp-long v10, v10, v17

    if-eqz v10, :cond_198

    move v10, v8

    goto :goto_199

    :cond_198
    move v10, v14

    :goto_199
    if-eqz v10, :cond_1a5

    .line 1436
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->isOffloadOnlyAllowed()Z

    move-result v11

    if-nez v11, :cond_1a5

    .line 1437
    invoke-virtual {v3, v1, v12, v14, v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onRegisterServiceFailedImmediately(IIZZ)V

    return-void

    .line 1443
    :cond_1a5
    invoke-virtual {v7, v4}, Landroid/net/nsd/NsdServiceInfo;->setSubtypes(Ljava/util/Set;)V

    .line 1444
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartMonitoringSockets()V

    .line 1445
    invoke-virtual {v2}, Landroid/net/nsd/AdvertisingRequest;->getFlags()J

    move-result-wide v11

    const-wide/16 v15, 0x2

    and-long/2addr v11, v15

    cmp-long v4, v11, v17

    if-eqz v4, :cond_1b8

    move v4, v8

    goto :goto_1b9

    :cond_1b8
    move v4, v14

    .line 1447
    :goto_1b9
    invoke-virtual {v2}, Landroid/net/nsd/AdvertisingRequest;->getFlags()J

    move-result-wide v11

    const-wide/high16 v15, -0x8000000000000000L

    and-long/2addr v11, v15

    cmp-long v6, v11, v17

    if-eqz v6, :cond_1c5

    goto :goto_1c6

    :cond_1c5
    move v8, v14

    .line 1450
    :goto_1c6
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;

    move-result-object v6

    .line 1451
    invoke-virtual {v6, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->setIsOnlyUpdate(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;

    move-result-object v5

    .line 1452
    invoke-virtual {v5, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->setSkipProbing(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;

    move-result-object v4

    .line 1453
    invoke-virtual {v2}, Landroid/net/nsd/AdvertisingRequest;->getTtl()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->setTtl(Ljava/time/Duration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;

    move-result-object v2

    .line 1454
    invoke-virtual {v2, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->setSkipSubtypeAnnouncements(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;

    move-result-object v2

    .line 1455
    invoke-virtual {v2, v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->setOffloadOnly(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;

    move-result-object v2

    .line 1456
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions$Builder;->build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    move-result-object v2

    .line 1457
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/NsdService;->mAdvertiser:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v5

    invoke-virtual {v4, v9, v7, v2, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->addOrUpdateService(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;I)V

    move/from16 v5, p2

    move-object v4, v7

    move v2, v9

    .line 1459
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService;->storeAdvertiserRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;Z)V

    return-void
.end method

.method private handleRegisterServiceCallback(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 15

    .line 1644
    sget-boolean v3, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v4, "NsdService"

    if-eqz v3, :cond_b

    const-string v3, "Register a service callback"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1645
    :cond_b
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object v5, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez v6, :cond_1e

    .line 1650
    const-string v0, "Unknown connector in callback registration"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1654
    :cond_1e
    invoke-static {v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v3

    invoke-static {v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v4

    invoke-direct {p0, v3, v4}, Landroid/net/connectivity/com/android/server/NsdService;->checkDataDeliveryPermissions(II)I

    move-result v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v3, :cond_30

    move v3, v7

    goto :goto_31

    :cond_30
    move v3, v8

    :goto_31
    if-nez v3, :cond_47

    .line 1658
    invoke-static {v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v4

    invoke-static {v6}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v5

    invoke-direct {p0, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService;->hasFallbackPermission(II)Z

    move-result v4

    if-eqz v4, :cond_43

    move v9, v7

    goto :goto_48

    .line 1662
    :cond_43
    invoke-virtual {v6, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceInfoCallbackRegistrationFailedPermissions(I)V

    return-void

    :cond_47
    move v9, v8

    .line 1667
    :goto_48
    iget-object v10, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 1668
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->getUniqueId()I

    move-result v2

    .line 1670
    invoke-virtual {v10}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/NsdService;->parseTypeAndSubtype(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v4

    if-nez v4, :cond_5a

    const/4 v4, 0x0

    goto :goto_5e

    .line 1672
    :cond_5a
    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    :goto_5e
    if-nez v4, :cond_65

    const/4 v0, 0x6

    .line 1674
    invoke-virtual {v6, p1, v0, v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceInfoCallbackRegistrationFailed(IIZ)V

    return-void

    .line 1678
    :cond_65
    const-string v3, ".local"

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1680
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartMonitoringSockets()V

    .line 1681
    new-instance v3, Landroid/net/connectivity/com/android/server/NsdService$ServiceInfoListener;

    .line 1682
    invoke-virtual {v10}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    move-object v1, p0

    move-object v0, v3

    move v3, v2

    move v2, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService$ServiceInfoListener;-><init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;Ljava/lang/String;)V

    move v2, v3

    move-object v11, v4

    move-object v3, v0

    .line 1683
    invoke-virtual {v10}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v1

    if-eqz v1, :cond_86

    move v1, v8

    goto :goto_8a

    .line 1684
    :cond_86
    invoke-virtual {v10}, Landroid/net/nsd/NsdServiceInfo;->getInterfaceIndex()I

    move-result v1

    .line 1685
    :goto_8a
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v4

    .line 1686
    invoke-virtual {v10}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v4

    .line 1687
    invoke-virtual {v4, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setInterfaceIndex(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1688
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isAggressiveQueryModeEnabled()Z

    move-result v4

    if-eqz v4, :cond_a3

    const/4 v8, 0x2

    :cond_a3
    invoke-virtual {v1, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setQueryMode(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1691
    invoke-virtual {v10}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setResolveInstanceName(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1692
    invoke-virtual {v1, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setRemoveExpiredService(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1693
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object v1

    .line 1694
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {v4, v11, v3, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->registerListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V

    .line 1697
    invoke-virtual {v10}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v5

    move-object v0, p0

    move v1, p1

    move-object v4, v6

    move v6, v9

    .line 1696
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->storeDiscoveryManagerRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/Network;Z)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    .line 1698
    invoke-virtual {v4, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceInfoCallbackRegistered(I)V

    .line 1699
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Register a ServiceInfoListener "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " for service type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    return-void
.end method

.method private handleResolveService(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 15

    .line 1524
    sget-boolean v3, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v4, "NsdService"

    if-eqz v3, :cond_b

    const-string v3, "Resolve service"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1525
    :cond_b
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object v5, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez v3, :cond_1d

    .line 1530
    const-string v0, "Unknown connector in resolution"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1534
    :cond_1d
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v4

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v5

    invoke-direct {p0, v4, v5}, Landroid/net/connectivity/com/android/server/NsdService;->checkDataDeliveryPermissions(II)I

    move-result v4

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v4, :cond_2f

    move v4, v6

    goto :goto_30

    :cond_2f
    move v4, v7

    :goto_30
    if-nez v4, :cond_46

    .line 1538
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v5

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmPid(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)I

    move-result v8

    invoke-direct {p0, v5, v8}, Landroid/net/connectivity/com/android/server/NsdService;->hasFallbackPermission(II)Z

    move-result v5

    if-eqz v5, :cond_42

    move v8, v6

    goto :goto_47

    .line 1542
    :cond_42
    invoke-virtual {v3, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailedPermissions(I)V

    return-void

    :cond_46
    move v8, v7

    .line 1547
    :goto_47
    iget-object v9, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 1548
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->getUniqueId()I

    move-result v2

    .line 1550
    invoke-virtual {v9}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/NsdService;->parseTypeAndSubtype(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v5

    if-nez v5, :cond_59

    const/4 v5, 0x0

    goto :goto_5d

    .line 1552
    :cond_59
    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    .line 1553
    :goto_5d
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmUseJavaBackend(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z

    move-result v10

    if-nez v10, :cond_73

    iget-object v10, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    iget-object v11, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    .line 1554
    invoke-virtual {v10, v11}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isMdnsDiscoveryManagerEnabled(Landroid/content/Context;)Z

    move-result v10

    if-nez v10, :cond_73

    .line 1555
    invoke-direct {p0, v5}, Landroid/net/connectivity/com/android/server/NsdService;->useDiscoveryManagerForType(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_75

    :cond_73
    move-object v10, v3

    goto :goto_a4

    .line 1585
    :cond_75
    invoke-static {v3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v5

    if-eqz v5, :cond_80

    const/4 v0, 0x3

    .line 1586
    invoke-virtual {v3, p1, v0, v6, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailedImmediately(IIZZ)V

    return-void

    .line 1592
    :cond_80
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartDaemon()V

    .line 1593
    invoke-direct {p0, v2, v9}, Landroid/net/connectivity/com/android/server/NsdService;->resolveService(ILandroid/net/nsd/NsdServiceInfo;)Z

    move-result v5

    if-eqz v5, :cond_9f

    .line 1594
    new-instance v4, Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v4}, Landroid/net/nsd/NsdServiceInfo;-><init>()V

    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fputmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;)V

    .line 1595
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1596
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v5

    const/16 v4, 0xf

    move-object v0, p0

    move v1, p1

    .line 1595
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->storeLegacyRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;IJ)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    return-void

    :cond_9f
    move-object v10, v3

    .line 1598
    invoke-virtual {v10, p1, v7, v6, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailedImmediately(IIZZ)V

    return-void

    :goto_a4
    if-nez v5, :cond_aa

    .line 1557
    invoke-virtual {v10, p1, v7, v7, v4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onResolveServiceFailedImmediately(IIZZ)V

    return-void

    .line 1562
    :cond_aa
    const-string v0, ".local"

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1564
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStartMonitoringSockets()V

    .line 1565
    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$ResolutionListener;

    .line 1566
    invoke-virtual {v9}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    move-object v1, p0

    move v3, v2

    move v2, p1

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService$ResolutionListener;-><init>(Landroid/net/connectivity/com/android/server/NsdService;IILjava/lang/String;Ljava/lang/String;)V

    move v2, v3

    move-object v11, v4

    move-object v3, v0

    .line 1567
    invoke-virtual {v9}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v1

    if-eqz v1, :cond_ca

    move v1, v7

    goto :goto_ce

    .line 1568
    :cond_ca
    invoke-virtual {v9}, Landroid/net/nsd/NsdServiceInfo;->getInterfaceIndex()I

    move-result v1

    .line 1569
    :goto_ce
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v4

    .line 1570
    invoke-virtual {v9}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v4

    .line 1571
    invoke-virtual {v4, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setInterfaceIndex(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1572
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isAggressiveQueryModeEnabled()Z

    move-result v4

    if-eqz v4, :cond_e7

    const/4 v7, 0x2

    :cond_e7
    invoke-virtual {v1, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setQueryMode(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1575
    invoke-virtual {v9}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setResolveInstanceName(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1576
    invoke-virtual {v1, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->setRemoveExpiredService(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;

    move-result-object v1

    .line 1577
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object v1

    .line 1578
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {v4, v11, v3, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->registerListener(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V

    .line 1581
    invoke-virtual {v9}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v5

    move-object v0, p0

    move v1, p1

    move v6, v8

    move-object v4, v10

    .line 1580
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService;->storeDiscoveryManagerRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/Network;Z)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    move-object v3, v4

    .line 1582
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Register a ResolutionListener "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " for service type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    return-void
.end method

.method private handleStopDiscovery(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 6

    .line 1284
    sget-boolean v0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v1, "NsdService"

    if-eqz v0, :cond_b

    const-string v0, "Stop service discovery"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1285
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object p2, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez p2, :cond_1d

    .line 1290
    const-string p0, "Unknown connector in stop discovery"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1294
    :cond_1d
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    .line 1295
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v0, :cond_2f

    .line 1297
    const-string p0, "Unknown client request in STOP_DISCOVERY"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1300
    :cond_2f
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v1

    .line 1304
    instance-of v2, v0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    if-eqz v2, :cond_4f

    .line 1305
    invoke-direct {p0, v0, p1, v1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->stopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1307
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onStopDiscoverySucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 1308
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unregister the DiscoveryListener "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    return-void

    .line 1310
    :cond_4f
    invoke-direct {p0, p1, v1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1311
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/NsdService;->stopServiceDiscovery(I)Z

    move-result p0

    if-eqz p0, :cond_5c

    .line 1312
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onStopDiscoverySucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    return-void

    :cond_5c
    const/4 p0, 0x0

    .line 1314
    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onStopDiscoveryFailed(II)V

    return-void
.end method

.method private handleStopResolution(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 6

    .line 1606
    sget-boolean v0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v1, "NsdService"

    if-eqz v0, :cond_b

    const-string v0, "Stop service resolution"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object p2, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez p2, :cond_1d

    .line 1612
    const-string p0, "Unknown connector in stop resolution"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1616
    :cond_1d
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    .line 1617
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v0, :cond_2f

    .line 1619
    const-string p0, "Unknown client request in STOP_RESOLUTION"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1622
    :cond_2f
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v1

    .line 1626
    instance-of v2, v0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    if-eqz v2, :cond_4f

    .line 1627
    invoke-direct {p0, v0, p1, v1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->stopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1629
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onStopResolutionSucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 1630
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unregister the ResolutionListener "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    return-void

    .line 1632
    :cond_4f
    invoke-direct {p0, p1, v1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1633
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/NsdService;->stopResolveService(I)Z

    move-result p0

    if-eqz p0, :cond_5c

    .line 1634
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onStopResolutionSucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    goto :goto_60

    :cond_5c
    const/4 p0, 0x5

    .line 1636
    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onStopResolutionFailed(II)V

    :goto_60
    const/4 p0, 0x0

    .line 1639
    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fputmResolvedService(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private handleUidImportanceChanged(II)V
    .registers 5

    .line 737
    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mRunningAppActiveImportanceCutoff:I

    .line 739
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mRunningAppActiveUids:Landroid/util/ArraySet;

    if-gt p2, v0, :cond_f

    .line 738
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_17

    .line 739
    :cond_f
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    move-result p1

    :goto_17
    if-eqz p1, :cond_1c

    .line 741
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->updateMulticastLock()V

    :cond_1c
    return-void
.end method

.method private handleUnregisterClient(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;)V
    .registers 3

    .line 1791
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-eqz p1, :cond_19

    .line 1793
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mexpungeAllRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1794
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$misPreSClient(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 1795
    iget p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mLegacyClientCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mLegacyClientCount:I

    .line 1798
    :cond_19
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStopMonitoringSocketsIfNoActiveRequest()V

    .line 1799
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeScheduleStop()V

    return-void
.end method

.method private handleUnregisterOffloadEngine(Landroid/net/connectivity/android/net/nsd/IOffloadEngine;)V
    .registers 7

    .line 1745
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_35

    .line 1748
    :try_start_9
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    .line 1749
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;

    .line 1750
    invoke-interface {p1}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    iget-object v4, v2, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadEngine:Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    invoke-interface {v4}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;->asBinder()Landroid/os/IBinder;

    move-result-object v4

    if-ne v3, v4, :cond_2c

    .line 1751
    iget-object v0, v2, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mInterfaceName:Ljava/lang/String;

    .line 1752
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 1753
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->notifyOffloadStop(Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_9 .. :try_end_29} :catchall_2a

    goto :goto_35

    :catchall_2a
    move-exception p1

    goto :goto_2f

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1758
    :goto_2f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1759
    throw p1

    .line 1758
    :cond_35
    :goto_35
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private handleUnregisterService(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 6

    .line 1482
    sget-boolean v0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v1, "NsdService"

    if-eqz v0, :cond_b

    const-string v0, "unregister service"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1483
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object p2, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez p2, :cond_1d

    .line 1488
    const-string p0, "Unknown connector in unregistration"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1491
    :cond_1d
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    .line 1492
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v0, :cond_2f

    .line 1494
    const-string p0, "Unknown client request in UNREGISTER_SERVICE"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1497
    :cond_2f
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v1

    .line 1498
    invoke-direct {p0, p1, v1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1503
    instance-of v2, v0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;

    if-eqz v2, :cond_49

    .line 1504
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mAdvertiser:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    .line 1505
    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->getAdvertiserMetrics(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;

    move-result-object v2

    .line 1506
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mAdvertiser:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->removeService(I)V

    .line 1507
    invoke-virtual {p2, p1, v0, v2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onUnregisterServiceSucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;)V

    return-void

    .line 1510
    :cond_49
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/NsdService;->unregisterService(I)Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_59

    .line 1511
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;

    invoke-direct {p0, v1, v1, v1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;-><init>(IIII)V

    invoke-virtual {p2, p1, v0, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onUnregisterServiceSucceeded(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;)V

    return-void

    .line 1517
    :cond_59
    invoke-virtual {p2, p1, v1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onUnregisterServiceFailed(II)V

    return-void
.end method

.method private handleUnregisterServiceCallback(ILandroid/net/connectivity/com/android/server/NsdService$ListenerArgs;)V
    .registers 7

    .line 1704
    sget-boolean v0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    const-string v1, "NsdService"

    if-eqz v0, :cond_b

    const-string v0, "Unregister a service callback"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1705
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    iget-object p2, p2, Landroid/net/connectivity/com/android/server/NsdService$ListenerArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    if-nez p2, :cond_1d

    .line 1710
    const-string p0, "Unknown connector in callback unregistration"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1714
    :cond_1d
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    .line 1715
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v0, :cond_2f

    .line 1717
    const-string p0, "Unknown client request in UNREGISTER_SERVICE_CALLBACK"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1720
    :cond_2f
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->-$$Nest$fgetmTransactionId(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)I

    move-result v2

    .line 1721
    instance-of v3, v0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    if-eqz v3, :cond_4f

    .line 1722
    invoke-direct {p0, v0, p1, v2, p2}, Landroid/net/connectivity/com/android/server/NsdService;->stopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    .line 1724
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->onServiceInfoCallbackUnregistered(ILandroid/net/connectivity/com/android/server/NsdService$ClientRequest;)V

    .line 1725
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unregister the ServiceInfoListener "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$mlog(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Ljava/lang/String;)V

    return-void

    .line 1727
    :cond_4f
    const-string p0, "Unregister failed with non-DiscoveryManagerRequest."

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private hasFallbackPermission(II)Z
    .registers 5

    .line 835
    invoke-static {}, Landroid/net/connectivity/android/permission/flags/Flags;->accessLocalNetworkPermissionEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 838
    :cond_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.CONNECTIVITY_USE_RESTRICTED_NETWORKS"

    invoke-virtual {p0, v0, p2, p1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    return v1
.end method

.method private isAnyRequestActive()Z
    .registers 1

    .line 927
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private isOffloadOnlyAllowed()Z
    .registers 3

    .line 1102
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.software.leanback"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_10

    return v0

    :cond_10
    const/16 p0, 0x24

    .line 1111
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ne p0, v1, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    return v0
.end method

.method private isTypeAllowlistedForJavaBackend(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 2717
    :cond_4
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->getTypeAllowlistFlags()Ljava/lang/String;

    move-result-object v1

    .line 2718
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    return v0

    .line 2720
    :cond_11
    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2722
    const-string v2, ","

    invoke-static {v1, v2}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_1f
    if-ge v3, v2, :cond_35

    aget-object v4, v1, v3

    .line 2723
    invoke-virtual {v4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_32

    .line 2724
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v4, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_36

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_35
    const/4 p1, 0x0

    :goto_36
    if-nez p1, :cond_39

    return v0

    .line 2731
    :cond_39
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_version"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$dump$2(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 3

    .line 3379
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClients:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;

    .line 3380
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_a

    :cond_1e
    return-void
.end method

.method private synthetic lambda$dump$3(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 2

    .line 3396
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 2

    const/4 v0, 0x1

    .line 2421
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/NsdService;->sendNsdStateChangeBroadcast(Z)V

    return-void
.end method

.method private synthetic lambda$new$1()V
    .registers 2

    .line 2514
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsSocketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;->setCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase$Callback;)V

    return-void
.end method

.method private maybeScheduleStop()V
    .registers 2

    .line 938
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->isAnyRequestActive()Z

    move-result v0

    if-nez v0, :cond_d

    iget v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mLegacyClientCount:I

    if-nez v0, :cond_d

    .line 939
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->scheduleStop()V

    :cond_d
    return-void
.end method

.method private maybeStartDaemon()V
    .registers 3

    .line 894
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsDaemonStarted:Z

    const-string v1, "NsdService"

    if-eqz v0, :cond_10

    .line 895
    sget-boolean p0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz p0, :cond_f

    const-string p0, "Daemon is already started."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void

    .line 899
    :cond_10
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    if-nez v0, :cond_1a

    .line 900
    const-string p0, "maybeStartDaemon: mMDnsManager is null"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 903
    :cond_1a
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsEventCallback:Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->registerEventListener(Landroid/net/connectivity/android/net/mdns/aidl/IMDnsEventListener;)V

    .line 904
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->startDaemon()V

    const/4 v0, 0x1

    .line 905
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsDaemonStarted:Z

    .line 906
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeScheduleStop()V

    .line 907
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Start mdns_responder daemon"

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private maybeStartMonitoringSockets()V
    .registers 2

    .line 948
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsMonitoringSocketsStarted:Z

    if-eqz v0, :cond_10

    .line 949
    sget-boolean p0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz p0, :cond_f

    const-string p0, "NsdService"

    const-string v0, "Socket monitoring is already started."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void

    .line 953
    :cond_10
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->startMonitoringSockets()V

    const/4 v0, 0x1

    .line 954
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsMonitoringSocketsStarted:Z

    return-void
.end method

.method private maybeStopDaemon()V
    .registers 3

    .line 911
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsDaemonStarted:Z

    const-string v1, "NsdService"

    if-nez v0, :cond_10

    .line 912
    sget-boolean p0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz p0, :cond_f

    const-string p0, "Daemon has not been started."

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void

    .line 916
    :cond_10
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    if-nez v0, :cond_1a

    .line 917
    const-string p0, "maybeStopDaemon: mMDnsManager is null"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 920
    :cond_1a
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsEventCallback:Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->unregisterEventListener(Landroid/net/connectivity/android/net/mdns/aidl/IMDnsEventListener;)V

    .line 921
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->stopDaemon()V

    const/4 v0, 0x0

    .line 922
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsDaemonStarted:Z

    .line 923
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Stop mdns_responder daemon"

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private maybeStopMonitoringSocketsIfNoActiveRequest()V
    .registers 2

    .line 958
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsMonitoringSocketsStarted:Z

    if-nez v0, :cond_5

    goto :goto_b

    .line 959
    :cond_5
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->isAnyRequestActive()Z

    move-result v0

    if-eqz v0, :cond_c

    :goto_b
    return-void

    .line 961
    :cond_c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->requestStopWhenInactive()V

    const/4 v0, 0x0

    .line 962
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mIsMonitoringSocketsStarted:Z

    return-void
.end method

.method public static parseTypeAndSubtype(Ljava/lang/String;)Landroid/util/Pair;
    .registers 4

    .line 2345
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 2346
    :cond_8
    const-string v0, "^(?:(_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62})\\.)?(_[a-zA-Z0-9-_]{1,61}[a-zA-Z0-9]\\._(?:tcp|udp))\\.?((?:,_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62})*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 2347
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 2348
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_19

    return-object v1

    :cond_19
    const/4 v0, 0x2

    .line 2349
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 2351
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 2352
    new-instance v2, Landroid/util/Pair;

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v2, v0, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :cond_33
    const/4 v2, 0x3

    .line 2355
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_54

    .line 2356
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_54

    .line 2357
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 2358
    new-instance v1, Landroid/util/Pair;

    invoke-static {p0}, Ljava/util/List;->of([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    .line 2361
    :cond_54
    new-instance p0, Landroid/util/Pair;

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private registerService(ILandroid/net/nsd/NsdServiceInfo;)Z
    .registers 13

    .line 3197
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    const/4 v1, 0x0

    const-string v2, "NsdService"

    if-nez v0, :cond_d

    .line 3198
    const-string p0, "registerService: mMDnsManager is null"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3202
    :cond_d
    sget-boolean v0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz v0, :cond_2a

    .line 3203
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "registerService: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3205
    :cond_2a
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    .line 3206
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v6

    .line 3207
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v7

    .line 3208
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getTxtRecord()[B

    move-result-object v8

    .line 3209
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->getNetworkInterfaceIndex(Landroid/net/nsd/NsdServiceInfo;)I

    move-result v9

    .line 3210
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object p2

    if-eqz p2, :cond_4c

    if-nez v9, :cond_4c

    .line 3211
    const-string p0, "Interface to register service on not found"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3214
    :cond_4c
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    move v4, p1

    invoke-virtual/range {v3 .. v9}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->registerService(ILjava/lang/String;Ljava/lang/String;I[BI)Z

    move-result p0

    return p0
.end method

.method private removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V
    .registers 5

    .line 998
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;

    if-nez v0, :cond_d

    return-void

    .line 1000
    :cond_d
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1001
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->remove(I)V

    .line 1003
    instance-of p1, v0, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;

    if-eqz p1, :cond_21

    .line 1004
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeScheduleStop()V

    return-void

    .line 1006
    :cond_21
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->maybeStopMonitoringSocketsIfNoActiveRequest()V

    .line 1007
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->updateMulticastLock()V

    return-void
.end method

.method private requestLimitReached(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Z
    .registers 3

    .line 966
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p0

    const/16 v0, 0xc8

    if-lt p0, v0, :cond_25

    .line 967
    sget-boolean p0, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz p0, :cond_23

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Exceeded max outstanding requests "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NsdService"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_23
    const/4 p0, 0x1

    return p0

    :cond_25
    const/4 p0, 0x0

    return p0
.end method

.method private resolveService(ILandroid/net/nsd/NsdServiceInfo;)Z
    .registers 12

    .line 3250
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    const/4 v1, 0x0

    const-string v2, "NsdService"

    if-nez v0, :cond_d

    .line 3251
    const-string p0, "resolveService: mMDnsManager is null"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3254
    :cond_d
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v5

    .line 3255
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v6

    .line 3256
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/NsdService;->getNetworkInterfaceIndex(Landroid/net/nsd/NsdServiceInfo;)I

    move-result v8

    .line 3257
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object p2

    if-eqz p2, :cond_27

    if-nez v8, :cond_27

    .line 3258
    const-string p0, "Interface to resolve service on not found"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3261
    :cond_27
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    const-string v7, "local."

    move v4, p1

    invoke-virtual/range {v3 .. v8}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->resolve(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private scheduleStop()V
    .registers 5

    .line 931
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    const/16 v1, 0x12

    .line 932
    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mCleanupDelayMs:J

    .line 931
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private sendAllOffloadServiceInfos(Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;)V
    .registers 12

    .line 2793
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mInterfaceName:Ljava/lang/String;

    .line 2794
    iget-object v1, p1, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadEngine:Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    .line 2795
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mAdvertiser:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    .line 2796
    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->notifyOffloadStart(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 2797
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "Failed to send offload callback, remote died: "

    const-string v5, "NsdService"

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;

    .line 2808
    :try_start_1e
    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

    invoke-interface {v1, v3}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;->onOffloadServiceUpdated(Landroid/net/nsd/OffloadServiceInfo;)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_23} :catch_24

    goto :goto_e

    :catch_24
    move-exception v3

    .line 2813
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e

    .line 2818
    :cond_39
    iget-wide v2, p1, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadType:J

    const-wide/16 v6, 0xc

    and-long/2addr v2, v6

    const-wide/16 v8, 0x0

    cmp-long p1, v2, v8

    if-eqz p1, :cond_77

    .line 2820
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMdnsDiscoveryManager:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    .line 2821
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->notifyOffloadStart(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 2822
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_77

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    .line 2834
    :try_start_5a
    invoke-static {p1, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->createOffloadServiceInfoFromDiscoveryOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;J)Landroid/net/nsd/OffloadServiceInfo;

    move-result-object p1

    .line 2833
    invoke-interface {v1, p1}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;->onOffloadServiceUpdated(Landroid/net/nsd/OffloadServiceInfo;)V
    :try_end_61
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_61} :catch_62

    goto :goto_4e

    :catch_62
    move-exception p1

    .line 2842
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4e

    :cond_77
    return-void
.end method

.method private sendNsdStateChangeBroadcast(Z)V
    .registers 4

    .line 3184
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.nsd.STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x4000000

    .line 3185
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    if-eqz p1, :cond_10

    const/4 p1, 0x2

    goto :goto_11

    :cond_10
    const/4 p1, 0x1

    .line 3187
    :goto_11
    const-string v1, "nsd_state"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3188
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendOffloadServiceInfosUpdate(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;Z)V
    .registers 10

    .line 2850
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    const/4 v1, 0x0

    .line 2883
    :goto_7
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_66

    .line 2854
    :try_start_b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;

    .line 2855
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mInterfaceName:Ljava/lang/String;

    .line 2856
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    iget-wide v2, v2, Landroid/net/connectivity/com/android/server/NsdService$OffloadEngineInfo;->mOffloadType:J

    .line 2858
    invoke-virtual {p2}, Landroid/net/nsd/OffloadServiceInfo;->getOffloadType()J

    move-result-wide v4
    :try_end_1f
    .catchall {:try_start_b .. :try_end_1f} :catchall_35

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_27

    goto :goto_5d

    .line 2874
    :cond_27
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    if-eqz p3, :cond_39

    .line 2871
    :try_start_2b
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    invoke-interface {v2, p2}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;->onOffloadServiceRemoved(Landroid/net/nsd/OffloadServiceInfo;)V

    goto :goto_5d

    :catchall_35
    move-exception p1

    goto :goto_60

    :catch_37
    move-exception v2

    goto :goto_43

    .line 2874
    :cond_39
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;

    invoke-interface {v2, p2}, Landroid/net/connectivity/android/net/nsd/IOffloadEngine;->onOffloadServiceUpdated(Landroid/net/nsd/OffloadServiceInfo;)V
    :try_end_42
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_42} :catch_37
    .catchall {:try_start_2b .. :try_end_42} :catchall_35

    goto :goto_5d

    .line 2879
    :goto_43
    :try_start_43
    const-string v3, "NsdService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to send offload callback, remote died: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catchall {:try_start_43 .. :try_end_5d} :catchall_35

    :cond_5d
    :goto_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 2883
    :goto_60
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mOffloadEngines:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 2884
    throw p1

    .line 2883
    :cond_66
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private static setServiceNetworkForCallback(Landroid/net/nsd/NsdServiceInfo;II)V
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_17

    const/16 v1, 0x63

    if-eq p1, v1, :cond_10

    .line 2295
    new-instance p2, Landroid/net/Network;

    invoke-direct {p2, p1}, Landroid/net/Network;-><init>(I)V

    invoke-virtual {p0, p2}, Landroid/net/nsd/NsdServiceInfo;->setNetwork(Landroid/net/Network;)V

    return-void

    .line 2291
    :cond_10
    invoke-virtual {p0, v0}, Landroid/net/nsd/NsdServiceInfo;->setNetwork(Landroid/net/Network;)V

    .line 2292
    invoke-virtual {p0, p2}, Landroid/net/nsd/NsdServiceInfo;->setInterfaceIndex(I)V

    return-void

    .line 2282
    :cond_17
    invoke-virtual {p0, v0}, Landroid/net/nsd/NsdServiceInfo;->setNetwork(Landroid/net/Network;)V

    return-void
.end method

.method private stopDiscoveryManagerRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V
    .registers 5

    .line 1036
    invoke-static {p4, p1}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$munregisterMdnsListenerFromRequest(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;)Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    .line 1037
    invoke-direct {p0, p2, p3, p4}, Landroid/net/connectivity/com/android/server/NsdService;->removeRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;)V

    return-void
.end method

.method private stopGetAddrInfo(I)Z
    .registers 2

    .line 3362
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    if-nez p0, :cond_d

    .line 3363
    const-string p0, "NsdService"

    const-string p1, "stopGetAddrInfo: mMDnsManager is null"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 3366
    :cond_d
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->stopOperation(I)Z

    move-result p0

    return p0
.end method

.method private stopResolveService(I)Z
    .registers 2

    .line 3346
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    if-nez p0, :cond_d

    .line 3347
    const-string p0, "NsdService"

    const-string p1, "stopResolveService: mMDnsManager is null"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 3350
    :cond_d
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->stopOperation(I)Z

    move-result p0

    return p0
.end method

.method private stopServiceDiscovery(I)Z
    .registers 2

    .line 3242
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    if-nez p0, :cond_d

    .line 3243
    const-string p0, "NsdService"

    const-string p1, "stopServiceDiscovery: mMDnsManager is null"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 3246
    :cond_d
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->stopOperation(I)Z

    move-result p0

    return p0
.end method

.method private storeAdvertiserRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/nsd/NsdServiceInfo;Z)V
    .registers 16

    .line 987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 988
    invoke-virtual {p4}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 989
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object v0

    new-instance v2, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;

    .line 990
    invoke-virtual {p4}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v4

    iget-object p4, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 991
    invoke-virtual {p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    const/4 v9, 0x0

    move v3, p2

    move v8, p5

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;-><init>(ILandroid/net/Network;Ljava/lang/String;JZLandroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 989
    invoke-virtual {v0, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 992
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {p1, v3, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 993
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->updateMulticastLock()V

    return-void
.end method

.method private storeDiscoveryManagerRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;Landroid/net/Network;Z)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;
    .registers 15

    .line 1014
    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mClock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1015
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v4

    const/4 v7, 0x0

    move v1, p2

    move-object v2, p3

    move-object v3, p5

    move v6, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;-><init>(ILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/Network;JZLandroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 1016
    invoke-static {p4}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1017
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {p1, v1, p4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1018
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->updateMulticastLock()V

    return-object v0
.end method

.method private storeLegacyRequestMap(IILandroid/net/connectivity/com/android/server/NsdService$ClientInfo;IJ)Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;
    .registers 13

    .line 975
    new-instance v0, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;

    const/4 v5, 0x0

    move v1, p2

    move v2, p4

    move-wide v3, p5

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;-><init>(IIJLandroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 977
    invoke-static {p3}, Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;->-$$Nest$fgetmClientRequests(Landroid/net/connectivity/com/android/server/NsdService$ClientInfo;)Landroid/util/SparseArray;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 978
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mTransactionIdToClientInfoMap:Landroid/util/SparseArray;

    invoke-virtual {p1, v1, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 980
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->cancelStop()V

    return-object v0
.end method

.method private truncateServiceName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/16 p0, 0x3f

    .line 1031
    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->truncateServiceName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private unescape(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 2304
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v0, 0x0

    .line 2305
    :goto_a
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_69

    .line 2306
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5c

    if-ne v1, v2, :cond_63

    add-int/lit8 v1, v0, 0x1

    .line 2308
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const-string v4, "Unexpected end of escape sequence in: "

    const-string v5, "NsdService"

    if-lt v1, v3, :cond_2c

    .line 2309
    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_69

    .line 2312
    :cond_2c
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v6, 0x2e

    if-eq v3, v6, :cond_61

    if-eq v3, v2, :cond_61

    add-int/lit8 v1, v0, 0x3

    .line 2314
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_46

    .line 2315
    invoke-virtual {v4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_69

    :cond_46
    add-int/lit8 v3, v3, -0x30

    mul-int/lit8 v3, v3, 0x64

    add-int/lit8 v0, v0, 0x2

    .line 2318
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    mul-int/lit8 v0, v0, 0xa

    add-int/2addr v3, v0

    .line 2319
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v3, v0

    int-to-char v0, v3

    move v7, v1

    move v1, v0

    move v0, v7

    goto :goto_63

    :cond_61
    move v0, v1

    move v1, v3

    .line 2323
    :cond_63
    :goto_63
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 2325
    :cond_69
    :goto_69
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private unregisterService(I)Z
    .registers 2

    .line 3219
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mMDnsManager:Landroid/net/connectivity/android/net/nsd/MDnsManager;

    if-nez p0, :cond_d

    .line 3220
    const-string p0, "NsdService"

    const-string p1, "unregisterService: mMDnsManager is null"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 3223
    :cond_d
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/nsd/MDnsManager;->stopOperation(I)Z

    move-result p0

    return p0
.end method

.method private updateMulticastLock()V
    .registers 4

    .line 754
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NsdService;->getMulticastLockNeededUid()I

    move-result v0

    if-ltz v0, :cond_3b

    .line 755
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHeldMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-nez v1, :cond_3b

    .line 756
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 757
    const-string v2, "NsdService"

    if-nez v1, :cond_1e

    .line 758
    const-string p0, "Got a TRANSPORT_WIFI network without WifiManager"

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 761
    :cond_1e
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHeldMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 762
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    .line 763
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Taking multicast lock for uid "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    return-void

    :cond_3b
    if-gez v0, :cond_4e

    .line 764
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHeldMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_4e

    .line 765
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    const/4 v0, 0x0

    .line 766
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHeldMulticastLock:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 767
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Released multicast lock"

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    :cond_4e
    return-void
.end method

.method private useAdvertiserForType(Ljava/lang/String;)Z
    .registers 3

    .line 2740
    const-string v0, "mdns_advertiser_allowlist_"

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService;->isTypeAllowlistedForJavaBackend(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private useDiscoveryManagerForType(Ljava/lang/String;)Z
    .registers 3

    .line 2736
    const-string v0, "mdns_discovery_manager_allowlist_"

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService;->isTypeAllowlistedForJavaBackend(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public connect(Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;ZLjava/lang/String;)Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;
    .registers 14

    .line 2976
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERNET"

    const-string v2, "NsdService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 2977
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->getCallingUid()I

    move-result v7

    .line 2978
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mDeps:Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->getCallingPid()I

    move-result v8

    .line 2979
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mEnablePicker:Z

    if-eqz v0, :cond_20

    .line 2980
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    invoke-static {v0, v7, p3}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforcePackageNameMatchesUid(Landroid/content/Context;ILjava/lang/String;)V

    :goto_1e
    move-object v9, p3

    goto :goto_23

    .line 2982
    :cond_20
    const-string p3, ""

    goto :goto_1e

    :goto_23
    if-eqz p1, :cond_53

    .line 2987
    sget-boolean p3, Landroid/net/connectivity/com/android/server/NsdService;->DBG:Z

    if-eqz p3, :cond_3a

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "New client connect. useJavaBackend="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2988
    :cond_3a
    new-instance v4, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    const/4 p3, 0x0

    invoke-direct {v4, p0, p3}, Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 2989
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    new-instance v3, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;

    move-object v5, p1

    move v6, p2

    invoke-direct/range {v3 .. v9}, Landroid/net/connectivity/com/android/server/NsdService$ConnectorArgs;-><init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;ZIILjava/lang/String;)V

    const/16 p1, 0x15

    invoke-virtual {p0, p1, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-object v4

    .line 2985
    :cond_53
    const-string p0, "Unknown client callback from uid="

    invoke-static {p0, v7}, Landroid/net/connectivity/com/android/server/BpfNetMaps$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 3371
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService;->mContext:Landroid/content/Context;

    const-string p3, "NsdService"

    invoke-static {p1, p3, p2}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result p1

    if-nez p1, :cond_b

    return-void

    .line 3373
    :cond_b
    new-instance p1, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    const-string p3, "  "

    invoke-direct {p1, p2, p3}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 3376
    const-string p2, "Active clients:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3377
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 3378
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    new-instance p3, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    const-wide/16 v0, 0x2710

    invoke-static {p2, p3, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->runWithScissorsForDump(Landroid/os/Handler;Ljava/lang/Runnable;J)Z

    .line 3383
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 3386
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3387
    const-string p2, "Logs:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3388
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 3389
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mServiceLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->reverseDump(Ljava/io/PrintWriter;)V

    .line 3390
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 3393
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3394
    const-string p2, "DiscoveryManager:"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3395
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 3396
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    new-instance p3, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda4;

    invoke-direct {p3, p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$$ExternalSyntheticLambda4;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V

    invoke-static {p2, p3, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->runWithScissorsForDump(Landroid/os/Handler;Ljava/lang/Runnable;J)Z

    .line 3397
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void
.end method
