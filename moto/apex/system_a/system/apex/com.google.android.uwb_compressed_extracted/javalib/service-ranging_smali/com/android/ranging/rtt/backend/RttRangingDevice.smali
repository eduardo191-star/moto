.class public Lcom/android/ranging/rtt/backend/RttRangingDevice;
.super Ljava/lang/Object;
.source "RttRangingDevice.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "com.android.ranging.rtt.backend.RttRangingDevice"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentPublishDiscoverySession:Landroid/net/wifi/aware/PublishDiscoverySession;

.field private mCurrentSubscribeDiscoverySession:Landroid/net/wifi/aware/SubscribeDiscoverySession;

.field private final mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

.field private mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private final mHandler:Landroid/os/Handler;

.field private mIsRunning:Z

.field private final mLock:Ljava/lang/Object;

.field private mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

.field private mPeerName:Ljava/lang/String;

.field private mRangingRequestDelay:I

.field private mResultErrorStreak:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mRttDevice:Lcom/android/ranging/rtt/backend/RttDevice;

.field private mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

.field private final mRttRanger:Lcom/android/ranging/rtt/backend/RttRanger;

.field private mRttRangingListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

.field private mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

.field private final mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

.field private mWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

.field private final mWifiManager:Landroid/net/wifi/WifiManager;

.field private final mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

.field private mWifiScanReceiver:Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;


