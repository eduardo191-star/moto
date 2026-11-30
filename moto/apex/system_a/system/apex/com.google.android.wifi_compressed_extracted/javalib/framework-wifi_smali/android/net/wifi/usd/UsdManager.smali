.class public Landroid/net/wifi/usd/UsdManager;
.super Ljava/lang/Object;
.source "UsdManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/usd/UsdManager$PublishSessionCallbackProxy;,
        Landroid/net/wifi/usd/UsdManager$SubscribeSessionCallbackProxy;
    }
.end annotation


# static fields
.field private static final blacklist IS_PROXIMITY_RANGING_IMPL:Z

.field private static final blacklist TAG:Ljava/lang/String;

.field private static final blacklist sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IBooleanListener;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/IBooleanListener;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mService:Landroid/net/wifi/usd/IUsdManager;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetIS_PROXIMITY_RANGING_IMPL()Z
    .registers 1

    sget-boolean v0, Landroid/net/wifi/usd/UsdManager;->IS_PROXIMITY_RANGING_IMPL:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/net/wifi/usd/UsdManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 70
    const-class v0, Landroid/net/wifi/usd/UsdManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/wifi/usd/UsdManager;->TAG:Ljava/lang/String;

    .line 71
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    .line 73
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    .line 76
    invoke-static {}, Lcom/android/wifi/x/com/android/wifi/flags/Flags;->proximityRangingImpl()Z

    move-result v0

    sput-boolean v0, Landroid/net/wifi/usd/UsdManager;->IS_PROXIMITY_RANGING_IMPL:Z

    .line 75
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/net/wifi/usd/IUsdManager;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/wifi/usd/IUsdManager;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Landroid/net/wifi/usd/UsdManager;->mContext:Landroid/content/Context;

    .line 81
    iput-object p2, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    .line 82
    return-void
.end method


