.class Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;
.super Landroid/os/Handler;
.source "RangingServiceManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/RangingServiceManager;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/RangingServiceManager;Landroid/os/Looper;)V
    .registers 3

    .line 409
    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    .line 410
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public enqueueTask(Lcom/android/server/ranging/RangingServiceManager$RangingTask;Ljava/lang/Object;)V
    .registers 4

    .line 414
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v0}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingTaskManager(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 415
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->getValue()I

    move-result p1

    iput p1, v0, Landroid/os/Message;->what:I

    .line 416
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 417
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public enqueueTask(Lcom/android/server/ranging/RangingServiceManager$RangingTask;Ljava/lang/Object;I)V
    .registers 5

    .line 421
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v0}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingTaskManager(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 422
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->getValue()I

    move-result p1

    iput p1, v0, Landroid/os/Message;->what:I

    .line 423
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 424
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 425
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 430
    iget v0, p1, Landroid/os/Message;->what:I

    invoke-static {v0}, Lcom/android/server/ranging/RangingServiceManager$RangingTask;->fromValue(I)Lcom/android/server/ranging/RangingServiceManager$RangingTask;

    move-result-object v0

    .line 431
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_43

    const/4 p0, 0x1

    if-eq v0, p0, :cond_3b

    const/4 p0, 0x2

    if-eq v0, p0, :cond_2f

    const/4 p0, 0x3

    if-eq v0, p0, :cond_23

    const/4 p0, 0x4

    if-eq v0, p0, :cond_19

    return-void

    .line 446
    :cond_19
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/ranging/session/RangingSession;

    .line 447
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {p0, p1}, Lcom/android/server/ranging/session/RangingSession;->reconfigureInterval(I)V

    return-void

    .line 442
    :cond_23
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;

    .line 443
    iget-object p1, p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;->mSession:Lcom/android/server/ranging/session/RangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;->mRangingDevice:Landroid/ranging/RangingDevice;

    invoke-interface {p1, p0}, Lcom/android/server/ranging/session/RangingSession;->removePeer(Landroid/ranging/RangingDevice;)V

    return-void

    .line 438
    :cond_2f
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;

    .line 439
    iget-object p1, p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;->mSession:Lcom/android/server/ranging/session/RangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$DynamicPeer;->mParams:Landroid/ranging/raw/RawResponderRangingConfig;

    invoke-interface {p1, p0}, Lcom/android/server/ranging/session/RangingSession;->addPeer(Landroid/ranging/raw/RawResponderRangingConfig;)V

    return-void

    .line 434
    :cond_3b
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/ranging/session/RangingSession;

    .line 435
    invoke-interface {p0}, Lcom/android/server/ranging/session/RangingSession;->stop()V

    return-void

    .line 432
    :cond_43
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->handleStartRanging(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)V

    return-void
.end method

.method public handleStartRanging(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)V
    .registers 12

    .line 461
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->preference()Landroid/ranging/RangingPreference;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/RangingPreference;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v5

    .line 462
    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetpreference(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/RangingPreference;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/RangingPreference;->getRangingParams()Landroid/ranging/RangingConfig;

    move-result-object v0

    .line 463
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v1}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/ranging/RangingInjector;->getTelemetryManager()Lcom/android/server/ranging/telemetry/TelemetryManager;

    move-result-object v1

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object v2

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetpreference(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/RangingPreference;

    move-result-object v3

    .line 464
    invoke-virtual {v3}, Landroid/ranging/RangingPreference;->getDeviceRole()I

    move-result v3

    .line 465
    invoke-virtual {v0}, Landroid/ranging/RangingConfig;->getRangingSessionType()I

    move-result v4

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;

    move-result-object v6

    .line 463
    invoke-virtual {v1, v2, v3, v4, v6}, Lcom/android/server/ranging/telemetry/TelemetryManager;->registerLogger(Landroid/ranging/SessionHandle;IILandroid/content/AttributionSource;)V

    .line 466
    new-instance v6, Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object v2

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetcallbacks(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/IRangingCallbacks;

    move-result-object v3

    invoke-direct {v6, v1, v2, v3}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;-><init>(Lcom/android/server/ranging/RangingServiceManager;Landroid/ranging/SessionHandle;Landroid/ranging/IRangingCallbacks;)V

    const/4 v1, 0x0

    .line 468
    invoke-static {v0, v1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$$ExternalSyntheticTypeSwitchClass0;->switchDispatch(Ljava/lang/Object;I)I

    move-result v1

    if-eqz v1, :cond_101

    const/4 v2, 0x1

    if-eq v1, v2, :cond_e0

    const/4 v2, 0x2

    if-eq v1, v2, :cond_bf

    const/4 v2, 0x3

    if-eq v1, v2, :cond_98

    const/4 v2, 0x4

    if-eq v1, v2, :cond_71

    .line 487
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Unknown configuration object "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x6

    .line 488
    invoke-virtual {v6, p0}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void

    .line 482
    :cond_71
    check-cast v0, Landroid/ranging/oob/OobResponderRangingConfig;

    iget-object v9, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    new-instance v1, Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;

    move-result-object v2

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v4}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object v4

    iget-object v7, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v7}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmAdapterExecutor(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    move-result-object v7

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {p0}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/RangingServiceManager;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v8

    invoke-direct/range {v1 .. v8}, Lcom/android/server/ranging/session/OobResponderRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/util/concurrent/ScheduledExecutorService;)V

    invoke-virtual {v9, v0, p1, v1}, Lcom/android/server/ranging/RangingServiceManager;->startSession(Landroid/ranging/RangingConfig;Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;Lcom/android/server/ranging/session/RangingSession;)V

    return-void

    .line 478
    :cond_98
    check-cast v0, Landroid/ranging/oob/OobInitiatorRangingConfig;

    iget-object v9, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;

    move-result-object v2

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v4}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object v4

    iget-object v7, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v7}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmAdapterExecutor(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    move-result-object v7

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {p0}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/RangingServiceManager;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v8

    invoke-direct/range {v1 .. v8}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;Ljava/util/concurrent/ScheduledExecutorService;)V

    invoke-virtual {v9, v0, p1, v1}, Lcom/android/server/ranging/RangingServiceManager;->startSession(Landroid/ranging/RangingConfig;Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;Lcom/android/server/ranging/session/RangingSession;)V

    return-void

    .line 475
    :cond_bf
    check-cast v0, Landroid/ranging/raw/RawResponderRangingConfig;

    iget-object v8, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    new-instance v1, Lcom/android/server/ranging/session/RawResponderRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;

    move-result-object v2

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v4}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {p0}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmAdapterExecutor(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    move-result-object v7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/ranging/session/RawResponderRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V

    invoke-virtual {v8, v0, p1, v1}, Lcom/android/server/ranging/RangingServiceManager;->startSession(Landroid/ranging/RangingConfig;Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;Lcom/android/server/ranging/session/RangingSession;)V

    return-void

    .line 472
    :cond_e0
    check-cast v0, Landroid/ranging/raw/RawInitiatorRangingConfig;

    iget-object v8, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    new-instance v1, Lcom/android/server/ranging/session/RawInitiatorRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;

    move-result-object v2

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v4}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {p0}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmAdapterExecutor(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    move-result-object v7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/ranging/session/RawInitiatorRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V

    invoke-virtual {v8, v0, p1, v1}, Lcom/android/server/ranging/RangingServiceManager;->startSession(Landroid/ranging/RangingConfig;Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;Lcom/android/server/ranging/session/RangingSession;)V

    return-void

    .line 469
    :cond_101
    check-cast v0, Landroid/ranging/raw/RawDtTagRangingConfig;

    iget-object v8, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    new-instance v1, Lcom/android/server/ranging/session/RawDtTagRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgetattributionSource(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/content/AttributionSource;

    move-result-object v2

    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;->-$$Nest$fgethandle(Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;)Landroid/ranging/SessionHandle;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v4}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {p0}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmAdapterExecutor(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;

    move-result-object v7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/ranging/session/RawDtTagRangingSession;-><init>(Landroid/content/AttributionSource;Landroid/ranging/SessionHandle;Lcom/android/server/ranging/RangingInjector;Landroid/ranging/SessionConfig;Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/x/ranging/com/google/common/util/concurrent/ListeningExecutorService;)V

    invoke-virtual {v8, v0, p1, v1}, Lcom/android/server/ranging/RangingServiceManager;->startSession(Landroid/ranging/RangingConfig;Lcom/android/server/ranging/RangingServiceManager$RangingTaskManager$StartRangingArgs;Lcom/android/server/ranging/session/RangingSession;)V

    return-void
.end method
