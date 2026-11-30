.class public Lcom/android/ranging/uwb/backend/internal/RangingController;
.super Lcom/android/ranging/uwb/backend/internal/RangingDevice;
.source "RangingController.java"


# instance fields
.field private final mActivePeers:Ljava/util/Set;

.field private mRangingSessionCallback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;


# direct methods
.method public static synthetic $r8$lambda$M3FWnEXxx1tA236FrTvuTJWQPPw(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V
    .registers 2

    .line 192
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p1

    .line 191
    invoke-interface {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onPeerConnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V

    return-void
.end method

.method public static synthetic $r8$lambda$enSYqsCcjwfYAtEaqODAuG2b140(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V
    .registers 3

    .line 200
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p1

    const/4 v0, 0x3

    .line 199
    invoke-interface {p0, p1, v0}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onPeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$vxtXD1HmESJF1N3KQHICJSYafdA(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V
    .registers 3

    .line 327
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p1

    const/4 v0, 0x1

    .line 326
    invoke-interface {p0, p1, v0}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onPeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;I)V

    return-void
.end method

.method constructor <init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V
    .registers 5

    .line 61
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;-><init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V

    .line 54
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    return-void
.end method

.method private declared-synchronized addControleeAdapter([Lcom/android/ranging/uwb/backend/internal/UwbAddress;[I[B)Z
    .registers 11

    monitor-enter p0

    .line 284
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    .line 286
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v1

    iget-object v6, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    const/4 v2, 0x0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .line 285
    invoke-static/range {v1 .. v6}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createControleeParams(II[Lcom/android/ranging/uwb/backend/internal/UwbAddress;[I[BLcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;

    move-result-object p1

    .line 292
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    .line 284
    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->addControlee(Landroid/os/PersistableBundle;)Z

    move-result p1
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1b

    monitor-exit p0

    return p1

    :catchall_1b
    move-exception v0

    move-object p1, v0

    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1b

    throw p1
.end method

.method private declared-synchronized removeControleeAdapter([Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Z
    .registers 9

    monitor-enter p0

    .line 351
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    .line 353
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v1

    iget-object v6, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    .line 352
    invoke-static/range {v1 .. v6}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createControleeParams(II[Lcom/android/ranging/uwb/backend/internal/UwbAddress;[I[BLcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;

    move-result-object p1

    .line 359
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraControleeParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    .line 351
    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->removeControlee(Landroid/os/PersistableBundle;)Z

    move-result p1
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1b

    monitor-exit p0

    return p1

    :catchall_1b
    move-exception v0

    move-object p1, v0

    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1b

    throw p1
.end method


# virtual methods
.method public declared-synchronized addControlee(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)I
    .registers 7

    monitor-enter p0

    .line 163
    :try_start_1
    const-string v0, "UwbBackend"

    const-string v1, "Add UWB peer: %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v0
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_47

    const/4 v1, 0x2

    if-nez v0, :cond_19

    .line 165
    monitor-exit p0

    return v1

    .line 167
    :cond_19
    :try_start_19
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v0

    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->isUnicast(I)Z

    move-result v0
    :try_end_23
    .catchall {:try_start_19 .. :try_end_23} :catchall_47

    if-eqz v0, :cond_27

    .line 168
    monitor-exit p0

    return v1

    .line 170
    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2d
    .catchall {:try_start_27 .. :try_end_2d} :catchall_47

    const/4 v1, 0x0

    if-eqz v0, :cond_32

    .line 171
    monitor-exit p0

    return v1

    .line 175
    :cond_32
    :try_start_32
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    .line 174
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x5

    if-ne v0, v3, :cond_49

    .line 176
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSubSessionId()I

    move-result v0

    filled-new-array {v0}, [I

    move-result-object v0

    goto :goto_4a

    :catchall_47
    move-exception p1

    goto :goto_80

    :cond_49
    move-object v0, v2

    .line 179
    :goto_4a
    iget-object v4, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    .line 178
    invoke-virtual {v4}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v4

    if-ne v4, v3, :cond_58

    .line 180
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSubSessionKeyInfo()[B

    move-result-object v2

    .line 182
    :cond_58
    filled-new-array {p1}, [Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v3

    .line 183
    invoke-direct {p0, v3, v0, v2}, Lcom/android/ranging/uwb/backend/internal/RangingController;->addControleeAdapter([Lcom/android/ranging/uwb/backend/internal/UwbAddress;[I[B)Z

    move-result v0

    .line 186
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mRangingSessionCallback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    if-eqz v0, :cond_74

    if-eqz v2, :cond_6e

    .line 189
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda0;

    invoke-direct {v0, v2, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda0;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    invoke-virtual {p0, v0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    .line 194
    :cond_6e
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7e

    :cond_74
    if-eqz v2, :cond_7e

    .line 197
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda1;

    invoke-direct {v0, v2, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda1;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    invoke-virtual {p0, v0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V
    :try_end_7e
    .catchall {:try_start_32 .. :try_end_7e} :catchall_47

    .line 205
    :cond_7e
    :goto_7e
    monitor-exit p0

    return v1

    :goto_80
    :try_start_80
    monitor-exit p0
    :try_end_81
    .catchall {:try_start_80 .. :try_end_81} :catchall_47

    throw p1
.end method

.method public getBestAvailableComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;
    .registers 3

    .line 101
    sget-object p0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_BPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 103
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 102
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 104
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    const/16 v1, 0x9

    invoke-direct {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;-><init>(II)V

    .line 105
    const-string p0, "set complexChannel to %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "UwbBackend"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;
    .registers 4

    .line 78
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isForTesting()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 79
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    sget v1, Lcom/android/ranging/uwb/backend/internal/Utils;->channelForTesting:I

    sget v2, Lcom/android/ranging/uwb/backend/internal/Utils;->preambleIndexForTesting:I

    invoke-direct {v0, v1, v2}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;-><init>(II)V

    iput-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    .line 82
    :cond_15
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    if-nez v0, :cond_1f

    .line 83
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingController;->getBestAvailableComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object v0

    iput-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    .line 85
    :cond_1f
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    return-object p0
.end method

.method protected getOpenSessionParams()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 4

    .line 66
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    const/4 v2, 0x1

    .line 67
    invoke-static {v2, v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createOpenSessionParams(ILcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/RangingParameters;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized handlePeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
    .registers 3

    monitor-enter p0

    .line 364
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->getAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 365
    monitor-exit p0

    return-void

    :catchall_c
    move-exception p1

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw p1
.end method

.method protected hashSessionId(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)I
    .registers 2

    .line 111
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingController;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->calculateHashedSessionId(Lcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)I

    move-result p0

    return p0
.end method

.method protected isKnownPeer(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Z
    .registers 2

    .line 116
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public declared-synchronized removeControlee(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)I
    .registers 5

    monitor-enter p0

    .line 306
    :try_start_1
    const-string v0, "UwbBackend"

    const-string v1, "Remove UWB peer: %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_22

    .line 308
    const-string p1, "UwbBackend"

    const-string v0, "Attempt to remove controlee while session is not active."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_20

    .line 309
    monitor-exit p0

    return v1

    :catchall_20
    move-exception p1

    goto :goto_52

    .line 311
    :cond_22
    :try_start_22
    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController;->isKnownPeer(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 312
    const-string p1, "UwbBackend"

    const-string v0, "Attempt to remove non-existing controlee."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catchall {:try_start_22 .. :try_end_2f} :catchall_20

    .line 313
    monitor-exit p0

    return v1

    .line 317
    :cond_31
    :try_start_31
    filled-new-array {p1}, [Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/ranging/uwb/backend/internal/RangingController;->removeControleeAdapter([Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Z

    move-result v0
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_20

    if-nez v0, :cond_3e

    .line 319
    monitor-exit p0

    const/4 p0, 0x5

    return p0

    .line 322
    :cond_3e
    :try_start_3e
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mRangingSessionCallback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    if-eqz v0, :cond_4a

    .line 324
    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda2;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    invoke-virtual {p0, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->runOnBackendCallbackThread(Ljava/lang/Runnable;)V

    .line 330
    :cond_4a
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_4f
    .catchall {:try_start_3e .. :try_end_4f} :catchall_20

    .line 331
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :goto_52
    :try_start_52
    monitor-exit p0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_20

    throw p1
.end method

.method public declared-synchronized setBlockStriding(I)I
    .registers 3

    monitor-enter p0

    .line 375
    :try_start_1
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v0

    if-nez v0, :cond_13

    .line 376
    const-string p1, "UwbBackend"

    const-string v0, "Attempt to set block striding while session is not active."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_11

    .line 377
    monitor-exit p0

    const/4 p0, 0x2

    return p0

    :catchall_11
    move-exception p1

    goto :goto_2e

    .line 382
    :cond_13
    :try_start_13
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createReconfigureParamsBlockStriding(I)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p1

    .line 384
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    .line 381
    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->reconfigureRanging(Landroid/os/PersistableBundle;)Z

    move-result p1

    if-nez p1, :cond_2b

    .line 387
    const-string p1, "UwbBackend"

    const-string v0, "Reconfiguring ranging interval failed"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catchall {:try_start_13 .. :try_end_28} :catchall_11

    .line 388
    monitor-exit p0

    const/4 p0, 0x6

    return p0

    .line 390
    :cond_2b
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :goto_2e
    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_11

    throw p1
.end method

.method public setComplexChannel(Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)V
    .registers 2

    .line 90
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    return-void
.end method

.method public declared-synchronized startRanging(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)I
    .registers 5

    monitor-enter p0

    .line 121
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    const/4 v1, 0x2

    if-nez v0, :cond_16

    .line 123
    const-string p1, "UwbBackend"

    const-string v0, "Need to call getComplexChannel() first"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 124
    monitor-exit p0

    return v1

    :catchall_14
    move-exception p1

    goto :goto_63

    .line 127
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v0

    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->isUnicast(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    .line 128
    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_4a

    .line 129
    const-string p1, "UwbBackend"

    const-string v0, "Config ID %d doesn\'t support one-to-many"

    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    .line 133
    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 131
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catchall {:try_start_16 .. :try_end_48} :catchall_14

    .line 134
    monitor-exit p0

    return v1

    .line 137
    :cond_4a
    :try_start_4a
    invoke-super {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->startRanging(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)I

    move-result v0

    .line 138
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_61

    .line 139
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 140
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mRangingSessionCallback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;
    :try_end_61
    .catchall {:try_start_4a .. :try_end_61} :catchall_14

    .line 142
    :cond_61
    monitor-exit p0

    return v0

    :goto_63
    :try_start_63
    monitor-exit p0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_14

    throw p1
.end method

.method public declared-synchronized stopRanging()I
    .registers 3

    monitor-enter p0

    .line 147
    :try_start_1
    invoke-super {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->stopRanging()I

    move-result v0

    .line 148
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mActivePeers:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    const/4 v1, 0x0

    .line 149
    iput-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingController;->mRangingSessionCallback:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 150
    monitor-exit p0

    return v0

    :catchall_f
    move-exception v0

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw v0
.end method