# virtual methods
.method public blacklist cancelPublish(I)V
    .registers 4
    .param p1, "sessionId"    # I

    .line 112
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/usd/IUsdManager;->cancelPublish(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 115
    nop

    .line 116
    return-void

    .line 113
    :catch_7
    move-exception v0

    .line 114
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist cancelSubscribe(I)V
    .registers 4
    .param p1, "sessionId"    # I

    .line 103
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v0, p1}, Landroid/net/wifi/usd/IUsdManager;->cancelSubscribe(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 106
    nop

    .line 107
    return-void

    .line 104
    :catch_7
    move-exception v0

    .line 105
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getCharacteristics()Landroid/net/wifi/usd/Characteristics;
    .registers 3

    .line 136
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 140
    :try_start_6
    iget-object v0, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v0}, Landroid/net/wifi/usd/IUsdManager;->getCharacteristics()Landroid/net/wifi/usd/Characteristics;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_d

    return-object v0

    .line 141
    :catch_d
    move-exception v0

    .line 142
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 137
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist publish(Landroid/net/wifi/usd/PublishConfig;Ljava/util/concurrent/Executor;Landroid/net/wifi/usd/PublishSessionCallback;)V
    .registers 6
    .param p1, "publishConfig"    # Landroid/net/wifi/usd/PublishConfig;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "publishSessionCallback"    # Landroid/net/wifi/usd/PublishSessionCallback;

    .line 228
    const-string v0, "publishConfig must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 229
    const-string v0, "executor must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 230
    const-string v0, "publishSessionCallback must not be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 231
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 235
    :try_start_15
    new-instance v0, Landroid/net/wifi/usd/UsdManager$PublishSessionCallbackProxy;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p3, v1}, Landroid/net/wifi/usd/UsdManager$PublishSessionCallbackProxy;-><init>(Landroid/net/wifi/usd/UsdManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/usd/PublishSessionCallback;Landroid/net/wifi/usd/UsdManager-IA;)V

    .line 237
    .local v0, "publishSessionCallbackProxy":Landroid/net/wifi/usd/UsdManager$PublishSessionCallbackProxy;
    iget-object v1, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v1, p1, v0}, Landroid/net/wifi/usd/IUsdManager;->publish(Landroid/net/wifi/usd/PublishConfig;Landroid/net/wifi/usd/IPublishSessionCallback;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_20} :catch_22

    .line 240
    .end local v0    # "publishSessionCallbackProxy":Landroid/net/wifi/usd/UsdManager$PublishSessionCallbackProxy;
    nop

    .line 241
    return-void

    .line 238
    :catch_22
    move-exception v0

    .line 239
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 232
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_28
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist registerPublisherStatusListener(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 420
    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 421
    const-string v0, "callback must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 422
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 425
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 426
    .local v0, "callbackHash":I
    sget-object v1, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 428
    :try_start_17
    new-instance v2, Landroid/net/wifi/usd/UsdManager$3;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/usd/UsdManager$3;-><init>(Landroid/net/wifi/usd/UsdManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 435
    .local v2, "listener":Landroid/net/wifi/IBooleanListener;
    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 436
    iget-object v3, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v3, v2}, Landroid/net/wifi/usd/IUsdManager;->registerPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_26} :catch_2b
    .catchall {:try_start_17 .. :try_end_26} :catchall_29

    .line 440
    .end local v2    # "listener":Landroid/net/wifi/IBooleanListener;
    nop

    .line 441
    :try_start_27
    monitor-exit v1

    .line 442
    return-void

    .line 441
    :catchall_29
    move-exception v2

    goto :goto_36

    .line 437
    :catch_2b
    move-exception v2

    .line 438
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 439
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackHash":I
    .end local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    throw v3

    .line 441
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackHash":I
    .restart local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    :goto_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_27 .. :try_end_37} :catchall_29

    throw v2

    .line 423
    .end local v0    # "callbackHash":I
    :cond_38
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist registerSubscriberStatusListener(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 7
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 355
    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "executor must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 356
    const-string v0, "callback must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 357
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 360
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 361
    .local v0, "callbackHash":I
    sget-object v1, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 363
    :try_start_17
    new-instance v2, Landroid/net/wifi/usd/UsdManager$2;

    invoke-direct {v2, p0, p1, p2}, Landroid/net/wifi/usd/UsdManager$2;-><init>(Landroid/net/wifi/usd/UsdManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 370
    .local v2, "listener":Landroid/net/wifi/IBooleanListener;
    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 371
    iget-object v3, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v3, v2}, Landroid/net/wifi/usd/IUsdManager;->registerSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_26} :catch_2b
    .catchall {:try_start_17 .. :try_end_26} :catchall_29

    .line 375
    .end local v2    # "listener":Landroid/net/wifi/IBooleanListener;
    nop

    .line 376
    :try_start_27
    monitor-exit v1

    .line 377
    return-void

    .line 376
    :catchall_29
    move-exception v2

    goto :goto_36

    .line 372
    :catch_2b
    move-exception v2

    .line 373
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 374
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackHash":I
    .end local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    throw v3

    .line 376
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackHash":I
    .restart local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    :goto_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_27 .. :try_end_37} :catchall_29

    throw v2

    .line 358
    .end local v0    # "callbackHash":I
    :cond_38
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist sendMessage(II[BLjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 8
    .param p1, "sessionId"    # I
    .param p2, "peerId"    # I
    .param p3, "message"    # [B
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II[B",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 88
    .local p5, "resultCallback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    new-instance v1, Landroid/net/wifi/usd/UsdManager$1;

    invoke-direct {v1, p0, p4, p5}, Landroid/net/wifi/usd/UsdManager$1;-><init>(Landroid/net/wifi/usd/UsdManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-interface {v0, p1, p2, p3, v1}, Landroid/net/wifi/usd/IUsdManager;->sendMessage(II[BLandroid/net/wifi/IBooleanListener;)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_c

    .line 97
    nop

    .line 98
    return-void

    .line 95
    :catch_c
    move-exception v0

    .line 96
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist subscribe(Landroid/net/wifi/usd/SubscribeConfig;Ljava/util/concurrent/Executor;Landroid/net/wifi/usd/SubscribeSessionCallback;)V
    .registers 6
    .param p1, "subscribeConfig"    # Landroid/net/wifi/usd/SubscribeConfig;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "subscribeSessionCallback"    # Landroid/net/wifi/usd/SubscribeSessionCallback;

    .line 326
    const-string v0, "subscribeConfig must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 327
    const-string v0, "executor must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 328
    const-string v0, "subscribeSessionCallback must not be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 330
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 334
    :try_start_15
    new-instance v0, Landroid/net/wifi/usd/UsdManager$SubscribeSessionCallbackProxy;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p3, v1}, Landroid/net/wifi/usd/UsdManager$SubscribeSessionCallbackProxy;-><init>(Landroid/net/wifi/usd/UsdManager;Ljava/util/concurrent/Executor;Landroid/net/wifi/usd/SubscribeSessionCallback;Landroid/net/wifi/usd/UsdManager-IA;)V

    .line 336
    .local v0, "subscribeSessionCallbackProxy":Landroid/net/wifi/usd/UsdManager$SubscribeSessionCallbackProxy;
    iget-object v1, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v1, p1, v0}, Landroid/net/wifi/usd/IUsdManager;->subscribe(Landroid/net/wifi/usd/SubscribeConfig;Landroid/net/wifi/usd/ISubscribeSessionCallback;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_20} :catch_22

    .line 339
    .end local v0    # "subscribeSessionCallbackProxy":Landroid/net/wifi/usd/UsdManager$SubscribeSessionCallbackProxy;
    nop

    .line 340
    return-void

    .line 337
    :catch_22
    move-exception v0

    .line 338
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 331
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_28
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist unregisterPublisherStatusListener(Ljava/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 451
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "callback must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 452
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 455
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 456
    .local v0, "callbackHash":I
    sget-object v1, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 457
    :try_start_12
    sget-object v2, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_23

    .line 458
    sget-object v2, Landroid/net/wifi/usd/UsdManager;->TAG:Ljava/lang/String;

    const-string v3, "Unknown callback"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_12 .. :try_end_22} :catchall_47

    return-void

    .line 462
    :cond_23
    :try_start_23
    iget-object v2, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    .line 463
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IBooleanListener;

    .line 462
    invoke-interface {v2, v3}, Landroid/net/wifi/usd/IUsdManager;->unregisterPublisherStatusListener(Landroid/net/wifi/IBooleanListener;)V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_30} :catch_3a
    .catchall {:try_start_23 .. :try_end_30} :catchall_38

    .line 467
    :try_start_30
    sget-object v2, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 468
    nop

    .line 469
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_47

    .line 470
    return-void

    .line 467
    :catchall_38
    move-exception v2

    goto :goto_40

    .line 464
    :catch_3a
    move-exception v2

    .line 465
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_3b
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackHash":I
    .end local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    throw v3
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_38

    .line 467
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackHash":I
    .restart local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    :goto_40
    :try_start_40
    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sPublisherAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 468
    nop

    .end local v0    # "callbackHash":I
    .end local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    throw v2

    .line 469
    .restart local v0    # "callbackHash":I
    .restart local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    :catchall_47
    move-exception v2

    monitor-exit v1
    :try_end_49
    .catchall {:try_start_40 .. :try_end_49} :catchall_47

    throw v2

    .line 453
    .end local v0    # "callbackHash":I
    :cond_4a
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist unregisterSubscriberStatusListener(Ljava/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 386
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    const-string v0, "callback must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 387
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 390
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    .line 391
    .local v0, "callbackHash":I
    sget-object v1, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    monitor-enter v1

    .line 392
    :try_start_12
    sget-object v2, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_23

    .line 393
    sget-object v2, Landroid/net/wifi/usd/UsdManager;->TAG:Ljava/lang/String;

    const-string v3, "Unknown callback"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_12 .. :try_end_22} :catchall_47

    return-void

    .line 397
    :cond_23
    :try_start_23
    iget-object v2, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    .line 398
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IBooleanListener;

    .line 397
    invoke-interface {v2, v3}, Landroid/net/wifi/usd/IUsdManager;->unregisterSubscriberStatusListener(Landroid/net/wifi/IBooleanListener;)V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_30} :catch_3a
    .catchall {:try_start_23 .. :try_end_30} :catchall_38

    .line 402
    :try_start_30
    sget-object v2, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 403
    nop

    .line 404
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_47

    .line 405
    return-void

    .line 402
    :catchall_38
    move-exception v2

    goto :goto_40

    .line 399
    :catch_3a
    move-exception v2

    .line 400
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_3b
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local v0    # "callbackHash":I
    .end local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    throw v3
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_38

    .line 402
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local v0    # "callbackHash":I
    .restart local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    :goto_40
    :try_start_40
    sget-object v3, Landroid/net/wifi/usd/UsdManager;->sSubscriberAvailabilityListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 403
    nop

    .end local v0    # "callbackHash":I
    .end local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    throw v2

    .line 404
    .restart local v0    # "callbackHash":I
    .restart local p0    # "this":Landroid/net/wifi/usd/UsdManager;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Boolean;>;"
    :catchall_47
    move-exception v2

    monitor-exit v1
    :try_end_49
    .catchall {:try_start_40 .. :try_end_49} :catchall_47

    throw v2

    .line 388
    .end local v0    # "callbackHash":I
    :cond_4a
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist updatePublish(I[B)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "serviceSpecificInfo"    # [B

    .line 121
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/usd/UsdManager;->mService:Landroid/net/wifi/usd/IUsdManager;

    invoke-interface {v0, p1, p2}, Landroid/net/wifi/usd/IUsdManager;->updatePublish(I[B)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 124
    nop

    .line 125
    return-void

    .line 122
    :catch_7
    move-exception v0

    .line 123
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
