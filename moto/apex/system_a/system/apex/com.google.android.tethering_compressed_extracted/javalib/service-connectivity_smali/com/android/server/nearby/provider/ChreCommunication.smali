.class public Lcom/android/server/nearby/provider/ChreCommunication;
.super Landroid/hardware/location/ContextHubClientCallback;
.source "ChreCommunication.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;,
        Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;
    }
.end annotation


# instance fields
.field private mCallback:Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

.field private mChreSupport:Ljava/lang/Boolean;

.field private final mContext:Landroid/content/Context;

.field private mContextHubClient:Landroid/hardware/location/ContextHubClient;

.field private mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mInjector:Lcom/android/server/nearby/injector/Injector;

.field private mNanoAppVersion:J

.field private mStarted:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/android/server/nearby/provider/ChreCommunication;)Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCallback:Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/nearby/provider/ChreCommunication;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContextHubClient(Lcom/android/server/nearby/provider/ChreCommunication;)Landroid/hardware/location/ContextHubClient;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mContextHubClient:Landroid/hardware/location/ContextHubClient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCountDownLatch(Lcom/android/server/nearby/provider/ChreCommunication;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExecutor(Lcom/android/server/nearby/provider/ChreCommunication;)Ljava/util/concurrent/Executor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStarted(Lcom/android/server/nearby/provider/ChreCommunication;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mStarted:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmChreSupport(Lcom/android/server/nearby/provider/ChreCommunication;Ljava/lang/Boolean;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mChreSupport:Ljava/lang/Boolean;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmContextHubClient(Lcom/android/server/nearby/provider/ChreCommunication;Landroid/hardware/location/ContextHubClient;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mContextHubClient:Landroid/hardware/location/ContextHubClient;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCountDownLatch(Lcom/android/server/nearby/provider/ChreCommunication;Ljava/util/concurrent/CountDownLatch;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNanoAppVersion(Lcom/android/server/nearby/provider/ChreCommunication;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mNanoAppVersion:J

    return-void
.end method

.method public constructor <init>(Lcom/android/server/nearby/injector/Injector;Landroid/content/Context;Ljava/util/concurrent/Executor;)V
    .registers 6

    .line 84
    invoke-direct {p0}, Landroid/hardware/location/ContextHubClientCallback;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mStarted:Z

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mChreSupport:Ljava/lang/Boolean;

    const-wide/16 v0, -0x1

    .line 79
    iput-wide v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mNanoAppVersion:J

    .line 85
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 86
    iput-object p2, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mContext:Landroid/content/Context;

    .line 87
    iput-object p3, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method static contextHubTransactionResultToString(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_32

    .line 235
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "UNKNOWN_RESULT value=%d"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 233
    :pswitch_16
    const-string p0, "RESULT_FAILED_HAL_UNAVAILABLE"

    return-object p0

    .line 231
    :pswitch_19
    const-string p0, "RESULT_FAILED_SERVICE_INTERNAL_FAILURE"

    return-object p0

    .line 229
    :pswitch_1c
    const-string p0, "RESULT_FAILED_TIMEOUT"

    return-object p0

    .line 227
    :pswitch_1f
    const-string p0, "RESULT_FAILED_AT_HUB"

    return-object p0

    .line 225
    :pswitch_22
    const-string p0, "RESULT_FAILED_BUSY"

    return-object p0

    .line 223
    :pswitch_25
    const-string p0, "RESULT_FAILED_UNINITIALIZED"

    return-object p0

    .line 221
    :pswitch_28
    const-string p0, "RESULT_FAILED_BAD_PARAMS"

    return-object p0

    .line 219
    :pswitch_2b
    const-string p0, "RESULT_FAILED_UNKNOWN"

    return-object p0

    .line 217
    :pswitch_2e
    const-string p0, "RESULT_SUCCESS"

    return-object p0

    nop

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
    .end packed-switch
.end method


# virtual methods
.method public available()Ljava/lang/Boolean;
    .registers 1

    .line 96
    iget-object p0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mChreSupport:Ljava/lang/Boolean;

    return-object p0
.end method

.method public declared-synchronized onHubReset(Landroid/hardware/location/ContextHubClient;)V
    .registers 2

    monitor-enter p0

    .line 204
    :try_start_1
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCallback:Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    invoke-interface {p1}, Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;->onHubReset()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 205
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public declared-synchronized onMessageFromNanoApp(Landroid/hardware/location/ContextHubClient;Landroid/hardware/location/NanoAppMessage;)V
    .registers 3

    monitor-enter p0

    .line 199
    :try_start_1
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCallback:Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    invoke-interface {p1, p2}, Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;->onMessageFromNanoApp(Landroid/hardware/location/NanoAppMessage;)V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 200
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public declared-synchronized onNanoAppLoaded(Landroid/hardware/location/ContextHubClient;J)V
    .registers 6

    monitor-enter p0

    .line 209
    :try_start_1
    const-string p1, "NearbyService"

    const-string v0, "Nanoapp ID loaded: %s"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCallback:Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    invoke-interface {p1, p2, p3}, Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;->onNanoAppRestart(J)V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1b

    .line 211
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception p1

    :try_start_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw p1
.end method

.method public queryNanoAppVersion()J
    .registers 5

    .line 182
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_f

    goto :goto_2a

    .line 187
    :cond_f
    :try_start_f
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 189
    const-string v0, "NearbyService"

    const-string v1, "Failed to get ContextHubTransaction result before the timeout."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_22} :catch_23

    goto :goto_27

    :catch_23
    move-exception v0

    .line 192
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 194
    :cond_27
    :goto_27
    iget-wide v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mNanoAppVersion:J

    return-wide v0

    .line 184
    :cond_2a
    :goto_2a
    iget-wide v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mNanoAppVersion:J

    return-wide v0
.end method

.method public declared-synchronized sendMessageToNanoApp(Landroid/hardware/location/NanoAppMessage;)Z
    .registers 6

    monitor-enter p0

    .line 161
    :try_start_1
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mContextHubClient:Landroid/hardware/location/ContextHubClient;

    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 162
    const-string p1, "NearbyService"

    const-string v0, "Error sending message to nanoapp, contextHubClient is null"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 163
    monitor-exit p0

    return v1

    :catchall_f
    move-exception p1

    goto :goto_33

    .line 165
    :cond_11
    :try_start_11
    invoke-virtual {v0, p1}, Landroid/hardware/location/ContextHubClient;->sendMessageToNanoApp(Landroid/hardware/location/NanoAppMessage;)I

    move-result p1

    if-eqz p1, :cond_30

    .line 167
    const-string v0, "NearbyService"

    .line 170
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const-string v3, "Error sending message to nanoapp: %s"

    .line 172
    invoke-static {p1}, Lcom/android/server/nearby/provider/ChreCommunication;->contextHubTransactionResultToString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 169
    invoke-static {v2, v3, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 167
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catchall {:try_start_11 .. :try_end_2e} :catchall_f

    .line 173
    monitor-exit p0

    return v1

    .line 175
    :cond_30
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :goto_33
    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_f

    throw p1
.end method

.method public declared-synchronized start(Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;Ljava/util/Set;)V
    .registers 10

    monitor-enter p0

    .line 107
    :try_start_1
    iget-object v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {v0}, Lcom/android/server/nearby/injector/Injector;->getContextHubManager()Landroid/hardware/location/ContextHubManager;

    move-result-object v6
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_76

    if-nez v6, :cond_16

    .line 109
    :try_start_9
    const-string p1, "NearbyService"

    const-string p2, "ContexHub not available in this device"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_12

    .line 110
    monitor-exit p0

    return-void

    :catchall_12
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto :goto_7c

    .line 112
    :cond_16
    :try_start_16
    const-string v0, "NearbyService"

    const-string v1, "[ChreCommunication] Start ChreCommunication"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-static {p1}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 116
    iget-boolean v0, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mStarted:Z
    :try_end_2b
    .catchall {:try_start_16 .. :try_end_2b} :catchall_76

    if-eqz v0, :cond_3b

    .line 117
    :try_start_2d
    const-string p1, "NearbyService"

    const-string p2, "ChreCommunication already started"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCallback:Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    invoke-interface {p1, v1}, Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;->started(Z)V
    :try_end_39
    .catchall {:try_start_2d .. :try_end_39} :catchall_12

    .line 119
    monitor-exit p0

    return-void

    .line 124
    :cond_3b
    :try_start_3b
    iput-boolean v1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mStarted:Z

    .line 125
    iput-object p1, p0, Lcom/android/server/nearby/provider/ChreCommunication;->mCallback:Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;

    .line 127
    invoke-virtual {v6}, Landroid/hardware/location/ContextHubManager;->getContextHubs()Ljava/util/List;

    move-result-object p1

    .line 131
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 133
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/hardware/location/ContextHubInfo;

    .line 134
    invoke-virtual {v6, v3}, Landroid/hardware/location/ContextHubManager;->queryNanoApps(Landroid/hardware/location/ContextHubInfo;)Landroid/hardware/location/ContextHubTransaction;

    move-result-object v0

    .line 135
    const-string v1, "NearbyService"

    const-string v2, "After query Nano Apps "

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    new-instance v1, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;
    :try_end_66
    .catchall {:try_start_3b .. :try_end_66} :catchall_76

    move-object v2, p0

    move-object v5, p2

    :try_start_68
    invoke-direct/range {v1 .. v6}, Lcom/android/server/nearby/provider/ChreCommunication$OnQueryCompleteListener;-><init>(Lcom/android/server/nearby/provider/ChreCommunication;Landroid/hardware/location/ContextHubInfo;Ljava/util/List;Ljava/util/Set;Landroid/hardware/location/ContextHubManager;)V

    iget-object p0, v2, Lcom/android/server/nearby/provider/ChreCommunication;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/location/ContextHubTransaction;->setOnCompleteListener(Landroid/hardware/location/ContextHubTransaction$OnCompleteListener;Ljava/util/concurrent/Executor;)V
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_73

    move-object p0, v2

    move-object p2, v5

    goto :goto_4c

    :catchall_73
    move-exception v0

    :goto_74
    move-object p1, v0

    goto :goto_7c

    :catchall_76
    move-exception v0

    move-object v2, p0

    goto :goto_74

    :cond_79
    move-object v2, p0

    .line 140
    monitor-exit v2

    return-void

    :goto_7c
    :try_start_7c
    monitor-exit v2
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_73

    throw p1
.end method
