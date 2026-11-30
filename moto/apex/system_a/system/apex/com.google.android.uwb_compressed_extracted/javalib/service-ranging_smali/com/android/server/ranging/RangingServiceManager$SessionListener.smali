.class public Lcom/android/server/ranging/RangingServiceManager$SessionListener;
.super Ljava/lang/Object;
.source "RangingServiceManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mRangingCallbacks:Landroid/ranging/IRangingCallbacks;

.field private final mSessionHandle:Landroid/ranging/SessionHandle;

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;

.field private final mTelemetryLogger:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

.field final synthetic this$0:Lcom/android/server/ranging/RangingServiceManager;


# direct methods
.method public static synthetic $r8$lambda$Sc2jkUiflMGIixE3mHHaMv0OvXU(Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->lambda$onTechnologyStopped$1(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bZJ8PO7rJMBlSwRp2SRdcIduSco(Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->lambda$onTechnologyStarted$0(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/ranging/RangingServiceManager;Landroid/ranging/SessionHandle;Landroid/ranging/IRangingCallbacks;)V
    .registers 7

    .line 268
    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 269
    iput-object p2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 270
    iput-object p3, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mRangingCallbacks:Landroid/ranging/IRangingCallbacks;

    .line 271
    new-instance v0, Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CLOSED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    invoke-direct {v0, v1}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;)V

    iput-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 273
    :try_start_12
    invoke-interface {p3}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p3

    const/4 v0, 0x0

    invoke-interface {p3, p0, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1a} :catch_1b

    goto :goto_36

    :catch_1b
    move-exception p3

    .line 275
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to link to death: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 276
    iget-object p2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {p1, p2}, Lcom/android/server/ranging/RangingServiceManager;->stopRanging(Landroid/ranging/SessionHandle;)V

    .line 278
    :goto_36
    invoke-static {p1}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object p1

    .line 279
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingInjector;->getTelemetryManager()Lcom/android/server/ranging/telemetry/TelemetryManager;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {p1, p2}, Lcom/android/server/ranging/telemetry/TelemetryManager;->getLogger(Landroid/ranging/SessionHandle;)Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mTelemetryLogger:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    return-void
.end method

.method private convertReason(I)I
    .registers 2

    .line 0
    const/4 p0, 0x0

    packed-switch p1, :pswitch_data_c

    return p0

    :pswitch_5
    const/4 p0, 0x1

    return p0

    :pswitch_7
    const/4 p0, 0x3

    return p0

    :pswitch_9
    const/4 p0, 0x4

    :pswitch_a
    return p0

    :pswitch_b
    return p1

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private synthetic lambda$onTechnologyStarted$0(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V
    .registers 4

    .line 316
    :try_start_0
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mRangingCallbacks:Landroid/ranging/IRangingCallbacks;

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result p1

    invoke-interface {v0, p0, p2, p1}, Landroid/ranging/IRangingCallbacks;->onStarted(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;I)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 318
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onTechnologyStarted callback failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$onTechnologyStopped$1(Lcom/android/server/ranging/RangingTechnology;Landroid/ranging/RangingDevice;)V
    .registers 4

    .line 331
    :try_start_0
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mRangingCallbacks:Landroid/ranging/IRangingCallbacks;

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result p1

    invoke-interface {v0, p0, p2, p1}, Landroid/ranging/IRangingCallbacks;->onStopped(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;I)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p0

    .line 333
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onTechnologyStopped callback failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 284
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "binderDied : Stopping session: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/RangingServiceManager;->stopRanging(Landroid/ranging/SessionHandle;)V

    return-void
.end method

.method public declared-synchronized onConfigurationComplete(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 5

    monitor-enter p0

    .line 291
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CLOSED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    sget-object v2, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CONFIGURED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 292
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mTelemetryLogger:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->logSessionConfigured(I)V
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_17

    goto :goto_19

    :catchall_17
    move-exception p1

    goto :goto_1b

    .line 294
    :cond_19
    :goto_19
    monitor-exit p0

    return-void

    :goto_1b
    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_17

    throw p1
.end method

.method public onResults(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V
    .registers 4

    .line 342
    :try_start_0
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mRangingCallbacks:Landroid/ranging/IRangingCallbacks;

    iget-object p0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-interface {v0, p0, p1, p2}, Landroid/ranging/IRangingCallbacks;->onResults(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 344
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onData callback failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public declared-synchronized onSessionClosed(I)V
    .registers 8

    const-string v0, "onOpenFailed callback failed: "

    const-string v1, "onClosed callback failed: "

    const-string v2, "onSessionClosed for already closed session: "

    const-string v3, "onSessionClosed reason "

    monitor-enter p0

    .line 349
    :try_start_9
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    iget-object v3, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v3}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmSessions(Lcom/android/server/ranging/RangingServiceManager;)Ljava/util/Map;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/session/RangingSession;

    if-nez v3, :cond_45

    .line 352
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_41
    .catchall {:try_start_9 .. :try_end_41} :catchall_43

    .line 353
    monitor-exit p0

    return-void

    :catchall_43
    move-exception p1

    goto :goto_b0

    .line 355
    :cond_45
    :try_start_45
    invoke-interface {v3}, Lcom/android/server/ranging/session/RangingSession;->close()V

    .line 356
    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    iget-object v2, v2, Lcom/android/server/ranging/RangingServiceManager;->mDbgRecentlyClosedSessions:Lcom/android/server/uwb/util/LruList;

    invoke-virtual {v2, v3}, Lcom/android/server/uwb/util/LruList;->add(Ljava/lang/Object;)V

    .line 357
    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mTelemetryLogger:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    invoke-virtual {v2, p1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->logSessionClosed(I)V

    .line 358
    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->this$0:Lcom/android/server/ranging/RangingServiceManager;

    invoke-static {v2}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$fgetmRangingInjector(Lcom/android/server/ranging/RangingServiceManager;)Lcom/android/server/ranging/RangingInjector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/ranging/RangingInjector;->getTelemetryManager()Lcom/android/server/ranging/telemetry/TelemetryManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/telemetry/TelemetryManager;->unregisterLogger(Landroid/ranging/SessionHandle;)V

    .line 359
    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v3, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CLOSED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/common/StateMachine;->getAndSet(Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object v2

    sget-object v3, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->ACTIVE:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;
    :try_end_6d
    .catchall {:try_start_45 .. :try_end_6d} :catchall_43

    .line 367
    iget-object v4, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mRangingCallbacks:Landroid/ranging/IRangingCallbacks;

    if-ne v2, v3, :cond_90

    .line 361
    :try_start_71
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-direct {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->convertReason(I)I

    move-result p1

    invoke-interface {v4, v0, p1}, Landroid/ranging/IRangingCallbacks;->onClosed(Landroid/ranging/SessionHandle;I)V
    :try_end_7a
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_7a} :catch_7b
    .catchall {:try_start_71 .. :try_end_7a} :catchall_43

    goto :goto_ae

    :catch_7b
    move-exception p1

    .line 363
    :try_start_7c
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8f
    .catchall {:try_start_7c .. :try_end_8f} :catchall_43

    goto :goto_ae

    .line 367
    :cond_90
    :try_start_90
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-direct {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->convertReason(I)I

    move-result p1

    invoke-interface {v4, v1, p1}, Landroid/ranging/IRangingCallbacks;->onOpenFailed(Landroid/ranging/SessionHandle;I)V
    :try_end_99
    .catch Landroid/os/RemoteException; {:try_start_90 .. :try_end_99} :catch_9a
    .catchall {:try_start_90 .. :try_end_99} :catchall_43

    goto :goto_ae

    :catch_9a
    move-exception p1

    .line 369
    :try_start_9b
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ae
    .catchall {:try_start_9b .. :try_end_ae} :catchall_43

    .line 372
    :goto_ae
    monitor-exit p0

    return-void

    :goto_b0
    :try_start_b0
    monitor-exit p0
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_43

    throw p1
.end method

.method public declared-synchronized onSessionOpened()V
    .registers 5

    const-string v0, "onOpened callback failed: "

    monitor-enter p0

    .line 297
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->CONFIGURED:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    sget-object v3, Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;->ACTIVE:Lcom/android/server/ranging/RangingServiceManager$SessionListener$State;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 298
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mTelemetryLogger:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    invoke-virtual {v1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->logSessionStarted()V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_1c

    .line 300
    :try_start_14
    iget-object v1, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mRangingCallbacks:Landroid/ranging/IRangingCallbacks;

    iget-object v2, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-interface {v1, v2}, Landroid/ranging/IRangingCallbacks;->onOpened(Landroid/ranging/SessionHandle;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1b} :catch_1e
    .catchall {:try_start_14 .. :try_end_1b} :catchall_1c

    goto :goto_32

    :catchall_1c
    move-exception v0

    goto :goto_34

    :catch_1e
    move-exception v1

    .line 302
    :try_start_1f
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catchall {:try_start_1f .. :try_end_32} :catchall_1c

    .line 305
    :cond_32
    :goto_32
    monitor-exit p0

    return-void

    :goto_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_1c

    throw v0
.end method

.method public declared-synchronized onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;)V
    .registers 6

    const-string v0, "onTechnologyStarted "

    monitor-enter p0

    .line 310
    :try_start_3
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " peer(s)"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionOpened()V

    .line 313
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mTelemetryLogger:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->logTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;I)V

    .line 314
    new-instance v0, Lcom/android/server/ranging/RangingServiceManager$SessionListener$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/server/ranging/RangingTechnology;)V

    invoke-interface {p2, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_3d

    .line 321
    monitor-exit p0

    return-void

    :catchall_3d
    move-exception p1

    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw p1
.end method

.method public declared-synchronized onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;I)V
    .registers 7

    const-string v0, "onTechnologyStopped "

    monitor-enter p0

    .line 327
    :try_start_3
    invoke-static {}, Lcom/android/server/ranging/RangingServiceManager;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " peer(s)"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iget-object v0, p0, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->mTelemetryLogger:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, p1, v1, p3}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->logTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;II)V

    .line 329
    new-instance p3, Lcom/android/server/ranging/RangingServiceManager$SessionListener$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/RangingServiceManager$SessionListener;Lcom/android/server/ranging/RangingTechnology;)V

    invoke-interface {p2, p3}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_3a

    .line 336
    monitor-exit p0

    return-void

    :catchall_3a
    move-exception p1

    :try_start_3b
    monitor-exit p0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    throw p1
.end method
