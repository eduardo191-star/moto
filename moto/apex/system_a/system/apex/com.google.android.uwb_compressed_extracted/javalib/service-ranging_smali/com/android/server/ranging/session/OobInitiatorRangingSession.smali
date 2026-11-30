.class public Lcom/android/server/ranging/session/OobInitiatorRangingSession;
.super Lcom/android/server/ranging/session/BaseRangingSession;
.source "OobInitiatorRangingSession.java"

# interfaces
.implements Lcom/android/server/ranging/session/RangingSession;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

.field private mConfigManager:Lcom/android/server/ranging/session/ConfigurationManager;

.field private final mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private final mPeers:Ljava/util/concurrent/ConcurrentHashMap;

.field private mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;


# direct methods
.method public static synthetic $r8$lambda$4r0g0Fgf4WuMzvXD7LPRXwxYjOI(Landroid/ranging/RangingDevice;Landroid/ranging/oob/DeviceHandle;)Z
    .registers 2

    .line 356
    invoke-virtual {p1}, Landroid/ranging/oob/DeviceHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/ranging/RangingDevice;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$8m6VrJPiPw1GSJKOxRxsanFakyM(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Landroid/ranging/RangingDevice;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$stop$0(Landroid/ranging/RangingDevice;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BUreN6h2eW40Xq3vKR0y9cjCZoU(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;)Ljava/util/Map;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$sendCapabilityRequest$4(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BVzVHcJAOT3285y4nPA5hLW-Ckk(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;ILandroid/ranging/RangingDevice;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$onTechnologyStopped$13(Lcom/android/server/ranging/RangingTechnology;ILandroid/ranging/RangingDevice;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Cu9x3KbUsP8NZm3VPsDuNfhOZvk(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 293
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->receiveData()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JJT8aXKEzD_YKzBpJJjbID7utYY(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$sendConfigurationRequest$8(Ljava/util/Map;Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JVUl0tUzPWg7XNPGKWykJnj0q20(Ljava/util/Map;Landroid/ranging/RangingDevice;Lcom/android/server/ranging/RangingTechnology;)V
    .registers 4

    .line 334
    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda16;-><init>()V

    invoke-interface {p0, p2, v0}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 335
    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$WLWx9nkQdQHKTVckq42IXUmg6RM(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->sendConfigurationRequest(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XHCLHP4KNENR4W04x7lKgjZY2zE(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$stop$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$dES_Iky7nideKEsKptK83BM0dOo(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->shouldRequest(Lcom/android/server/ranging/RangingTechnology;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$eNf7B0nQCf1aNt7zoQId3B47iV0(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$onTechnologyStarted$12(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kDyLrrriqwt2gjg-Kn5pBEcp1ho(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$sendStopRangingMessage$10(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$q7lxWt5L2CIkSZurvqtrru8YJwg(Lcom/android/server/ranging/RangingTechnology;)Ljava/util/Set;
    .registers 1

    .line 334
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$sJCrkv6hfTnHQJ1RNpZ2Acdcv1E(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 329
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mOobCompleted:Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->set(Ljava/lang/Object;)Z

    .line 330
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->immediateFuture(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$y1M0HKsqImEaCDQx7LcOQShtE74(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;[BLandroid/ranging/RangingDevice;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->lambda$sendCapabilityRequest$3(Ljava/util/Map;[BLandroid/ranging/RangingDevice;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zdfz8uYDtD7w5k-jC2Aqpph37ms()Ljava/util/EnumSet;
    .registers 1

    .line 414
    const-class v0, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetmConfig(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Landroid/ranging/oob/OobInitiatorRangingConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConfigManager(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Lcom/android/server/ranging/session/ConfigurationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfigManager:Lcom/android/server/ranging/session/ConfigurationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeers(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProtocol(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Lcom/android/server/ranging/oob/OobInitiatorProtocol;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msendStopRangingMessage(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->sendStopRangingMessage(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 90
    const-class v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 8

    .line 204
    invoke-direct/range {p0 .. p6}, Lcom/android/server/ranging/session/BaseRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V

    .line 205
    iput-object p7, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 206
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method static synthetic access$001(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Set;I)V
    .registers 3

    .line 89
    invoke-super {p0, p1, p2}, Lcom/android/server/ranging/session/BaseRangingSession;->stopTechnologies(Ljava/util/Set;I)V

    return-void
.end method

.method static synthetic access$101(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 2

    .line 89
    invoke-super {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    return-void
.end method

.method static synthetic access$201(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 2

    .line 89
    invoke-super {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    return-void
.end method

.method static synthetic access$301(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V
    .registers 1

    .line 89
    invoke-super {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->stop()V

    return-void
.end method

.method private filterPeerBtCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;)Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;
    .registers 8

    .line 349
    new-instance v0, Ljava/util/HashMap;

    .line 350
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology()Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 351
    sget-object v1, Lcom/android/server/ranging/oob/packets/Technology;->BleCs:Lcom/android/server/ranging/oob/packets/Technology$BleCs;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8b

    .line 354
    const-string v2, "rangingStackUpdates26Q2"

    invoke-static {v2}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_41

    .line 355
    iget-object v2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v2}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getDeviceHandles()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v4, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda10;

    invoke-direct {v4, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda10;-><init>(Landroid/ranging/RangingDevice;)V

    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 357
    invoke-interface {v2}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v2

    new-instance v4, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda3;

    invoke-direct {v4}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector$SelectedBleRssiConfig$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v2, v4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    :cond_41
    if-eqz v3, :cond_4a

    .line 360
    sget-object v2, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    const-string v4, "Checking BLE bond based on the provided BluetoothDevice"

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    :cond_4a
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;

    .line 365
    iget-object v4, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 366
    invoke-virtual {v2}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->getAddress()[B

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/ranging/common/RangingUtils;->macAddressToString([B)Ljava/lang/String;

    move-result-object v2

    .line 365
    invoke-virtual {v4, v2}, Lcom/android/server/ranging/RangingInjector;->isRemoteDeviceBluetoothBonded(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_86

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 367
    invoke-virtual {p0, v3}, Lcom/android/server/ranging/RangingInjector;->isRemoteDeviceBluetoothBonded(Landroid/bluetooth/BluetoothDevice;)Z

    move-result p0

    if-nez p0, :cond_86

    .line 368
    sget-object p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Skipping "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " because no Bluetooth bond exists with peer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    :cond_86
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->BleRssi:Lcom/android/server/ranging/oob/packets/Technology$BleRssi;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    :cond_8b
    new-instance p0, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;

    invoke-virtual {p2}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->transitioning()Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;-><init>(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;Ljava/util/Map;)V

    return-object p0
.end method

.method private getTechnologiesToRequest()Ljava/util/EnumSet;
    .registers 4

    .line 403
    sget-object v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Capabilities: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v2}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/ranging/CapabilitiesProvider;->getCapabilities()Landroid/ranging/RangingCapabilities;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v0}, Lcom/android/server/ranging/RangingInjector;->getTechnologyRanking()Ljava/util/List;

    move-result-object v0

    .line 406
    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingMode()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_43

    .line 407
    invoke-interface {v0}, Ljava/util/List;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/RangingTechnology;

    invoke-direct {p0, v1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->shouldRequest(Lcom/android/server/ranging/RangingTechnology;)Z

    move-result v1

    if-eqz v1, :cond_43

    .line 409
    invoke-interface {v0}, Ljava/util/List;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/RangingTechnology;

    invoke-static {p0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    .line 411
    :cond_43
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V

    .line 412
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda12;-><init>()V

    .line 413
    invoke-static {v0}, Ljava/util/stream/Collectors;->toCollection(Ljava/util/function/Supplier;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/EnumSet;

    return-object p0
.end method

.method private handleFailedFutures(Ljava/util/Map;)Ljava/util/Map;
    .registers 9

    .line 445
    new-instance v0, Ljava/util/HashMap;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 446
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/ranging/RangingDevice;

    .line 448
    :try_start_1d
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    invoke-virtual {v3}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_2a} :catch_2b

    goto :goto_11

    :catch_2b
    move-exception v3

    .line 450
    sget-object v4, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Peer "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " dropped from ongoing OOB"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 451
    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    invoke-virtual {v2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->close()V

    goto :goto_11

    .line 454
    :cond_50
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_59

    return-object v0

    .line 455
    :cond_59
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "All peers dropped from OOB"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$onTechnologyStarted$12(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 465
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    if-eqz p0, :cond_f

    .line 467
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mEngine:Lcom/android/server/ranging/engine/RangingEngine;

    invoke-interface {p0, p1}, Lcom/android/server/ranging/engine/RangingEngine;->onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;)V

    :cond_f
    return-void
.end method

.method private synthetic lambda$onTechnologyStopped$13(Lcom/android/server/ranging/RangingTechnology;ILandroid/ranging/RangingDevice;)V
    .registers 4

    .line 479
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0, p3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    if-eqz p0, :cond_f

    .line 481
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mEngine:Lcom/android/server/ranging/engine/RangingEngine;

    invoke-interface {p0, p1, p2}, Lcom/android/server/ranging/engine/RangingEngine;->onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;I)V

    :cond_f
    return-void
.end method

.method private synthetic lambda$sendCapabilityRequest$3(Ljava/util/Map;[BLandroid/ranging/RangingDevice;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V
    .registers 7

    .line 289
    iget-object v0, p4, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    .line 292
    invoke-virtual {v0, p2}, Lcom/android/server/ranging/oob/OobController$OobConnection;->sendData([B)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p2

    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda13;

    invoke-direct {v0, p4}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V

    iget-object p4, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 293
    invoke-virtual {p2, v0, p4}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->transformAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p2

    sget-object p4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const-wide/16 v0, 0xfa0

    .line 294
    invoke-virtual {p2, v0, v1, p4, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->withTimeout(JLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/ScheduledExecutorService;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    .line 289
    invoke-interface {p1, p3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private synthetic lambda$sendCapabilityRequest$4(Ljava/util/Map;)Ljava/util/Map;
    .registers 2

    .line 298
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->handleFailedFutures(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$sendConfigurationRequest$8(Ljava/util/Map;Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;
    .registers 3

    .line 341
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->handleFailedFutures(Ljava/util/Map;)Ljava/util/Map;

    .line 342
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfigManager:Lcom/android/server/ranging/session/ConfigurationManager;

    invoke-virtual {p0, p2}, Lcom/android/server/ranging/session/ConfigurationManager;->getLocalConfigs(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$sendStopRangingMessage$10(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 4

    .line 383
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    iget-object p3, p1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {p0, p3, p2}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->getStopRequest(Landroid/ranging/RangingDevice;Ljava/util/Set;)[B

    move-result-object p0

    .line 384
    iget-object p1, p1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    invoke-virtual {p1, p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->sendData([B)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stop$0(Landroid/ranging/RangingDevice;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 3

    .line 267
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 268
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    .line 269
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->getTechnologiesUsedByPeer(Landroid/ranging/RangingDevice;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1

    .line 267
    invoke-direct {p0, v0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->sendStopRangingMessage(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stop$1()V
    .registers 1

    .line 272
    # invokes: Lcom/android/server/ranging/session/BaseRangingSession;->stop()V
    invoke-static {p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->access$301(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V

    return-void
.end method

.method private sendCapabilityRequest()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 5

    .line 281
    invoke-direct {p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->getTechnologiesToRequest()Ljava/util/EnumSet;

    move-result-object v0

    .line 282
    invoke-virtual {v0}, Ljava/util/EnumSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 283
    new-instance p0, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    const-string v0, "No technologies to request"

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;-><init>(Ljava/lang/String;I)V

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->immediateFailedFuture(Ljava/lang/Throwable;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0

    .line 286
    :cond_1b
    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    invoke-virtual {v1, v0}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->getCapabilitiesRequest(Ljava/util/Set;)[B

    move-result-object v0

    .line 288
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 289
    iget-object v2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v3, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v1, v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;[B)V

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 297
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->whenAllComplete(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;

    move-result-object v0

    new-instance v2, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;)V

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 298
    invoke-virtual {v0, v2, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;->call(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    .line 296
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method private sendConfigurationRequest(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 9

    .line 304
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/ranging/RangingDevice;

    .line 305
    iget-object v2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    .line 306
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-virtual {v2, v1, v3}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->getCapabilitiesFromResponse(Landroid/ranging/RangingDevice;[B)Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;

    move-result-object v2

    .line 307
    invoke-direct {p0, v1, v2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->filterPeerBtCapabilities(Landroid/ranging/RangingDevice;Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;)Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;

    move-result-object v2

    .line 308
    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfigManager:Lcom/android/server/ranging/session/ConfigurationManager;

    .line 309
    invoke-virtual {v2}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology()Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    .line 310
    invoke-virtual {v5, v1}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->getPeerType(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/DeviceType;

    move-result-object v5

    .line 309
    invoke-virtual {v3, v1, v4, v5}, Lcom/android/server/ranging/session/ConfigurationManager;->addPeerCapabilities(Landroid/ranging/RangingDevice;Ljava/util/Map;Lcom/android/server/ranging/oob/packets/DeviceType;)V

    .line 311
    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    .line 312
    invoke-virtual {v2}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->transitioning()Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    move-result-object v3

    invoke-virtual {v2}, Lcom/android/server/ranging/oob/OobInitiatorProtocol$PeerCapabilities;->byTechnology()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->createRangingEngine(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;Ljava/util/Map;)V

    goto :goto_8

    .line 315
    :cond_47
    new-instance p1, Ljava/util/EnumMap;

    const-class v0, Lcom/android/server/ranging/RangingTechnology;

    invoke-direct {p1, v0}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 317
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 318
    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_63
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_aa

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/ranging/RangingDevice;

    .line 319
    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    .line 320
    iget-object v4, v3, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mEngine:Lcom/android/server/ranging/engine/RangingEngine;

    invoke-interface {v4}, Lcom/android/server/ranging/engine/RangingEngine;->getTechnologiesToStart()Ljava/util/EnumSet;

    move-result-object v4

    .line 322
    iget-object v5, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    iget-object v6, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfigManager:Lcom/android/server/ranging/session/ConfigurationManager;

    .line 324
    invoke-virtual {v6, v2, v4}, Lcom/android/server/ranging/session/ConfigurationManager;->getRemoteConfigs(Landroid/ranging/RangingDevice;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v6

    .line 322
    invoke-virtual {v5, v2, v6}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->getConfigurationRequest(Landroid/ranging/RangingDevice;Ljava/util/Set;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    move-result-object v5

    .line 325
    iget-object v6, v3, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    .line 327
    invoke-virtual {v5}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->toBytes()[B

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/android/server/ranging/oob/OobController$OobConnection;->sendData([B)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object v5

    new-instance v6, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda5;

    invoke-direct {v6, v3}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V

    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 328
    invoke-virtual {v5, v6, v3}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->transformAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object v3

    .line 325
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    new-instance v3, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda6;

    invoke-direct {v3, p1, v2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda6;-><init>(Ljava/util/Map;Landroid/ranging/RangingDevice;)V

    invoke-interface {v4, v3}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    goto :goto_63

    .line 339
    :cond_aa
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->whenAllComplete(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;

    move-result-object v1

    new-instance v2, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;Ljava/util/Map;)V

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 340
    invoke-virtual {v1, v2, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;->call(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    .line 338
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method private sendStopRangingMessage(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 5

    .line 381
    iget-object v0, p1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mOobCompleted:Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)V

    iget-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 382
    invoke-virtual {v0, v1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->transformAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p2

    .line 387
    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$2;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$2;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-virtual {p2, v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-object p2
.end method

.method private shouldRequest(Lcom/android/server/ranging/RangingTechnology;)Z
    .registers 4

    .line 419
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    invoke-virtual {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingTechnologyFilter()Ljava/util/Set;

    move-result-object v0

    .line 420
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 p0, 0x0

    return p0

    .line 424
    :cond_1c
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v0}, Lcom/android/server/ranging/RangingInjector;->getCapabilitiesProvider()Lcom/android/server/ranging/CapabilitiesProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/CapabilitiesProvider;->getCapabilities()Landroid/ranging/RangingCapabilities;

    move-result-object v0

    .line 426
    sget-object v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$3;->$SwitchMap$com$android$server$ranging$RangingTechnology:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v1, p1

    packed-switch p1, :pswitch_data_7c

    new-instance p0, Ljava/lang/RuntimeException;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 437
    :pswitch_38
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 438
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getWifiPdRangingCapabilities()Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;

    move-result-object p1

    .line 437
    invoke-static {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdConfigSelector;->isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/pd/WifiPdRangingCapabilities;)Z

    move-result p0

    return p0

    .line 435
    :pswitch_43
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 436
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getRttStationRangingCapabilities()Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;

    move-result-object p1

    .line 435
    invoke-static {p0, p1}, Lcom/android/server/ranging/rtt/RttStationConfigSelector;->isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;)Z

    move-result p0

    return p0

    .line 433
    :pswitch_4e
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 434
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getBleRssiCapabilities()Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;

    move-result-object p1

    .line 433
    invoke-static {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiConfigSelector;->isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/rssi/BleRssiRangingCapabilities;)Z

    move-result p0

    return p0

    .line 431
    :pswitch_59
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 432
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getRttRangingCapabilities()Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    move-result-object p1

    .line 431
    invoke-static {p0, p1}, Lcom/android/server/ranging/rtt/RttConfigSelector;->isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/wifi/rtt/RttRangingCapabilities;)Z

    move-result p0

    return p0

    .line 429
    :pswitch_64
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 430
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getCsCapabilities()Landroid/ranging/ble/cs/BleCsRangingCapabilities;

    move-result-object p1

    .line 429
    invoke-static {p0, p1}, Lcom/android/server/ranging/cs/CsConfigSelector;->isCapableOfConfig(Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/ble/cs/BleCsRangingCapabilities;)Z

    move-result p0

    return p0

    .line 427
    :pswitch_6f
    iget-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 428
    invoke-virtual {v0}, Landroid/ranging/RangingCapabilities;->getUwbCapabilities()Landroid/ranging/uwb/UwbRangingCapabilities;

    move-result-object v0

    .line 427
    invoke-static {p1, p0, v0}, Lcom/android/server/ranging/uwb/UwbConfigSelector;->isCapableOfConfig(Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Landroid/ranging/uwb/UwbRangingCapabilities;)Z

    move-result p0

    return p0

    :pswitch_data_7c
    .packed-switch 0x1
        :pswitch_6f
        :pswitch_64
        :pswitch_59
        :pswitch_4e
        :pswitch_43
        :pswitch_38
    .end packed-switch
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 500
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 501
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public getPeerType(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/DeviceType;
    .registers 2

    .line 277
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->getPeerType(Landroid/ranging/RangingDevice;)Lcom/android/server/ranging/oob/packets/DeviceType;

    move-result-object p0

    return-object p0
.end method

.method protected onResults(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V
    .registers 5

    .line 489
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    monitor-enter v0

    .line 490
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    if-eqz v1, :cond_15

    .line 492
    iget-object v1, v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mEngine:Lcom/android/server/ranging/engine/RangingEngine;

    invoke-interface {v1, p2}, Lcom/android/server/ranging/engine/RangingEngine;->onData(Landroid/ranging/RangingData;)V

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_1a

    .line 494
    :cond_15
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_13

    .line 495
    invoke-super {p0, p1, p2}, Lcom/android/server/ranging/session/BaseRangingSession;->onResults(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    return-void

    .line 494
    :goto_1a
    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_13

    throw p0
.end method

.method protected onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;)V
    .registers 4

    .line 464
    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;)V

    invoke-interface {p2, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 470
    invoke-super {p0, p1, p2}, Lcom/android/server/ranging/session/BaseRangingSession;->onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;)V

    return-void
.end method

.method protected onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;I)V
    .registers 5

    .line 478
    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1, p3}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/RangingTechnology;I)V

    invoke-interface {p2, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 484
    invoke-super {p0, p1, p2, p3}, Lcom/android/server/ranging/session/BaseRangingSession;->onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;I)V

    return-void
.end method

.method public start(Landroid/ranging/RangingConfig;)V
    .registers 8

    .line 211
    instance-of v0, p1, Landroid/ranging/oob/OobInitiatorRangingConfig;

    if-eqz v0, :cond_70

    check-cast p1, Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 218
    invoke-virtual {p1}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getDeviceHandles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/ranging/oob/DeviceHandle;

    .line 219
    new-instance v2, Landroid/ranging/oob/OobHandle;

    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {v1}, Landroid/ranging/oob/DeviceHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/ranging/oob/OobHandle;-><init>(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V

    .line 220
    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 221
    invoke-virtual {v1}, Landroid/ranging/oob/DeviceHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    new-instance v4, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    iget-object v5, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    .line 222
    invoke-virtual {v5}, Lcom/android/server/ranging/RangingInjector;->getOobController()Lcom/android/server/ranging/oob/OobController;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/android/server/ranging/oob/OobController;->createConnection(Landroid/ranging/oob/OobHandle;)Lcom/android/server/ranging/oob/OobController$OobConnection;

    move-result-object v2

    invoke-direct {v4, p0, v2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/oob/OobController$OobConnection;)V

    .line 220
    invoke-virtual {v3, v1, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 225
    :cond_3e
    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfig:Landroid/ranging/oob/OobInitiatorRangingConfig;

    .line 226
    new-instance v0, Lcom/android/server/ranging/session/ConfigurationManager;

    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionHandle:Landroid/ranging/SessionHandle;

    iget-object v2, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionConfig:Landroid/ranging/SessionConfig;

    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {v0, v1, v2, p1, v3}, Lcom/android/server/ranging/session/ConfigurationManager;-><init>(Landroid/ranging/SessionHandle;Landroid/ranging/SessionConfig;Landroid/ranging/oob/OobInitiatorRangingConfig;Lcom/android/server/ranging/RangingInjector;)V

    iput-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mConfigManager:Lcom/android/server/ranging/session/ConfigurationManager;

    .line 228
    new-instance p1, Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {p1, v0}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;-><init>(Lcom/android/server/ranging/RangingInjector;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    .line 230
    invoke-direct {p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->sendCapabilityRequest()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 231
    invoke-virtual {p1, v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->transformAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 232
    invoke-virtual {p1, v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void

    .line 212
    :cond_70
    sget-object v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected configuration object for oob initiator session "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 213
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 212
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void
.end method

.method public stop()V
    .registers 4

    .line 263
    sget-object v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sending stop requests to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mPeers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V

    .line 267
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 270
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 271
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->whenAllComplete(Ljava/lang/Iterable;)Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 272
    invoke-virtual {v0, v1, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;->run(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    return-void
.end method
