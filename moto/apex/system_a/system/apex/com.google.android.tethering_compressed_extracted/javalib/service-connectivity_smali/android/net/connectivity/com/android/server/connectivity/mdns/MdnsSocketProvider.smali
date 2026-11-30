.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;
    }
.end annotation


# static fields
.field private static final DBG:Z

.field private static final LOCAL_NET:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;


# instance fields
.field private final mActiveNetworkCapabilities:Landroid/util/ArrayMap;

.field private final mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

.field private final mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

.field private final mContext:Landroid/content/Context;

.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mIfaceIdxToLinkProperties:Landroid/util/SparseArray;

.field private final mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private final mLocalOnlyInterfaces:Ljava/util/List;

.field private final mLooper:Landroid/os/Looper;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private mMonitoringSockets:Z

.field private final mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private final mNetworkSockets:Landroid/util/ArrayMap;

.field private final mNoSocketNetworks:Landroid/util/ArrayMap;

.field private final mPacketReadBuffer:[B

.field private mRequestStop:Z

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mSocketNetlinkMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

.field private final mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

.field private final mTetherInterfaceSockets:Landroid/util/ArrayMap;

.field private final mTetheredInterfaces:Ljava/util/List;

.field private final mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

.field private final mUseNetworkCallbackForLocalNetworks:Z

.field private mWifiP2pTetherInterface:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveNetworkCapabilities(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworkCapabilities:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveNetworksLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIfaceIdxToLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mIfaceIdxToLinkProperties:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalOnlyInterfaces(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mLocalOnlyInterfaces:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMonitoringSockets(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMonitoringSockets:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTetherInterfaceSockets(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTetheredInterfaces(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetheredInterfaces:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUseNetworkCallbackForLocalNetworks(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mUseNetworkCallbackForLocalNetworks:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mWifiP2pTetherInterface:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmWifiP2pTetherInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mWifiP2pTetherInterface:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateLPForTetheredInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/lang/String;I)Landroid/net/LinkProperties;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createLPForTetheredInterface(Ljava/lang/String;I)Landroid/net/LinkProperties;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcreateSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleLinkPropertiesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/Network;Landroid/net/LinkProperties;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->handleLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleTetherInterfacesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/util/List;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->handleTetherInterfacesChanged(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhasAllNetworksRequest(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->hasAllNetworksRequest()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeUpdateTetheringSocketAddress(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->maybeUpdateTetheringSocketAddress(ILjava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveNetworkSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/Network;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->removeNetworkSocket(Landroid/net/Network;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveTetherInterfaceSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->removeTetherInterfaceSocket(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetLOCAL_NET()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->LOCAL_NET:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetWifiP2pInterface(Landroid/net/wifi/p2p/WifiP2pGroup;Landroid/net/wifi/p2p/WifiP2pInfo;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->getWifiP2pInterface(Landroid/net/wifi/p2p/WifiP2pGroup;Landroid/net/wifi/p2p/WifiP2pInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 80
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->DBG:Z

    sput-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->DBG:Z

    .line 911
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$4;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$4;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->LOCAL_NET:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 13

    .line 185
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    invoke-direct {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
    .registers 10

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    .line 95
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNoSocketNetworks:Landroid/util/ArrayMap;

    .line 96
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    .line 97
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

    .line 99
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworkCapabilities:Landroid/util/ArrayMap;

    .line 101
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mLocalOnlyInterfaces:Ljava/util/List;

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetheredInterfaces:Ljava/util/List;

    .line 107
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mIfaceIdxToLinkProperties:Landroid/util/SparseArray;

    const/16 v0, 0x800

    .line 108
    new-array v0, v0, [B

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mPacketReadBuffer:[B

    const/4 v0, 0x0

    .line 112
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMonitoringSockets:Z

    .line 113
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mRequestStop:Z

    const/4 v0, 0x0

    .line 114
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mWifiP2pTetherInterface:Ljava/lang/String;

    .line 117
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 193
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mContext:Landroid/content/Context;

    .line 194
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mLooper:Landroid/os/Looper;

    .line 195
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    .line 196
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    .line 197
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 198
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    .line 199
    iget-boolean p2, p6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mUseNetworkCallbackForLocalNetworks:Z

    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mUseNetworkCallbackForLocalNetworks:Z

    .line 200
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    .line 201
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 229
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$3;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

    .line 241
    const-string p2, "NetlinkMonitor"

    .line 242
    invoke-virtual {p4, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p2

    new-instance p4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;

    invoke-direct {p4, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMessageProcessor;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider-IA;)V

    .line 241
    invoke-virtual {p3, v2, p2, p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;->createSocketNetlinkMonitor(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetLinkMonitorCallBack;)Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketNetlinkMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

    .line 251
    new-instance p0, Landroid/content/IntentFilter;

    const-string p2, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-direct {p0, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 253
    invoke-virtual {p1, v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private createLPForTetheredInterface(Ljava/lang/String;I)Landroid/net/LinkProperties;
    .registers 4

    .line 502
    new-instance v0, Landroid/net/LinkProperties;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mIfaceIdxToLinkProperties:Landroid/util/SparseArray;

    .line 503
    invoke-virtual {p0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/LinkProperties;

    invoke-direct {v0, p0}, Landroid/net/LinkProperties;-><init>(Landroid/net/LinkProperties;)V

    .line 504
    invoke-virtual {v0, p1}, Landroid/net/LinkProperties;->setInterfaceName(Ljava/lang/String;)V

    return-object v0
.end method

.method private createSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V
    .registers 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 545
    const-string v2, "Create socket on net:"

    const-string v3, "networkCapabilities is missing for key: "

    invoke-virtual/range {p2 .. p2}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_16

    .line 547
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Can not create socket with null interface name."

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    return-void

    .line 552
    :cond_16
    :try_start_16
    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    .line 553
    invoke-virtual {v5, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;->getNetworkInterfaceByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;

    move-result-object v5

    .line 558
    sget-object v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->LOCAL_NET:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;

    const/4 v7, 0x0

    if-ne v0, v6, :cond_23

    move-object v8, v7

    goto :goto_32

    .line 561
    :cond_23
    iget-object v8, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworkCapabilities:Landroid/util/ArrayMap;

    move-object v9, v0

    check-cast v9, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;

    invoke-static {v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->-$$Nest$fgetmNetwork(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;)Landroid/net/Network;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/NetworkCapabilities;

    :goto_32
    if-eqz v8, :cond_3c

    .line 566
    invoke-virtual {v8}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object v3

    goto :goto_55

    :catch_39
    move-exception v0

    goto/16 :goto_100

    :cond_3c
    const/4 v9, 0x0

    if-ne v0, v6, :cond_42

    .line 568
    new-array v3, v9, [I

    goto :goto_55

    .line 570
    :cond_42
    iget-object v10, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    .line 571
    new-array v3, v9, [I

    :goto_55
    if-nez v5, :cond_58

    goto :goto_9d

    :cond_58
    if-ne v0, v6, :cond_5c

    :goto_5a
    move-object v10, v7

    goto :goto_64

    .line 577
    :cond_5c
    move-object v7, v0

    check-cast v7, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;

    invoke-static {v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;->-$$Nest$fgetmNetwork(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;)Landroid/net/Network;

    move-result-object v7

    goto :goto_5a

    .line 578
    :goto_64
    invoke-virtual/range {p2 .. p2}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v7

    if-eqz v8, :cond_79

    .line 579
    iget-boolean v9, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mUseNetworkCallbackForLocalNetworks:Z

    if-nez v9, :cond_6f

    goto :goto_79

    .line 580
    :cond_6f
    invoke-virtual {v8}, Landroid/net/NetworkCapabilities;->getCapabilities()[I

    move-result-object v8

    invoke-static {v8}, Landroid/net/connectivity/com/android/net/module/util/BitUtils;->packBits([I)J

    move-result-wide v8

    :goto_77
    move-wide v13, v8

    goto :goto_7c

    :cond_79
    :goto_79
    const-wide/16 v8, 0x0

    goto :goto_77

    .line 581
    :goto_7c
    new-instance v9, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 582
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->getIndex()I

    move-result v11

    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-direct/range {v9 .. v14}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;-><init>(Landroid/net/Network;ILjava/lang/String;J)V

    .line 584
    invoke-direct {v1, v5, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->isMdnsCapableInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;[I)Z

    move-result v8

    if-nez v8, :cond_9e

    .line 585
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsMdnsScanOffloadEnabled:Z

    if-eqz v0, :cond_9d

    .line 586
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNoSocketNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v0, v10, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 587
    invoke-direct {v1, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->notifyNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_9d
    :goto_9d
    return-void

    .line 592
    :cond_9e
    iget-object v8, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", ifName:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 593
    iget-object v11, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    .line 594
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->getNetworkInterface()Ljava/net/NetworkInterface;

    move-result-object v12

    iget-object v14, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mLooper:Landroid/os/Looper;

    iget-object v15, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mPacketReadBuffer:[B

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-class v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 596
    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 595
    invoke-virtual {v2, v5}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v16

    const/16 v13, 0x14e9

    .line 593
    invoke-virtual/range {v11 .. v16}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;->createMdnsInterfaceSocket(Ljava/net/NetworkInterface;ILandroid/os/Looper;[BLandroid/net/connectivity/com/android/net/module/util/SharedLog;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    move-result-object v2

    .line 600
    new-instance v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    invoke-direct {v5, v2, v7, v3, v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;[ILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    if-ne v0, v6, :cond_f4

    .line 602
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f9

    .line 604
    :cond_f4
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0, v10, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    :goto_f9
    invoke-virtual {v2, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->joinGroup(Ljava/util/List;)V

    .line 610
    invoke-direct {v1, v10, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->notifySocketCreated(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;)V
    :try_end_ff
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_ff} :catch_39

    return-void

    .line 612
    :goto_100
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v2, "Create socket failed ifName:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static getWifiP2pInterface(Landroid/net/wifi/p2p/WifiP2pGroup;Landroid/net/wifi/p2p/WifiP2pInfo;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_10

    if-nez p1, :cond_6

    goto :goto_10

    .line 174
    :cond_6
    iget-boolean p1, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupFormed:Z

    if-nez p1, :cond_b

    return-object v0

    .line 177
    :cond_b
    invoke-virtual {p0}, Landroid/net/wifi/p2p/WifiP2pGroup;->getInterface()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    :goto_10
    return-object v0
.end method

.method private handleLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .registers 6

    .line 457
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->matchRequestedNetwork(Landroid/net/Network;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 459
    sget-boolean p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->DBG:Z

    if-eqz p2, :cond_49

    .line 460
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Ignore LinkProperties change. There is no request for the Network:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    return-void

    .line 466
    :cond_23
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;-><init>(Landroid/net/Network;)V

    .line 467
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    .line 468
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNoSocketNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    if-nez v1, :cond_40

    if-nez v2, :cond_40

    .line 470
    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V

    return-void

    :cond_40
    if-eqz v1, :cond_49

    .line 472
    invoke-virtual {p2}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object p2

    invoke-direct {p0, p1, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->updateSocketInfoAddress(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;Ljava/util/List;)V

    :cond_49
    return-void
.end method

.method private handleTetherInterfacesChanged(Ljava/util/List;Ljava/util/List;)V
    .registers 9

    .line 509
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->hasAllNetworksRequest()Z

    move-result v0

    if-nez v0, :cond_18

    .line 513
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->DBG:Z

    if-eqz v0, :cond_11

    .line 514
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Ignore tether interfaces change. There is no request for all networks."

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 517
    :cond_11
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 518
    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 522
    :cond_18
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 524
    iget-object v1, v0, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->added:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_23
    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_63

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 526
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    if-eqz v3, :cond_51

    .line 528
    sget-boolean v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->DBG:Z

    if-eqz v3, :cond_23

    .line 529
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Socket is existed for interface:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    goto :goto_23

    .line 534
    :cond_51
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {v3, v2, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;->getNetworkInterfaceIndexByName(Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)I

    move-result v3

    .line 535
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->LOCAL_NET:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;

    invoke-direct {p0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createLPForTetheredInterface(Ljava/lang/String;I)Landroid/net/LinkProperties;

    move-result-object v2

    invoke-direct {p0, v4, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V

    goto :goto_23

    .line 537
    :cond_63
    iget-object v0, v0, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;->removed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_69
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_79

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 538
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->removeTetherInterfaceSocket(Ljava/lang/String;)V

    goto :goto_69

    .line 540
    :cond_79
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 541
    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private hasAllNetworksRequest()Z
    .registers 2

    .line 453
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->containsValue(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private isMdnsCapableInterface(Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;[I)Z
    .registers 5

    const/4 v0, 0x0

    .line 620
    :try_start_1
    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result v1

    if-nez v1, :cond_38

    const/16 v1, 0x9

    .line 621
    invoke-static {p2, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result v1

    if-nez v1, :cond_38

    .line 622
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->isLoopback()Z

    move-result v1

    if-nez v1, :cond_38

    .line 623
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->isVirtual()Z

    move-result v1

    if-nez v1, :cond_38

    .line 624
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->isUp()Z

    move-result v1

    if-nez v1, :cond_22

    goto :goto_38

    :cond_22
    const/4 v1, 0x4

    .line 629
    invoke-static {p2, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result v1

    if-nez v1, :cond_33

    const/4 v1, 0x1

    .line 630
    invoke-static {p2, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([II)Z

    move-result p2

    if-eqz p2, :cond_33

    return v1

    :catch_31
    move-exception p1

    goto :goto_39

    .line 639
    :cond_33
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/NetworkInterfaceWrapper;->supportsMulticast()Z

    move-result p0
    :try_end_37
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_37} :catch_31

    return p0

    :cond_38
    :goto_38
    return v0

    .line 641
    :goto_39
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string p2, "Error checking interface flags"

    invoke-virtual {p0, p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private matchRequestedNetwork(Landroid/net/Network;)Z
    .registers 3

    .line 448
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->hasAllNetworksRequest()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    .line 449
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->containsValue(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method

.method private maybeStopMonitoringSockets()V
    .registers 3

    .line 409
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMonitoringSockets:Z

    if-nez v0, :cond_5

    goto :goto_5c

    .line 410
    :cond_5
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mRequestStop:Z

    if-nez v0, :cond_a

    goto :goto_5c

    .line 413
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 414
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Stop monitoring sockets."

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 415
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 416
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 418
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mUseNetworkCallbackForLocalNetworks:Z

    if-nez v0, :cond_3b

    .line 419
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/TetheringManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/TetheringManager;

    .line 421
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

    invoke-virtual {v0, v1}, Landroid/net/TetheringManager;->unregisterTetheringEventCallback(Landroid/net/TetheringManager$TetheringEventCallback;)V

    .line 424
    :cond_3b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 425
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 426
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNoSocketNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 427
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 428
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mLocalOnlyInterfaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 429
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetheredInterfaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 430
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMonitoringSockets:Z

    :cond_5c
    :goto_5c
    return-void
.end method

.method private maybeUpdateTetheringSocketAddress(ILjava/util/List;)V
    .registers 7

    const/4 v0, 0x0

    .line 478
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_2b

    .line 479
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 480
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {v2, v1, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;->getNetworkInterfaceIndexByName(Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)I

    move-result v1

    if-ne v1, p1, :cond_28

    .line 482
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    .line 483
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    const/4 v0, 0x0

    .line 482
    invoke-direct {p0, v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->updateSocketInfoAddress(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;Ljava/util/List;)V

    return-void

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2b
    return-void
.end method

.method private notifyAddressesChanged(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;Ljava/util/List;)V
    .registers 8

    const/4 v0, 0x0

    .line 719
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 720
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 721
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isNetworkMatched(Landroid/net/Network;Landroid/net/Network;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 722
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;

    iget-object v2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-object v3, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 723
    invoke-interface {v1, v2, v3, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onAddressesChanged(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    return-void
.end method

.method private notifyInterfaceDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;)V
    .registers 7

    const/4 v0, 0x0

    .line 708
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 709
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 710
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isNetworkMatched(Landroid/net/Network;Landroid/net/Network;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 711
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;

    iget-object v2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-object v3, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 712
    invoke-interface {v1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onInterfaceDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    return-void
.end method

.method private notifyNetworkWithNoSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 5

    const/4 v0, 0x0

    .line 697
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 698
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 699
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isNetworkMatched(Landroid/net/Network;Landroid/net/Network;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 700
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    .line 701
    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;

    .line 702
    invoke-interface {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onNetworkWithNoSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    return-void
.end method

.method private notifyNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 5

    const/4 v0, 0x0

    .line 686
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 687
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 688
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isNetworkMatched(Landroid/net/Network;Landroid/net/Network;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 689
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    .line 690
    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;

    .line 691
    invoke-interface {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    return-void
.end method

.method private notifySocketCreated(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;)V
    .registers 8

    const/4 v0, 0x0

    .line 674
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_34

    .line 675
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 676
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->isNetworkMatched(Landroid/net/Network;Landroid/net/Network;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 677
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;

    iget-object v2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-object v3, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    iget-object v4, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mAddresses:Ljava/util/List;

    invoke-interface {v1, v2, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V

    .line 679
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    iget-object v2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    iget-object v3, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mTransports:[I

    invoke-interface {v1, p1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;->onSocketRequestFulfilled(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[I)V

    :cond_31
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_34
    return-void
.end method

.method private removeNetworkSocket(Landroid/net/Network;)V
    .registers 6

    .line 647
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsMdnsScanOffloadEnabled:Z

    if-eqz v0, :cond_2f

    .line 648
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNoSocketNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    if-eqz v0, :cond_2f

    .line 650
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Notifying socket clients about network = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " without socket got destroyed with socket key = "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 652
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->notifyNetworkWithNoSocketDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void

    .line 656
    :cond_2f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    if-nez v0, :cond_3a

    return-void

    .line 658
    :cond_3a
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->destroy()V

    .line 659
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->notifyInterfaceDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;)V

    .line 660
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-interface {v1, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;->onSocketDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    .line 661
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remove socket on net:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private removeTetherInterfaceSocket(Ljava/lang/String;)V
    .registers 5

    .line 665
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    if-nez v0, :cond_b

    return-void

    .line 667
    :cond_b
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->destroy()V

    const/4 v1, 0x0

    .line 668
    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->notifyInterfaceDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;)V

    .line 669
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-interface {v2, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;->onSocketDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    .line 670
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remove socket on ifName:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private retrieveAndNotifySocketFromInterface(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V
    .registers 6

    .line 751
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    if-nez v0, :cond_1c

    .line 753
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$Dependencies;->getNetworkInterfaceIndexByName(Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)I

    move-result p2

    .line 755
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->LOCAL_NET:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;

    .line 757
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createLPForTetheredInterface(Ljava/lang/String;I)Landroid/net/LinkProperties;

    move-result-object p1

    .line 755
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V

    return-void

    .line 760
    :cond_1c
    iget-object p1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mAddresses:Ljava/util/List;

    invoke-interface {p2, p1, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V

    .line 761
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    iget-object p1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    iget-object p2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mTransports:[I

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;->onSocketRequestFulfilled(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[I)V

    return-void
.end method

.method private retrieveAndNotifySocketFromNetwork(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V
    .registers 7

    .line 729
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    .line 730
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNoSocketNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    if-eqz v0, :cond_25

    .line 733
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mAddresses:Ljava/util/List;

    invoke-interface {p2, v1, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;)V

    .line 735
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    iget-object p2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mTransports:[I

    invoke-interface {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;->onSocketRequestFulfilled(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;[I)V

    return-void

    :cond_25
    if-eqz v1, :cond_2b

    .line 738
    invoke-interface {p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;->onNoSocketCreated(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    return-void

    .line 740
    :cond_2b
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/LinkProperties;

    if-nez p2, :cond_4d

    .line 743
    sget-boolean p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->DBG:Z

    if-eqz p2, :cond_4c

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "There is no LinkProperties for this network:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    :cond_4c
    return-void

    .line 746
    :cond_4d
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkAsKey;-><init>(Landroid/net/Network;)V

    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->createSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$NetworkKey;Landroid/net/LinkProperties;)V

    return-void
.end method

.method private updateSocketInfoAddress(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;Ljava/util/List;)V
    .registers 5

    .line 493
    iget-object v0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mAddresses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 494
    iget-object v0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mAddresses:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 496
    iget-object v0, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v0, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->joinGroup(Ljava/util/List;)V

    .line 498
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->notifyAddressesChanged(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public requestSocket(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V
    .registers 6

    .line 774
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 775
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestSocket for net:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 776
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_74

    const/4 p1, 0x0

    .line 780
    :goto_20
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-ge p1, v0, :cond_36

    .line 781
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mActiveNetworksLinkProperties:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Network;

    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->retrieveAndNotifySocketFromNetwork(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_20

    .line 784
    :cond_36
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mLocalOnlyInterfaces:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 785
    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->retrieveAndNotifySocketFromInterface(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    goto :goto_3c

    .line 788
    :cond_4c
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetheredInterfaces:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_52
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_62

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 789
    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->retrieveAndNotifySocketFromInterface(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    goto :goto_52

    .line 792
    :cond_62
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mWifiP2pTetherInterface:Ljava/lang/String;

    if-eqz p1, :cond_73

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mLocalOnlyInterfaces:Ljava/util/List;

    .line 793
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_73

    .line 794
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mWifiP2pTetherInterface:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->retrieveAndNotifySocketFromInterface(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    :cond_73
    return-void

    .line 797
    :cond_74
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->retrieveAndNotifySocketFromNetwork(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V

    return-void
.end method

.method public requestStopWhenInactive()V
    .registers 2

    .line 438
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 439
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMonitoringSockets:Z

    if-nez v0, :cond_11

    .line 440
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Monitoring sockets hasn\'t been started."

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    return-void

    :cond_11
    const/4 v0, 0x1

    .line 443
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mRequestStop:Z

    .line 444
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->maybeStopMonitoringSockets()V

    return-void
.end method

.method public startMonitoringSockets()V
    .registers 5

    .line 374
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    const/4 v0, 0x0

    .line 375
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mRequestStop:Z

    .line 376
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMonitoringSockets:Z

    .line 380
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    if-eqz v0, :cond_14

    .line 377
    const-string p0, "Already monitoring sockets."

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    return-void

    .line 380
    :cond_14
    const-string v0, "Start monitoring sockets."

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 381
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 382
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    .line 381
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 385
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mUseNetworkCallbackForLocalNetworks:Z

    if-nez v0, :cond_54

    .line 386
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/TetheringManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/TetheringManager;

    .line 388
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

    invoke-virtual {v0, v2, v1}, Landroid/net/TetheringManager;->registerTetheringEventCallback(Ljava/util/concurrent/Executor;Landroid/net/TetheringManager$TetheringEventCallback;)V

    .line 392
    :cond_54
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketNetlinkMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 393
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketNetlinkMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_6b
    const/4 v0, 0x1

    .line 395
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mMonitoringSockets:Z

    return-void
.end method

.method public startNetLinkMonitor()V
    .registers 2

    .line 401
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 402
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketNetlinkMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 403
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketNetlinkMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/AbstractSocketNetlinkMonitor;->startMonitoring()V

    :cond_12
    return-void
.end method

.method public unrequestSocket(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketCallback;)V
    .registers 7

    .line 803
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mHandler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 804
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "unrequestSocket"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 805
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mCallbacksToRequestedNetworks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 806
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->hasAllNetworksRequest()Z

    move-result p1

    if-eqz p1, :cond_18

    return-void

    .line 812
    :cond_18
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_20
    const-string v0, " after unrequestSocket"

    if-ltz p1, :cond_60

    .line 813
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Network;

    .line 814
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->matchRequestedNetwork(Landroid/net/Network;)Z

    move-result v2

    if-eqz v2, :cond_33

    goto :goto_5d

    .line 815
    :cond_33
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mNetworkSockets:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    .line 816
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->destroy()V

    .line 817
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-interface {v3, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;->onSocketDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    .line 818
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Remove socket on net:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    :goto_5d
    add-int/lit8 p1, p1, -0x1

    goto :goto_20

    .line 824
    :cond_60
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 831
    :goto_68
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    if-ltz p1, :cond_a0

    .line 825
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;

    .line 826
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;->destroy()V

    .line 827
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSocketRequestMonitor:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;

    const/4 v3, 0x0

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    invoke-interface {v2, v3, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;->onSocketDestroyed(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;)V

    .line 828
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Remove socket on ifName:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->mTetherInterfaceSockets:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_68

    .line 831
    :cond_a0
    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 834
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;->maybeStopMonitoringSockets()V

    return-void
.end method
