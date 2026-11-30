.class public Lcom/android/server/ranging/rtt/RttAdapter;
.super Ljava/lang/Object;
.source "RttAdapter.java"

# interfaces
.implements Lcom/android/server/ranging/RangingAdapter;


# static fields
.field private static final TAG:Ljava/lang/String; = "RttAdapter"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

.field private mConfig:Lcom/android/server/ranging/rtt/RttConfig;

.field private final mContext:Landroid/content/Context;

.field private mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

.field private final mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

.field private final mLock:Ljava/lang/Object;

.field private final mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

.field private mPeerDevice:Landroid/ranging/RangingDevice;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;

.field private mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

.field private final mRttClientResultHandlers:Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;

.field private final mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

.field private final mRttService:Lcom/android/ranging/rtt/backend/RttService;

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;

.field mTech:Lcom/android/server/ranging/RangingTechnology;


# direct methods
.method public static synthetic $r8$lambda$ClHQ3_x8SqqrUvcpVxzuVnLOp98(Lcom/android/server/ranging/rtt/RttAdapter;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/rtt/RttAdapter;->lambda$start$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$Z6NZEbp73ac9I9Z-gZ5eGakOgEE(Lcom/android/server/ranging/rtt/RttAdapter;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/rtt/RttAdapter;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCallbacks(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataNotificationManager(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/common/DataNotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/ranging/rtt/RttAdapter;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeerDevice(Lcom/android/server/ranging/rtt/RttAdapter;)Landroid/ranging/RangingDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mPeerDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/common/StateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcloseForReason(Lcom/android/server/ranging/rtt/RttAdapter;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/rtt/RttAdapter;->closeForReason(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/rtt/RttAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;ILcom/android/server/ranging/RangingTechnology;)V
    .registers 15

    .line 101
    new-instance v5, Lcom/android/ranging/rtt/backend/RttServiceImpl;

    .line 103
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->RTT:Lcom/android/server/ranging/RangingTechnology;

    if-ne p6, v0, :cond_8

    const/4 v0, 0x2

    goto :goto_9

    :cond_8
    const/4 v0, 0x4

    .line 104
    :goto_9
    invoke-direct {v5, p1, v0}, Lcom/android/ranging/rtt/backend/RttServiceImpl;-><init>(Landroid/content/Context;I)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v6, p5

    move-object v7, p6

    .line 101
    invoke-direct/range {v0 .. v7}, Lcom/android/server/ranging/rtt/RttAdapter;-><init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;Lcom/android/ranging/rtt/backend/RttService;ILcom/android/server/ranging/RangingTechnology;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/lang/Object;Lcom/android/ranging/rtt/backend/RttService;ILcom/android/server/ranging/RangingTechnology;)V
    .registers 10

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;-><init>(Lcom/android/server/ranging/rtt/RttAdapter;Lcom/android/server/ranging/rtt/RttAdapter-IA;)V

    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClientResultHandlers:Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;

    .line 74
    new-instance v0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;

    invoke-direct {v0, p0, v1}, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;-><init>(Lcom/android/server/ranging/rtt/RttAdapter;Lcom/android/server/ranging/rtt/RttAdapter-IA;)V

    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    .line 90
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->RTT:Lcom/android/server/ranging/RangingTechnology;

    .line 117
    iput-object p7, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mTech:Lcom/android/server/ranging/RangingTechnology;

    if-ne p7, v0, :cond_26

    .line 119
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p7

    if-eqz p7, :cond_1f

    goto :goto_2c

    .line 120
    :cond_1f
    const-string p0, "WiFi RTT system feature not found."

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 123
    :cond_26
    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttStationCapabilitiesAdapter;->isSupported(Landroid/content/Context;)Z

    move-result p7

    if-eqz p7, :cond_87

    .line 127
    :goto_2c
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mContext:Landroid/content/Context;

    .line 128
    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 129
    new-instance p2, Lcom/android/server/ranging/common/StateMachine;

    sget-object p7, Lcom/android/server/ranging/rtt/RttAdapter$State;->STOPPED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    invoke-direct {p2, p7, p4}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 130
    iput-object p4, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mLock:Ljava/lang/Object;

    .line 131
    iput-object p5, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttService:Lcom/android/ranging/rtt/backend/RttService;

    .line 132
    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mTech:Lcom/android/server/ranging/RangingTechnology;

    if-ne p2, v0, :cond_50

    const/4 p2, 0x1

    if-ne p6, p2, :cond_49

    .line 134
    invoke-interface {p5, p1}, Lcom/android/ranging/rtt/backend/RttService;->getSubscriber(Landroid/content/Context;)Lcom/android/ranging/rtt/backend/RttRangingDevice;

    move-result-object p2

    goto :goto_4d

    .line 135
    :cond_49
    invoke-interface {p5, p1}, Lcom/android/ranging/rtt/backend/RttService;->getPublisher(Landroid/content/Context;)Lcom/android/ranging/rtt/backend/RttRangingDevice;

    move-result-object p2

    :goto_4d
    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    goto :goto_56

    .line 137
    :cond_50
    invoke-interface {p5, p1}, Lcom/android/ranging/rtt/backend/RttService;->getStation(Landroid/content/Context;)Lcom/android/ranging/rtt/backend/RttRangingDevice;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    .line 140
    :goto_56
    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    .line 141
    iput-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 142
    iput-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 143
    new-instance p2, Lcom/android/server/ranging/common/DataNotificationManager;

    new-instance p3, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p3}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 144
    invoke-virtual {p3}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p3

    new-instance p4, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p4}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 145
    invoke-virtual {p4}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 147
    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    .line 148
    new-instance p1, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/rtt/RttAdapter;)V

    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    return-void

    .line 124
    :cond_87
    const-string p0, "WiFi 8011mc system feature not found"

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private clear()V
    .registers 3

    .line 345
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mConfig:Lcom/android/server/ranging/rtt/RttConfig;

    invoke-virtual {v0}, Lcom/android/server/ranging/rtt/RttConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result v0

    if-lez v0, :cond_13

    .line 346
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    :cond_13
    const/4 v0, 0x0

    .line 348
    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 349
    iput-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mPeerDevice:Landroid/ranging/RangingDevice;

    return-void
.end method

.method private closeForReason(I)V
    .registers 5

    .line 334
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 335
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/rtt/RttAdapter$State;->STOPPED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 336
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    if-eqz v1, :cond_1f

    .line 337
    iget-object v2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mPeerDevice:Landroid/ranging/RangingDevice;

    invoke-static {v2}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V

    .line 338
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {v1, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    goto :goto_1f

    :catchall_1d
    move-exception p0

    goto :goto_24

    .line 340
    :cond_1f
    :goto_1f
    invoke-direct {p0}, Lcom/android/server/ranging/rtt/RttAdapter;->clear()V

    .line 341
    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1d

    throw p0
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 149
    sget-object v0, Lcom/android/server/ranging/rtt/RttAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Measurements limit exceeded. Stopping the session"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/ranging/rtt/RttAdapter;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$start$1()V
    .registers 3

    .line 200
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttListener:Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->startRanging(Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;Ljava/util/concurrent/ExecutorService;)V

    return-void
.end method


# virtual methods
.method public appInBackgroundTimeout()V
    .registers 3

    .line 234
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/rtt/RttAdapter$State;->STOPPED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    if-eq v0, v1, :cond_11

    .line 235
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttAdapter;->stop()V

    :cond_11
    return-void
.end method

.method public appMovedToBackground()V
    .registers 3

    .line 220
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/rtt/RttAdapter$State;->STOPPED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    if-eq v0, v1, :cond_13

    .line 221
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToBackground()V

    :cond_13
    return-void
.end method

.method public appMovedToForeground()V
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/rtt/RttAdapter$State;->STOPPED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    if-eq v0, v1, :cond_13

    .line 228
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToForeground()V

    :cond_13
    return-void
.end method

.method public reconfigureRangingInterval(I)V
    .registers 4

    .line 214
    sget-object v0, Lcom/android/server/ranging/rtt/RttAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Reconfigure ranging interval called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-virtual {p0, p1}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->reconfigureRangingInterval(I)V

    return-void
.end method

.method public start(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/content/AttributionSource;Lcom/android/server/ranging/RangingAdapter$Callback;)V
    .registers 7

    .line 170
    sget-object v0, Lcom/android/server/ranging/rtt/RttAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Start called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    .line 172
    iput-object p3, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    if-eqz p2, :cond_29

    .line 173
    iget-object p3, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 174
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    .line 175
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 173
    invoke-virtual {p3, p2, v1}, Lcom/android/server/ranging/RangingInjector;->isForegroundAppOrService(ILjava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_29

    .line 176
    const-string p1, "Background ranging is not supported"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x7

    .line 177
    invoke-direct {p0, p1}, Lcom/android/server/ranging/rtt/RttAdapter;->closeForReason(I)V

    return-void

    .line 180
    :cond_29
    instance-of p2, p1, Lcom/android/server/ranging/rtt/RttConfig;

    const/4 p3, 0x6

    if-eqz p2, :cond_b8

    check-cast p1, Lcom/android/server/ranging/rtt/RttConfig;

    .line 185
    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/rtt/RttAdapter$State;->STOPPED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    sget-object v2, Lcom/android/server/ranging/rtt/RttAdapter$State;->STARTED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    invoke-virtual {p2, v1, v2}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result p2

    if-nez p2, :cond_45

    .line 186
    const-string p1, "Attempted to start adapter when it was already started"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    invoke-direct {p0, p3}, Lcom/android/server/ranging/rtt/RttAdapter;->closeForReason(I)V

    return-void

    .line 190
    :cond_45
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mConfig:Lcom/android/server/ranging/rtt/RttConfig;

    .line 191
    invoke-virtual {p1}, Lcom/android/server/ranging/rtt/RttConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mPeerDevice:Landroid/ranging/RangingDevice;

    .line 192
    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-virtual {p1}, Lcom/android/server/ranging/rtt/RttConfig;->asBackendParameters()Lcom/android/ranging/rtt/backend/RttRangingParameters;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->setRangingParameters(Lcom/android/ranging/rtt/backend/RttRangingParameters;)V

    .line 193
    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    iget-object p3, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 194
    invoke-virtual {p3}, Lcom/android/server/ranging/RangingInjector;->getDeviceConfigFacade()Lcom/android/server/ranging/DeviceConfigFacade;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/server/ranging/DeviceConfigFacade;->getRttRangingRequestDelay()I

    move-result p3

    .line 193
    invoke-virtual {p2, p3}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->setRangingRequestDelay(I)V

    .line 195
    new-instance p2, Lcom/android/server/ranging/common/DataNotificationManager;

    .line 196
    invoke-virtual {p1}, Lcom/android/server/ranging/rtt/RttConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p3

    invoke-virtual {p3}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object p3

    .line 197
    invoke-virtual {p1}, Lcom/android/server/ranging/rtt/RttConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 199
    new-instance p1, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/rtt/RttAdapter;)V

    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 202
    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClientResultHandlers:Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;

    iget-object p2, p2, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;->startRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    iget-object p3, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {p1, p2, p3}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    .line 203
    iget-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mConfig:Lcom/android/server/ranging/rtt/RttConfig;

    invoke-virtual {p1}, Lcom/android/server/ranging/rtt/RttConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p1

    if-lez p1, :cond_b7

    .line 204
    iget-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object p3, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mConfig:Lcom/android/server/ranging/rtt/RttConfig;

    .line 207
    invoke-virtual {p3}, Lcom/android/server/ranging/rtt/RttConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p3

    invoke-virtual {p3}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p3

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    .line 208
    invoke-virtual {p0}, Lcom/android/ranging/rtt/backend/RttRangingDevice;->getRttRangingParameters()Lcom/android/ranging/rtt/backend/RttRangingParameters;

    move-result-object p0

    invoke-static {p0}, Lcom/android/ranging/rtt/backend/RttRangingParameters;->getIntervalMs(Lcom/android/ranging/rtt/backend/RttRangingParameters;)I

    move-result p0

    .line 204
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/ranging/common/RangingUtils;->setMeasurementsLimitTimeout(Landroid/app/AlarmManager;Landroid/app/AlarmManager$OnAlarmListener;II)V

    :cond_b7
    return-void

    .line 181
    :cond_b8
    const-string p1, "Tried to start adapter with invalid ranging parameters"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {p0, p3}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    return-void
.end method

.method public stop()V
    .registers 4

    .line 241
    sget-object v0, Lcom/android/server/ranging/rtt/RttAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Stop called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/rtt/RttAdapter$State;->STOPPED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    if-ne v1, v2, :cond_17

    .line 243
    const-string p0, "Attempted to stop adapter when it was already stopped"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 247
    :cond_17
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClient:Lcom/android/ranging/rtt/backend/RttRangingDevice;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/server/ranging/rtt/RttAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/android/ranging/rtt/backend/RttRangingDevice;)V

    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {v1, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->submit(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 248
    iget-object v1, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mRttClientResultHandlers:Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;

    iget-object v1, v1, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;->stopRanging:Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter;->mExecutorService:Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    invoke-static {v0, v1, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method
