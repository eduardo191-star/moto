.class Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;
.super Ljava/lang/Object;
.source "DiscoveryRegistration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceOnLostAlarm"
.end annotation


# instance fields
.field private final mAlarmExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private final mDevice:Landroid/nearby/NearbyDeviceParcelable;

.field private mTimeoutAlarm:Lcom/android/server/nearby/common/CancelableAlarm;

.field final synthetic this$0:Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;


# direct methods
.method public static synthetic $r8$lambda$px5JQefKVr8iGxN6KasaI6n2TkE(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->lambda$start$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;Landroid/nearby/NearbyDeviceParcelable;Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 4

    .line 339
    iput-object p1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->this$0:Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 340
    iput-object p2, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mDevice:Landroid/nearby/NearbyDeviceParcelable;

    .line 341
    iput-object p3, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mAlarmExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method private synthetic lambda$start$0()V
    .registers 6

    .line 347
    const-string v0, "NearbyService"

    const-string v1, "%s timed out after %d ms. Reporting %s on lost."

    const-string v2, "DeviceOnLostAlarm"

    const/16 v3, 0x2710

    .line 348
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mDevice:Landroid/nearby/NearbyDeviceParcelable;

    invoke-virtual {v4}, Landroid/nearby/NearbyDeviceParcelable;->getName()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 347
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->this$0:Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    iget-object v0, v0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->mMultiplexerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 350
    :try_start_22
    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->this$0:Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;

    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mDevice:Landroid/nearby/NearbyDeviceParcelable;

    invoke-virtual {v1, p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->reportDeviceLost(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->executeOperation(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;)V

    .line 351
    monitor-exit v0

    return-void

    :catchall_2f
    move-exception p0

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_22 .. :try_end_31} :catchall_2f

    throw p0
.end method


# virtual methods
.method declared-synchronized cancel()V
    .registers 2

    monitor-enter p0

    .line 356
    :try_start_1
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mTimeoutAlarm:Lcom/android/server/nearby/common/CancelableAlarm;

    if-eqz v0, :cond_e

    .line 357
    invoke-virtual {v0}, Lcom/android/server/nearby/common/CancelableAlarm;->cancel()Z

    const/4 v0, 0x0

    .line 358
    iput-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mTimeoutAlarm:Lcom/android/server/nearby/common/CancelableAlarm;
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    goto :goto_e

    :catchall_c
    move-exception v0

    goto :goto_10

    .line 360
    :cond_e
    :goto_e
    monitor-exit p0

    return-void

    :goto_10
    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_c

    throw v0
.end method

.method declared-synchronized start()V
    .registers 6

    monitor-enter p0

    .line 345
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->cancel()V

    .line 346
    const-string v0, "DeviceOnLostAlarm"

    new-instance v1, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;)V

    iget-object v2, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mAlarmExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const-wide/16 v3, 0x2710

    invoke-static {v0, v1, v3, v4, v2}, Lcom/android/server/nearby/common/CancelableAlarm;->createSingleAlarm(Ljava/lang/String;Ljava/lang/Runnable;JLjava/util/concurrent/ScheduledExecutorService;)Lcom/android/server/nearby/common/CancelableAlarm;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$DeviceOnLostAlarm;->mTimeoutAlarm:Lcom/android/server/nearby/common/CancelableAlarm;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 353
    monitor-exit p0

    return-void

    :catchall_17
    move-exception v0

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v0
.end method
