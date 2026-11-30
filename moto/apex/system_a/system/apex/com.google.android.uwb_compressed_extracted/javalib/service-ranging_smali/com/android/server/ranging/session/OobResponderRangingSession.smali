.class public Lcom/android/server/ranging/session/OobResponderRangingSession;
.super Lcom/android/server/ranging/session/BaseRangingSession;
.source "OobResponderRangingSession.java"

# interfaces
.implements Lcom/android/server/ranging/session/RangingSession;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mKeepAliveFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mOobConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

.field private final mOobConnectionListener:Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

.field private final mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private mPeer:Landroid/ranging/oob/OobHandle;

.field private mProtocol:Lcom/android/server/ranging/oob/OobResponderProtocol;


# direct methods
.method static bridge synthetic -$$Nest$fgetmOobConnection(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/oob/OobController$OobConnection;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOobConnectionListener(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnectionListener:Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobResponderRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeer(Lcom/android/server/ranging/session/OobResponderRangingSession;)Landroid/ranging/oob/OobHandle;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mPeer:Landroid/ranging/oob/OobHandle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProtocol(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/oob/OobResponderProtocol;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobResponderProtocol;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msendCapabilityResponse(Lcom/android/server/ranging/session/OobResponderRangingSession;Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->sendCapabilityResponse(Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstopSessionForReason(Lcom/android/server/ranging/session/OobResponderRangingSession;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->stopSessionForReason(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/session/OobResponderRangingSession;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 61
    const-class v0, Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/ranging/session/OobResponderRangingSession;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 8

    .line 80
    invoke-direct/range {p0 .. p6}, Lcom/android/server/ranging/session/BaseRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V

    .line 81
    iput-object p7, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 82
    new-instance p1, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;-><init>(Lcom/android/server/ranging/session/OobResponderRangingSession;Lcom/android/server/ranging/session/OobResponderRangingSession-IA;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnectionListener:Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

    return-void
.end method

.method static synthetic access$001(Lcom/android/server/ranging/session/OobResponderRangingSession;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 2

    .line 60
    invoke-super {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    return-void
.end method

.method static synthetic access$101(Lcom/android/server/ranging/session/OobResponderRangingSession;Ljava/util/Set;I)V
    .registers 3

    .line 60
    invoke-super {p0, p1, p2}, Lcom/android/server/ranging/session/BaseRangingSession;->stopTechnologies(Ljava/util/Set;I)V

    return-void
.end method

.method private sendCapabilityResponse(Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 3

    .line 163
    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobResponderProtocol;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/OobResponderProtocol;->getCapabilitiesResponse(Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;)Lcom/android/server/ranging/oob/packets/OobMessage;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->toBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->sendData([B)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method private stopSessionForReason(I)V
    .registers 4

    .line 172
    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mKeepAliveFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 173
    invoke-super {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->stop(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 175
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->onSessionClosed(I)V

    :cond_f
    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 168
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->close()V

    return-void
.end method

.method protected onSessionClosed(I)V
    .registers 4

    .line 110
    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mKeepAliveFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_e

    .line 111
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    :cond_e
    return-void
.end method

.method public start(Landroid/ranging/RangingConfig;)V
    .registers 5

    .line 87
    instance-of v0, p1, Landroid/ranging/oob/OobResponderRangingConfig;

    if-eqz v0, :cond_49

    check-cast p1, Landroid/ranging/oob/OobResponderRangingConfig;

    .line 94
    new-instance v0, Landroid/ranging/oob/OobHandle;

    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {p1}, Landroid/ranging/oob/OobResponderRangingConfig;->getDeviceHandle()Landroid/ranging/oob/DeviceHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/oob/DeviceHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/ranging/oob/OobHandle;-><init>(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V

    iput-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mPeer:Landroid/ranging/oob/OobHandle;

    .line 95
    iget-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {p1}, Lcom/android/server/ranging/RangingInjector;->getOobController()Lcom/android/server/ranging/oob/OobController;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mPeer:Landroid/ranging/oob/OobHandle;

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/oob/OobController;->createConnection(Landroid/ranging/oob/OobHandle;)Lcom/android/server/ranging/oob/OobController$OobConnection;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    .line 96
    new-instance p1, Lcom/android/server/ranging/oob/OobResponderProtocol;

    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {p1, v0}, Lcom/android/server/ranging/oob/OobResponderProtocol;-><init>(Lcom/android/server/ranging/RangingInjector;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mProtocol:Lcom/android/server/ranging/oob/OobResponderProtocol;

    .line 97
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mKeepAliveFlag:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 99
    iget-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    invoke-virtual {p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->receiveData()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobConnectionListener:Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

    iget-object v1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession;->mOobExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-virtual {p1, v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 100
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionOpened()V

    return-void

    .line 88
    :cond_49
    sget-object v0, Lcom/android/server/ranging/session/OobResponderRangingSession;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected configuration object for oob responder session "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 88
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void
.end method

.method public stop()V
    .registers 2

    const/4 v0, 0x1

    .line 105
    invoke-direct {p0, v0}, Lcom/android/server/ranging/session/OobResponderRangingSession;->stopSessionForReason(I)V

    return-void
.end method
