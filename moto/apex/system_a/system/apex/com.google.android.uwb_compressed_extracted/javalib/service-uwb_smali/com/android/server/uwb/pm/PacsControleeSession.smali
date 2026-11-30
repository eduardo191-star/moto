.class public Lcom/android/server/uwb/pm/PacsControleeSession;
.super Lcom/android/server/uwb/pm/RangingSessionController;
.source "PacsControleeSession.java"


# instance fields
.field private final mAdvertiseCallback:Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;

.field private mAdvertisingSetParameters:Landroid/bluetooth/le/AdvertisingSetParameters;

.field private final mControleeSessionCallback:Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;

.field private mDiscoveryInfo:Lcom/android/server/uwb/discovery/info/DiscoveryInfo;

.field private mDiscoveryProvider:Lcom/android/server/uwb/discovery/DiscoveryProvider;

.field private mSecureSession:Lcom/android/server/uwb/secure/SecureSession;

.field private mTransportServerProvider:Lcom/android/server/uwb/discovery/TransportServerProvider;


# direct methods
.method public static synthetic $r8$lambda$bA9J5BpGCGtrfcVfreLDv-B_EU8(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->lambda$getUwbConfig$0(Ljava/lang/Integer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmSecureSession(Lcom/android/server/uwb/pm/PacsControleeSession;)Lcom/android/server/uwb/secure/SecureSession;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mSecureSession:Lcom/android/server/uwb/secure/SecureSession;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msecureSessionInit(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->secureSessionInit()V

    return-void
.end method

.method public constructor <init>(Landroid/uwb/SessionHandle;Landroid/content/AttributionSource;Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/Handler;Ljava/lang/String;)V
    .registers 9

    .line 75
    invoke-direct/range {p0 .. p8}, Lcom/android/server/uwb/pm/RangingSessionController;-><init>(Landroid/uwb/SessionHandle;Landroid/content/AttributionSource;Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/Handler;Ljava/lang/String;)V

    .line 84
    new-instance p1, Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;

    invoke-direct {p1, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mAdvertiseCallback:Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;

    .line 85
    new-instance p1, Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;

    invoke-direct {p1, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mControleeSessionCallback:Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V
    .registers 2

    .line 60
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method private getRunningProfileSessionInfo()Lcom/android/server/uwb/pm/RunningProfileSessionInfo;
    .registers 4

    .line 243
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getSpecificationInfo()Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v0

    if-eqz v0, :cond_3d

    .line 245
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v1

    if-eqz v1, :cond_3d

    .line 249
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v0

    .line 251
    invoke-static {v0}, Lcom/android/server/uwb/secure/csml/UwbCapability;->fromFiRaSpecificationParam(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;)Lcom/android/server/uwb/secure/csml/UwbCapability;

    move-result-object v0

    .line 252
    new-instance v1, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;

    invoke-direct {v1}, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;-><init>()V

    .line 253
    invoke-virtual {v1, v0}, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;->setUwbCapability(Lcom/android/server/uwb/secure/csml/UwbCapability;)Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/secure/csml/ControleeInfo$Builder;->build()Lcom/android/server/uwb/secure/csml/ControleeInfo;

    move-result-object v1

    .line 255
    new-instance v2, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;

    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mServiceProfileInfo:Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;

    .line 256
    invoke-virtual {p0}, Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;->getServiceAdfOid()Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/util/ObjectIdentifier;

    invoke-direct {v2, v0, p0}, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;-><init>(Lcom/android/server/uwb/secure/csml/UwbCapability;Lcom/android/server/uwb/util/ObjectIdentifier;)V

    .line 257
    invoke-virtual {v2, v1}, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->setControleeInfo(Lcom/android/server/uwb/secure/csml/ControleeInfo;)Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;

    move-result-object p0

    .line 258
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RunningProfileSessionInfo$Builder;->build()Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    move-result-object p0

    return-object p0

    .line 246
    :cond_3d
    const-string p0, "UwbCapability is not available."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$getUwbConfig$0(Ljava/lang/Integer;)V
    .registers 2

    .line 218
    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->setSubSessionId(I)V

    return-void
.end method

.method private secureSessionInit()V
    .registers 8

    .line 190
    :try_start_0
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v1, v0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mHandler:Landroid/os/Handler;

    .line 193
    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mControleeSessionCallback:Lcom/android/server/uwb/pm/PacsControleeSession$PacsControleeSessionCallback;

    .line 195
    invoke-direct {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->getRunningProfileSessionInfo()Lcom/android/server/uwb/pm/RunningProfileSessionInfo;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mTransportServerProvider:Lcom/android/server/uwb/discovery/TransportServerProvider;

    const/4 v6, 0x0

    .line 191
    invoke-static/range {v1 .. v6}, Lcom/android/server/uwb/secure/SecureFactory;->makeResponderSecureSession(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/uwb/secure/SecureSession$Callback;Lcom/android/server/uwb/pm/RunningProfileSessionInfo;Lcom/android/server/uwb/discovery/Transport;Z)Lcom/android/server/uwb/secure/SecureSession;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mSecureSession:Lcom/android/server/uwb/secure/SecureSession;

    .line 198
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/SecureSession;->startSession()V
    :try_end_1c
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_1c} :catch_1d

    return-void

    :catch_1d
    move-exception v0

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "secure session init failed as "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PacsControleeSession"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->stopSession()V

    return-void
.end method


# virtual methods
.method public getDiscoveryState()Lcom/android/x/uwb/com/android/internal/util/State;
    .registers 2

    .line 96
    new-instance v0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    return-object v0
.end method

.method public getEndingState()Lcom/android/x/uwb/com/android/internal/util/State;
    .registers 2

    .line 116
    new-instance v0, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    return-object v0
.end method

.method public getIdleState()Lcom/android/x/uwb/com/android/internal/util/State;
    .registers 2

    .line 91
    new-instance v0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    return-object v0
.end method

.method public getRangingState()Lcom/android/x/uwb/com/android/internal/util/State;
    .registers 2

    .line 111
    new-instance v0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    return-object v0
.end method

.method public getSecureState()Lcom/android/x/uwb/com/android/internal/util/State;
    .registers 2

    .line 106
    new-instance v0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    return-object v0
.end method

.method public getTransportState()Lcom/android/x/uwb/com/android/internal/util/State;
    .registers 2

    .line 101
    new-instance v0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    return-object v0
.end method

.method public getUwbConfig()Lcom/android/server/uwb/data/UwbConfig;
    .registers 4

    .line 208
    new-instance v0, Lcom/android/server/uwb/data/UwbConfig$Builder;

    invoke-direct {v0}, Lcom/android/server/uwb/data/UwbConfig$Builder;-><init>()V

    const/4 v1, 0x0

    .line 209
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/data/UwbConfig$Builder;->setUwbRole(I)Lcom/android/server/uwb/data/UwbConfig$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 210
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/data/UwbConfig$Builder;->setMultiNodeMode(I)Lcom/android/server/uwb/data/UwbConfig$Builder;

    move-result-object v0

    .line 211
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/data/UwbConfig$Builder;->setTofReport(Z)Lcom/android/server/uwb/data/UwbConfig$Builder;

    move-result-object v0

    .line 212
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/data/UwbConfig$Builder;->setOobType(I)Lcom/android/server/uwb/data/UwbConfig$Builder;

    move-result-object v0

    const/4 v1, 0x2

    .line 213
    invoke-virtual {v0, v1}, Lcom/android/server/uwb/data/UwbConfig$Builder;->setOobBleRole(I)Lcom/android/server/uwb/data/UwbConfig$Builder;

    move-result-object v0

    .line 215
    iget-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v2, v1, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    if-eqz v2, :cond_3e

    .line 216
    iget v2, v2, Lcom/android/server/uwb/secure/csml/SessionData;->mSessionId:I

    invoke-virtual {v1, v2}, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->setSessionId(I)V

    .line 217
    iget-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v1, v1, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    iget-object v1, v1, Lcom/android/server/uwb/secure/csml/SessionData;->mSubSessionId:Ljava/util/Optional;

    new-instance v2, Lcom/android/server/uwb/pm/PacsControleeSession$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/uwb/pm/PacsControleeSession$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 219
    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    invoke-static {v0, p0}, Lcom/android/server/uwb/data/UwbConfig;->fromSessionData(Lcom/android/server/uwb/data/UwbConfig$Builder;Lcom/android/server/uwb/secure/csml/SessionData;)Lcom/android/server/uwb/data/UwbConfig;

    move-result-object p0

    return-object p0

    .line 221
    :cond_3e
    invoke-virtual {v0}, Lcom/android/server/uwb/data/UwbConfig$Builder;->build()Lcom/android/server/uwb/data/UwbConfig;

    move-result-object p0

    return-object p0
.end method

.method public startAdvertising()V
    .registers 6

    .line 136
    new-instance v0, Lcom/android/server/uwb/discovery/info/AdvertiseInfo;

    iget-object v1, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mAdvertisingSetParameters:Landroid/bluetooth/le/AdvertisingSetParameters;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/discovery/info/AdvertiseInfo;-><init>(Landroid/bluetooth/le/AdvertisingSetParameters;Lcom/android/server/uwb/discovery/ble/DiscoveryAdvertisement;)V

    .line 139
    new-instance v1, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;

    sget-object v2, Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;->BLE:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    .line 142
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v3

    .line 143
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 144
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v4

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;-><init>(Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    iput-object v1, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mDiscoveryInfo:Lcom/android/server/uwb/discovery/info/DiscoveryInfo;

    .line 146
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v1, v0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mAttributionSource:Landroid/content/AttributionSource;

    iget-object v0, v0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/x/uwb/com/android/modules/utils/HandlerExecutor;

    iget-object v3, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mHandler:Landroid/os/Handler;

    invoke-direct {v2, v3}, Lcom/android/x/uwb/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v3, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mDiscoveryInfo:Lcom/android/server/uwb/discovery/info/DiscoveryInfo;

    iget-object v4, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mAdvertiseCallback:Lcom/android/server/uwb/pm/PacsControleeSession$PacsAdvertiseCallback;

    .line 147
    invoke-static {v1, v0, v2, v3, v4}, Lcom/android/server/uwb/discovery/DiscoveryProviderFactory;->createAdvertiser(Landroid/content/AttributionSource;Landroid/content/Context;Ljava/util/concurrent/Executor;Lcom/android/server/uwb/discovery/info/DiscoveryInfo;Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider$DiscoveryAdvertiseCallback;)Lcom/android/server/uwb/discovery/DiscoveryAdvertiseProvider;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mDiscoveryProvider:Lcom/android/server/uwb/discovery/DiscoveryProvider;

    .line 153
    invoke-virtual {v0}, Lcom/android/server/uwb/discovery/DiscoveryProvider;->start()Z

    return-void
.end method

.method public stopAdvertising()V
    .registers 1

    .line 159
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mDiscoveryProvider:Lcom/android/server/uwb/discovery/DiscoveryProvider;

    if-eqz p0, :cond_7

    .line 160
    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/DiscoveryProvider;->stop()Z

    :cond_7
    return-void
.end method

.method public transportServerInit()V
    .registers 6

    .line 166
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v1, v0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mAttributionSource:Landroid/content/AttributionSource;

    iget-object v0, v0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mDiscoveryInfo:Lcom/android/server/uwb/discovery/info/DiscoveryInfo;

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 167
    invoke-static {v1, v0, v4, v2, v3}, Lcom/android/server/uwb/discovery/TransportProviderFactory;->createServer(Landroid/content/AttributionSource;Landroid/content/Context;ILcom/android/server/uwb/discovery/info/DiscoveryInfo;Lcom/android/server/uwb/discovery/TransportServerProvider$TransportServerCallback;)Lcom/android/server/uwb/discovery/TransportServerProvider;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mTransportServerProvider:Lcom/android/server/uwb/discovery/TransportServerProvider;

    const/16 v0, 0xca

    .line 174
    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public transportServerStart()V
    .registers 1

    .line 179
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mTransportServerProvider:Lcom/android/server/uwb/discovery/TransportServerProvider;

    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/TransportProvider;->start()Z

    return-void
.end method

.method public transportServerStop()V
    .registers 1

    .line 184
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession;->mTransportServerProvider:Lcom/android/server/uwb/discovery/TransportServerProvider;

    invoke-virtual {p0}, Lcom/android/server/uwb/discovery/TransportProvider;->stop()Z

    return-void
.end method
