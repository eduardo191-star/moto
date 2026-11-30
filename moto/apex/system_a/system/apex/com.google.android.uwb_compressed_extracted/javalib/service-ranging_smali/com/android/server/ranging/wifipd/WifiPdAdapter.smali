.class public Lcom/android/server/ranging/wifipd/WifiPdAdapter;
.super Ljava/lang/Object;
.source "WifiPdAdapter.java"

# interfaces
.implements Lcom/android/server/ranging/RangingAdapter;


# static fields
.field private static final TAG:Ljava/lang/String; = "WifiPdAdapter"


# instance fields
.field private final mAttributionSource:Landroid/content/AttributionSource;

.field private mCallback:Lcom/android/server/ranging/RangingAdapter$Callback;

.field private final mContext:Landroid/content/Context;

.field private mContinuousRangingResultCallback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

.field private mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

.field private final mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

.field private final mLock:Ljava/lang/Object;

.field private mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

.field private mPeer:Landroid/ranging/RangingDevice;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;

.field private final mRangingServiceRole:I

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;

.field private final mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mCallback:Lcom/android/server/ranging/RangingAdapter$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeer(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Landroid/ranging/RangingDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mPeer:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Lcom/android/server/ranging/common/StateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smconvertReason(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->convertReason(I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Landroid/content/AttributionSource;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;I)V
    .registers 8

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    new-instance v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;-><init>(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)V

    .line 92
    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mContext:Landroid/content/Context;

    .line 93
    iput-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 94
    iput-object p3, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mAttributionSource:Landroid/content/AttributionSource;

    .line 95
    iput-object p4, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    .line 96
    new-instance p2, Lcom/android/server/ranging/common/StateMachine;

    sget-object p3, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    invoke-direct {p2, p3, p5}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 97
    iput-object p5, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mLock:Ljava/lang/Object;

    if-nez p6, :cond_1f

    const/4 p2, 0x2

    goto :goto_20

    :cond_1f
    const/4 p2, 0x1

    .line 99
    :goto_20
    iput p2, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mRangingServiceRole:I

    .line 100
    const-class p2, Landroid/net/wifi/rtt/WifiRttManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/rtt/WifiRttManager;

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    .line 101
    new-instance p1, Lcom/android/server/ranging/common/DataNotificationManager;

    new-instance p2, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p2}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 102
    invoke-virtual {p2}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p2

    new-instance p3, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p3}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 103
    invoke-virtual {p3}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    return-void
.end method

.method private clear()V
    .registers 2

    const/4 v0, 0x0

    .line 245
    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mCallback:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 246
    iput-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mContinuousRangingResultCallback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

    return-void
.end method