# direct methods
.method public static synthetic $r8$lambda$jLxl6PbXKyDMHB8jETfPEYTDS1s(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->lambda$buildResponderConfigAndStartRange$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$pO_VVYPbxg4PVnKZ4CAXIEt7ePo(Ljava/util/List;Ljava/lang/String;I)Z
    .registers 3

    .line 283
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/ScanResult;

    iget-object p0, p0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uwn1xlYWWZeskQl6diL5syanVPQ(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->lambda$startRanging$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceType(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExecutorService(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/util/concurrent/ExecutorService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsRunning(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mIsRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerHandle(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/PeerHandle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingRequestDelay(Lcom/android/ranging/rtt/backend/RttRangingDevice;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRangingRequestDelay:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmResultErrorStreak(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mResultErrorStreak:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttDevice(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttDevice:Lcom/android/ranging/rtt/backend/RttDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttRanger(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRanger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRanger:Lcom/android/ranging/rtt/backend/RttRanger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttRangingListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttRangingParameters(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Lcom/android/ranging/rtt/backend/RttRangingParameters;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentPublishDiscoverySession(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PublishDiscoverySession;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentPublishDiscoverySession:Landroid/net/wifi/aware/PublishDiscoverySession;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCurrentSubscribeDiscoverySession(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/SubscribeDiscoverySession;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentSubscribeDiscoverySession:Landroid/net/wifi/aware/SubscribeDiscoverySession;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPeerHandle(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PeerHandle;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPeerName(Lcom/android/ranging/rtt/backend/RttRangingDevice;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mPeerName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRttListener(Lcom/android/ranging/rtt/backend/RttRangingDevice;Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiAwareSession(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/WifiAwareSession;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuildResponderConfigAndStartRange(Lcom/android/ranging/rtt/backend/RttRangingDevice;Ljava/util/concurrent/ExecutorService;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->buildResponderConfigAndStartRange(Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreatePublishDiscoverySessionCallback(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/DiscoverySessionCallback;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->createPublishDiscoverySessionCallback()Landroid/net/wifi/aware/DiscoverySessionCallback;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcreateSubscribeDiscoverySessionCallback(Lcom/android/ranging/rtt/backend/RttRangingDevice;)Landroid/net/wifi/aware/DiscoverySessionCallback;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->createSubscribeDiscoverySessionCallback()Landroid/net/wifi/aware/DiscoverySessionCallback;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyPeer(Lcom/android/ranging/rtt/backend/RttRangingDevice;Landroid/net/wifi/aware/PeerHandle;[B)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->notifyPeer(Landroid/net/wifi/aware/PeerHandle;[B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;)V
    .registers 7

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 71
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    .line 72
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentPublishDiscoverySession:Landroid/net/wifi/aware/PublishDiscoverySession;

    .line 73
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentSubscribeDiscoverySession:Landroid/net/wifi/aware/SubscribeDiscoverySession;

    .line 76
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    .line 77
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 80
    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mPeerName:Ljava/lang/String;

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mLock:Ljava/lang/Object;

    const/16 v0, 0x1f4

    .line 84
    iput v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRangingRequestDelay:I

    .line 94
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;

    invoke-direct {v0, p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice$1;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    .line 192
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mContext:Landroid/content/Context;

    .line 193
    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    .line 195
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mHandler:Landroid/os/Handler;

    .line 196
    const-class v1, Landroid/net/wifi/aware/WifiAwareManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/aware/WifiAwareManager;

    iput-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    .line 197
    const-class v1, Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/rtt/WifiRttManager;

    iput-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    .line 198
    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    iput-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 199
    new-instance v2, Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0}, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-direct {v2, v1, v3, p1, p2}, Lcom/android/ranging/rtt/backend/RttRanger;-><init>(Landroid/net/wifi/rtt/WifiRttManager;Ljava/util/concurrent/Executor;Landroid/content/Context;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;)V

    iput-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRanger:Lcom/android/ranging/rtt/backend/RttRanger;

    .line 200
    new-instance p1, Lcom/android/ranging/rtt/backend/RttDevice;

    invoke-direct {p1, p0}, Lcom/android/ranging/rtt/backend/RttDevice;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttDevice:Lcom/android/ranging/rtt/backend/RttDevice;

    const/4 p1, 0x0

    .line 201
    iput-boolean p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mIsRunning:Z

    .line 202
    new-instance p2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mResultErrorStreak:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private buildResponderConfigAndStartRange(Ljava/util/concurrent/ExecutorService;)V
    .registers 8

    .line 277
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_4a

    .line 281
    iget-object v3, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    invoke-virtual {v3}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getBssid()Ljava/lang/String;

    move-result-object v3

    .line 282
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v2, v4}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v4

    new-instance v5, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda2;

    invoke-direct {v5, v0, v3}, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;Ljava/lang/String;)V

    .line 283
    invoke-interface {v4, v5}, Ljava/util/stream/IntStream;->filter(Ljava/util/function/IntPredicate;)Ljava/util/stream/IntStream;

    move-result-object v3

    .line 284
    invoke-interface {v3}, Ljava/util/stream/IntStream;->findFirst()Ljava/util/OptionalInt;

    move-result-object v3

    const/4 v4, -0x1

    .line 285
    invoke-virtual {v3, v4}, Ljava/util/OptionalInt;->orElse(I)I

    move-result v3

    if-eq v3, v4, :cond_4a

    .line 287
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ScanResult;

    .line 288
    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    invoke-virtual {v2}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getChannelWidth()I

    move-result v2

    const/16 v3, 0xff

    if-eq v2, v3, :cond_44

    .line 290
    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    invoke-virtual {v2}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getChannelWidth()I

    move-result v2

    iput v2, v0, Landroid/net/wifi/ScanResult;->channelWidth:I

    .line 292
    :cond_44
    invoke-static {v0}, Landroid/net/wifi/rtt/ResponderConfig;->fromScanResult(Landroid/net/wifi/ScanResult;)Landroid/net/wifi/rtt/ResponderConfig;

    move-result-object v0

    const/4 v2, 0x1

    goto :goto_4b

    :cond_4a
    move-object v0, v1

    :goto_4b
    if-eqz v2, :cond_66

    .line 297
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    invoke-static {p1}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getIntervalMs(Lcom/android/ranging/rtt/backend/RttRangingParameters;)I

    move-result p1

    .line 298
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRanger:Lcom/android/ranging/rtt/backend/RttRanger;

    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingListener:Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;

    iget v3, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRangingRequestDelay:I

    invoke-virtual {v1, v0, v2, p1, v3}, Lcom/android/ranging/rtt/backend/RttRanger;->startRangingToAp(Landroid/net/wifi/rtt/ResponderConfig;Lcom/android/ranging/rtt/backend/RttRanger$RttRangerListener;II)V

    .line 302
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    if-eqz p1, :cond_65

    .line 303
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttDevice:Lcom/android/ranging/rtt/backend/RttDevice;

    invoke-interface {p1, p0}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingInitialized(Lcom/android/ranging/rtt/backend/RttDevice;)V

    :cond_65
    return-void

    .line 306
    :cond_66
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiScanReceiver:Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;

    if-nez v0, :cond_81

    .line 307
    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->TAG:Ljava/lang/String;

    const-string v2, "scan result not found, initiate scanning"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;

    invoke-direct {v0, p0, v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;Lcom/android/ranging/rtt/backend/RttRangingDevice-IA;)V

    iput-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiScanReceiver:Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;

    .line 309
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda3;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 311
    :cond_81
    iput-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiScanReceiver:Lcom/android/ranging/rtt/backend/RttRangingDevice$WifiScanReceiver;

    .line 312
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttDevice:Lcom/android/ranging/rtt/backend/RttDevice;

    const/4 v0, 0x2

    invoke-interface {p1, p0, v0}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    return-void
.end method

.method private createPublishDiscoverySessionCallback()Landroid/net/wifi/aware/DiscoverySessionCallback;
    .registers 2

    .line 328
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;

    invoke-direct {v0, p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice$2;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    return-object v0
.end method

.method private createSubscribeDiscoverySessionCallback()Landroid/net/wifi/aware/DiscoverySessionCallback;
    .registers 2

    .line 376
    new-instance v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;

    invoke-direct {v0, p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice$3;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    return-object v0
.end method

.method private synthetic lambda$buildResponderConfigAndStartRange$2()V
    .registers 1

    .line 309
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z

    return-void
.end method

.method private synthetic lambda$startRanging$0()V
    .registers 5

    .line 240
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    new-instance v1, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;

    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    iget-object v3, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    invoke-direct {v1, p0, v2, v3}, Lcom/android/ranging/rtt/backend/RttRangingDevice$AwareAttachCallback;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;Lcom/android/ranging/rtt/backend/RttRangingParameters;)V

    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Landroid/net/wifi/aware/WifiAwareManager;->attach(Landroid/net/wifi/aware/AttachCallback;Landroid/os/Handler;)V

    return-void
.end method

.method private notifyPeer(Landroid/net/wifi/aware/PeerHandle;[B)V
    .registers 5

    .line 319
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentPublishDiscoverySession:Landroid/net/wifi/aware/PublishDiscoverySession;

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    .line 320
    invoke-virtual {v0, p1, v1, p2}, Landroid/net/wifi/aware/PublishDiscoverySession;->sendMessage(Landroid/net/wifi/aware/PeerHandle;I[B)V

    return-void

    .line 321
    :cond_9
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentSubscribeDiscoverySession:Landroid/net/wifi/aware/SubscribeDiscoverySession;

    if-eqz p0, :cond_10

    .line 322
    invoke-virtual {p0, p1, v1, p2}, Landroid/net/wifi/aware/SubscribeDiscoverySession;->sendMessage(Landroid/net/wifi/aware/PeerHandle;I[B)V

    :cond_10
    return-void
.end method


# virtual methods
.method public getRttRangingParameters()Lcom/android/ranging/rtt/backend/RttRangingParameters;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    return-object p0
.end method

.method public reconfigureRangingInterval(I)V
    .registers 3

    .line 247
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    invoke-virtual {v0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->isPeriodicRangingHwFeatureEnabled()Z

    move-result v0

    if-nez v0, :cond_e

    .line 248
    iget-object p0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRanger:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-virtual {p0, p1}, Lcom/android/ranging/rtt/backend/RttRanger;->reconfigureInterval(I)V

    return-void

    .line 250
    :cond_e
    sget-object p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->TAG:Ljava/lang/String;

    const-string p1, "Reconfiguration of ranging interval unsupported for HW periodic ranging"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setRangingParameters(Lcom/android/ranging/rtt/backend/RttRangingParameters;)V
    .registers 2

    .line 206
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    return-void
.end method

.method public setRangingRequestDelay(I)V
    .registers 2

    .line 210
    iput p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRangingRequestDelay:I

    return-void
.end method

.method public startRanging(Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;Ljava/util/concurrent/ExecutorService;)V
    .registers 6

    .line 215
    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->TAG:Ljava/lang/String;

    const-string v1, "Start ranging"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRangingParameters:Lcom/android/ranging/rtt/backend/RttRangingParameters;

    if-nez v1, :cond_11

    .line 218
    const-string p0, "Tried to start ranging but no ranging parameters have been provided"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 221
    :cond_11
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    invoke-virtual {v1}, Landroid/net/wifi/aware/WifiAwareManager;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_25

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v2, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-eq v1, v2, :cond_25

    .line 222
    const-string p0, "Wifi Aware Manager is not available"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 225
    :cond_25
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {v1}, Landroid/net/wifi/rtt/WifiRttManager;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_39

    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v2, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-ne v1, v2, :cond_39

    .line 226
    const-string p0, "Wifi RTT m<anager is not available"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 229
    :cond_39
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 230
    :try_start_3c
    iget-boolean v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mIsRunning:Z

    if-eqz v2, :cond_49

    .line 231
    const-string p0, "This client is already running."

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    monitor-exit v1

    return-void

    :catchall_47
    move-exception p0

    goto :goto_64

    :cond_49
    const/4 v0, 0x1

    .line 234
    iput-boolean v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mIsRunning:Z

    .line 235
    iput-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    .line 236
    iput-object p2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 237
    iget-object p1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mDeviceType:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    sget-object v0, Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;->STATION:Lcom/android/ranging/rtt/backend/RttRangingDevice$DeviceType;

    if-ne p1, v0, :cond_5a

    .line 238
    invoke-direct {p0, p2}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->buildResponderConfigAndStartRange(Ljava/util/concurrent/ExecutorService;)V

    goto :goto_62

    .line 240
    :cond_5a
    new-instance p1, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice$$ExternalSyntheticLambda1;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    invoke-interface {p2, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 243
    :goto_62
    monitor-exit v1

    return-void

    :goto_64
    monitor-exit v1
    :try_end_65
    .catchall {:try_start_3c .. :try_end_65} :catchall_47

    throw p0
.end method

.method public stopRanging()V
    .registers 6

    .line 255
    iget-object v0, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 256
    :try_start_3
    iget-boolean v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mIsRunning:Z

    if-nez v1, :cond_12

    .line 257
    sget-object p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->TAG:Ljava/lang/String;

    const-string v1, "This client has stopped ranging already"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    goto :goto_3f

    .line 260
    :cond_12
    sget-object v1, Lcom/android/ranging/rtt/backend/RttRangingDevice;->TAG:Ljava/lang/String;

    const-string v2, "Closing WiFi aware session"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    .line 261
    iput-boolean v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mIsRunning:Z

    .line 262
    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttRanger:Lcom/android/ranging/rtt/backend/RttRanger;

    invoke-virtual {v2}, Lcom/android/ranging/rtt/backend/RttRanger;->stopRanging()V

    .line 264
    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    const/4 v3, 0x0

    if-eqz v2, :cond_2c

    .line 265
    invoke-virtual {v2}, Landroid/net/wifi/aware/WifiAwareSession;->close()V

    .line 266
    iput-object v3, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mWifiAwareSession:Landroid/net/wifi/aware/WifiAwareSession;

    goto :goto_39

    .line 268
    :cond_2c
    const-string v2, "Wifi aware session is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    iget-object v1, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    iget-object v2, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mRttDevice:Lcom/android/ranging/rtt/backend/RttDevice;

    const/4 v4, 0x4

    invoke-interface {v1, v2, v4}, Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;->onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V

    .line 271
    :goto_39
    iput-object v3, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentPublishDiscoverySession:Landroid/net/wifi/aware/PublishDiscoverySession;

    .line 272
    iput-object v3, p0, Lcom/android/ranging/rtt/backend/RttRangingDevice;->mCurrentSubscribeDiscoverySession:Landroid/net/wifi/aware/SubscribeDiscoverySession;

    .line 273
    monitor-exit v0

    return-void

    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_10

    throw p0
.end method