.method private static convertReason(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v0, 0x2

    if-eq p0, v0, :cond_e

    const/16 v0, 0xc

    if-eq p0, v0, :cond_c

    const/4 p0, 0x0

    return p0

    :cond_c
    const/4 p0, 0x4

    return p0

    :cond_e
    const/4 p0, 0x3

    return p0
.end method


# virtual methods
.method public appInBackgroundTimeout()V
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 228
    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    if-eq v0, v1, :cond_11

    .line 229
    invoke-virtual {p0}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->stop()V

    :cond_11
    return-void
.end method

.method public appMovedToBackground()V
    .registers 3

    .line 211
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 212
    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    if-eq v0, v1, :cond_13

    .line 213
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToBackground()V

    :cond_13
    return-void
.end method

.method public appMovedToForeground()V
    .registers 3

    .line 219
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 220
    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    if-eq v0, v1, :cond_13

    .line 221
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToForeground()V

    :cond_13
    return-void
.end method

.method public closeForReason(I)V
    .registers 5

    .line 234
    iget-object v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 235
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 236
    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mCallback:Lcom/android/server/ranging/RangingAdapter$Callback;

    if-eqz v1, :cond_1f

    .line 237
    iget-object v2, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mPeer:Landroid/ranging/RangingDevice;

    invoke-static {v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V

    .line 238
    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mCallback:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {v1, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    goto :goto_1f

    :catchall_1d
    move-exception p0

    goto :goto_24

    .line 240
    :cond_1f
    :goto_1f
    invoke-direct {p0}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->clear()V

    .line 241
    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1d

    throw p0
.end method

.method public start(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/content/AttributionSource;Lcom/android/server/ranging/RangingAdapter$Callback;)V
    .registers 10

    .line 117
    sget-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Start called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iput-object p3, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mCallback:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 119
    iput-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz p2, :cond_29

    .line 120
    iget-object p3, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 121
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    .line 122
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 120
    invoke-virtual {p3, p2, v1}, Lcom/android/server/ranging/RangingInjector;->isForegroundAppOrService(ILjava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_29

    .line 123
    const-string p1, "Background ranging is not supported"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x7

    .line 124
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->closeForReason(I)V

    return-void

    .line 128
    :cond_29
    instance-of p2, p1, Lcom/android/server/ranging/wifipd/WifiPdConfig;

    const/4 p3, 0x6

    if-eqz p2, :cond_129

    check-cast p1, Lcom/android/server/ranging/wifipd/WifiPdConfig;

    .line 134
    iget-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    sget-object v2, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STARTED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    invoke-virtual {p2, v1, v2}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result p2

    if-nez p2, :cond_45

    .line 135
    const-string p1, "Attempted to start adapter when it was already started"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    invoke-virtual {p0, p3}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->closeForReason(I)V

    return-void

    .line 140
    :cond_45
    invoke-virtual {p1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;->getPdRangingParams()Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object p2

    .line 141
    invoke-virtual {p1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mPeer:Landroid/ranging/RangingDevice;

    .line 142
    new-instance v1, Lcom/android/server/ranging/common/DataNotificationManager;

    .line 143
    invoke-virtual {p1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v2

    invoke-virtual {v2}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v2

    .line 144
    invoke-virtual {p1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v3

    invoke-virtual {v3}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 146
    new-instance v1, Landroid/net/wifi/rtt/PasnConfig$Builder;

    const/16 v2, 0x8

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2}, Landroid/net/wifi/rtt/PasnConfig$Builder;-><init>(II)V

    .line 147
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPasnMode()I

    move-result v2

    if-ne v2, v3, :cond_9a

    .line 149
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPassword()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_91

    .line 150
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getDeviceIk()[B

    move-result-object v2

    if-nez v2, :cond_81

    goto :goto_91

    .line 157
    :cond_81
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPassword()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/net/wifi/rtt/PasnConfig$Builder;->setPassword(Ljava/lang/String;)Landroid/net/wifi/rtt/PasnConfig$Builder;

    move-result-object p3

    .line 159
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getDeviceIk()[B

    move-result-object v0

    .line 158
    invoke-virtual {p3, v0}, Landroid/net/wifi/rtt/PasnConfig$Builder;->setProximityDetectionSeekerDeviceIdentityKey([B)Landroid/net/wifi/rtt/PasnConfig$Builder;

    goto :goto_9a

    .line 151
    :cond_91
    :goto_91
    const-string p1, " Password or DeviceIK cannot be null when using Authenticated PASN mode"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-virtual {p0, p3}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->closeForReason(I)V

    return-void

    .line 165
    :cond_9a
    :goto_9a
    new-instance p3, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;

    iget v0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mRangingServiceRole:I

    invoke-direct {p3, v0}, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;-><init>(I)V

    .line 168
    invoke-virtual {p1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v0

    .line 169
    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig;->getNotificationConfigType()I

    move-result v0

    if-eqz v0, :cond_b1

    move v0, v3

    goto :goto_b2

    :cond_b1
    const/4 v0, 0x0

    .line 167
    :goto_b2
    invoke-virtual {p3, v0}, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->setAdvertiserRequireRangeResult(Z)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;

    move-result-object p3

    .line 172
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getDiscoveryChannelFrequencyMhz()I

    move-result v0

    .line 171
    invoke-virtual {p3, v0}, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->setDiscoveryChannelFrequencyMhz(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;

    move-result-object p3

    .line 174
    invoke-virtual {p1}, Lcom/android/server/ranging/wifipd/WifiPdConfig;->getRangingInterval()Ljava/time/Duration;

    move-result-object p1

    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v4

    long-to-int p1, v4

    .line 173
    invoke-virtual {p3, p1}, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->setContinuousRangingIntervalMillis(I)Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;

    move-result-object p1

    .line 175
    invoke-virtual {p1}, Landroid/net/wifi/rtt/ProximityDetectionConfig$Builder;->build()Landroid/net/wifi/rtt/ProximityDetectionConfig;

    move-result-object p1

    .line 177
    new-instance p3, Landroid/net/wifi/rtt/ResponderConfig$Builder;

    invoke-direct {p3}, Landroid/net/wifi/rtt/ResponderConfig$Builder;-><init>()V

    .line 178
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPeerMacAddress()Landroid/net/MacAddress;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object p3

    .line 179
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->isResponder80211azNtbSupported()Z

    move-result v0

    invoke-virtual {p3, v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->set80211azNtbSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object p3

    .line 180
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getChannelWidth()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setChannelWidth(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object p3

    .line 181
    invoke-virtual {p2}, Landroid/ranging/wifi/pd/WifiPdRangingParams;->getPreambleType()I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setPreamble(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object p2

    .line 182
    invoke-virtual {p2, v3}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setResponderType(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object p2

    new-instance p3, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;

    .line 184
    invoke-virtual {v1}, Landroid/net/wifi/rtt/PasnConfig$Builder;->build()Landroid/net/wifi/rtt/PasnConfig;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;-><init>(Landroid/net/wifi/rtt/PasnConfig;)V

    invoke-virtual {p3}, Landroid/net/wifi/rtt/SecureRangingConfig$Builder;->build()Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object p3

    .line 183
    invoke-virtual {p2, p3}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setSecureRangingConfig(Landroid/net/wifi/rtt/SecureRangingConfig;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object p2

    .line 185
    invoke-virtual {p2, p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setProximityDetectionConfig(Landroid/net/wifi/rtt/ProximityDetectionConfig;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object p1

    .line 186
    invoke-virtual {p1}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->build()Landroid/net/wifi/rtt/ResponderConfig;

    move-result-object p1

    .line 188
    new-instance p2, Landroid/net/wifi/rtt/RangingRequest$Builder;

    invoke-direct {p2}, Landroid/net/wifi/rtt/RangingRequest$Builder;-><init>()V

    .line 189
    invoke-virtual {p2, p1}, Landroid/net/wifi/rtt/RangingRequest$Builder;->addResponder(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/RangingRequest$Builder;

    move-result-object p1

    .line 190
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingRequest$Builder;->build()Landroid/net/wifi/rtt/RangingRequest;

    move-result-object p1

    .line 191
    iget-object p2, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    iget-object p3, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mContinuousRangingResultCallback:Landroid/net/wifi/rtt/ContinuousRangingResultCallback;

    const/4 v0, 0x0

    invoke-virtual {p2, v0, p1, p3, p0}, Landroid/net/wifi/rtt/WifiRttManager;->startContinuousRanging(Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Ljava/util/concurrent/Executor;Landroid/net/wifi/rtt/ContinuousRangingResultCallback;)V

    return-void

    .line 129
    :cond_129
    const-string p1, "Tried to start adapter with invalid ranging parameters"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mCallback:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {p0, p3}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    return-void
.end method

.method public stop()V
    .registers 5

    .line 197
    sget-object v0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Stop called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STARTED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    sget-object v3, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STOPPED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 199
    const-string p0, "Attempted to stop adapter when it was already stopped"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 203
    :cond_19
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->mWifiRttManager:Landroid/net/wifi/rtt/WifiRttManager;

    if-nez p0, :cond_1e

    return-void

    :cond_1e
    const/4 v0, 0x0

    .line 206
    invoke-virtual {p0, v0}, Landroid/net/wifi/rtt/WifiRttManager;->cancelRanging(Landroid/os/WorkSource;)V

    return-void
.end method
