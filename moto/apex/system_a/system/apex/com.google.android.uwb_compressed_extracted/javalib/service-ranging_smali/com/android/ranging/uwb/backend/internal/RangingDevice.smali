.class public abstract Lcom/android/ranging/uwb/backend/internal/RangingDevice;
.super Ljava/lang/Object;
.source "RangingDevice.java"


# instance fields
.field private final mBackendCallbackExecutor:Ljava/util/concurrent/ExecutorService;

.field protected mChipId:Ljava/lang/String;

.field protected mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

.field private mForTesting:Ljava/lang/Boolean;

.field private final mIsHwTurnOffEnabled:Z

.field private mIsRanging:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mLastNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

.field private mLocalAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

.field private final mMultiChipMap:Ljava/util/HashMap;

.field protected final mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

.field protected mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

.field protected mRangingReportedAllowed:Z

.field protected mRangingSession:Landroid/uwb/RangingSession;

.field protected final mSystemCallbackExecutor:Ljava/util/concurrent/Executor;

.field protected final mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

.field protected final mUwbManager:Landroid/uwb/UwbManager;


# direct methods
.method public static synthetic $r8$lambda$235XtB2J5EH3-jERvfcj8ZIi6HY(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->lambda$removeControlee$6(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JhwppwyllNbJfFTcKUsQngdnFXo(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->lambda$startRanging$0(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PM6V9Dto7jC_Pj5Woh59h0S7j1g(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->lambda$stopRanging$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$SQ7aTiEHTzx6bgY81YV3sDMZxIQ(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->lambda$startRanging$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$SUEjBLSB6-uqVjHEhfrTprp8niA(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->lambda$stopRanging$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$T7A3Qtzw8_mSOxMN98KvNHGoE9Y(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->lambda$addControlee$5(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e3JU5rDN4NnZ4uLIGzELBHHTIAo(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->lambda$reconfigureRanging$4(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmIsRanging(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mIsRanging:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetUwbDevice(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)Lcom/android/ranging/uwb/backend/internal/UwbDevice;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getUwbDevice()Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monRangingDataReceived(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->onRangingDataReceived(Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method

.method constructor <init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V
    .registers 7

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mIsRanging:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 91
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mForTesting:Ljava/lang/Boolean;

    .line 96
    iput-boolean v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingReportedAllowed:Z

    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mChipId:Ljava/lang/String;

    .line 111
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbManager:Landroid/uwb/UwbManager;

    .line 112
    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mSystemCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 113
    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    const/16 v0, 0xc1c

    .line 114
    invoke-virtual {p3, v0}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->setOperationTimeoutMillis(I)V

    .line 115
    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mBackendCallbackExecutor:Ljava/util/concurrent/ExecutorService;

    .line 116
    iput-object p4, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    .line 117
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mMultiChipMap:Ljava/util/HashMap;

    .line 118
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->initializeUwbAddress()V

    .line 119
    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;

    invoke-direct {p2}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;-><init>()V

    invoke-virtual {p2}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig$Builder;->build()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object p2

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLastNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    .line 120
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x23

    if-ge p2, p3, :cond_41

    .line 121
    iput-boolean v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mIsHwTurnOffEnabled:Z

    return-void

    .line 123
    :cond_41
    invoke-virtual {p1}, Landroid/uwb/UwbManager;->isUwbHwIdleTurnOffEnabled()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mIsHwTurnOffEnabled:Z

    return-void
.end method

.method static calculateHashedSessionId(Lcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)I
    .registers 3

    .line 185
    invoke-static {}, Lcom/android/x/ranging/com/google/common/hash/Hashing;->sha256()Lcom/android/x/ranging/com/google/common/hash/HashFunction;

    move-result-object v0

    .line 186
    invoke-interface {v0}, Lcom/android/x/ranging/com/google/common/hash/HashFunction;->newHasher()Lcom/android/x/ranging/com/google/common/hash/Hasher;

    move-result-object v0

    .line 187
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/x/ranging/com/google/common/hash/Hasher;->putBytes([B)Lcom/android/x/ranging/com/google/common/hash/Hasher;

    move-result-object p0

    .line 188
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->encode()I

    move-result p1

    invoke-interface {p0, p1}, Lcom/android/x/ranging/com/google/common/hash/Hasher;->putInt(I)Lcom/android/x/ranging/com/google/common/hash/Hasher;

    move-result-object p0

    .line 189
    invoke-interface {p0}, Lcom/android/x/ranging/com/google/common/hash/Hasher;->hash()Lcom/android/x/ranging/com/google/common/hash/HashCode;

    move-result-object p0

    .line 190
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/hash/HashCode;->asInt()I

    move-result p0

    return p0
.end method

.method private getRandomizedLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 1

    .line 178
    invoke-static {}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->getRandomizedShortAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method private getUwbDevice()Lcom/android/ranging/uwb/backend/internal/UwbDevice;
    .registers 1

    .line 289
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object p0

    return-object p0
.end method

.method private initializeUwbAddress()V
    .registers 5

    .line 295
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbManager:Landroid/uwb/UwbManager;

    invoke-virtual {v0}, Landroid/uwb/UwbManager;->getChipInfos()Ljava/util/List;

    move-result-object v0

    .line 296
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PersistableBundle;

    .line 297
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mMultiChipMap:Ljava/util/HashMap;

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/x/ranging/com/google/uwb/support/multichip/ChipInfoParams;->getChipId()Ljava/lang/String;

    move-result-object v1

    .line 298
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getRandomizedLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v3

    .line 297
    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_28
    return-void
.end method

.method private synthetic lambda$addControlee$5(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 594
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    invoke-virtual {p0, p1}, Landroid/uwb/RangingSession;->addControlee(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic lambda$reconfigureRanging$4(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 581
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    invoke-virtual {p0, p1}, Landroid/uwb/RangingSession;->reconfigure(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic lambda$removeControlee$6(Landroid/os/PersistableBundle;)V
    .registers 2

    .line 607
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    invoke-virtual {p0, p1}, Landroid/uwb/RangingSession;->removeControlee(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic lambda$startRanging$0(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 5

    .line 513
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mChipId:Ljava/lang/String;

    .line 520
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbManager:Landroid/uwb/UwbManager;

    if-eqz v0, :cond_16

    .line 515
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mSystemCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 517
    invoke-virtual {p0, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->convertCallback(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)Landroid/uwb/RangingSession$Callback;

    move-result-object p2

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mChipId:Ljava/lang/String;

    .line 514
    invoke-virtual {v1, p1, v0, p2, p0}, Landroid/uwb/UwbManager;->openRangingSession(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Ljava/lang/String;)Landroid/os/CancellationSignal;

    return-void

    .line 521
    :cond_16
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mSystemCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 523
    invoke-virtual {p0, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->convertCallback(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)Landroid/uwb/RangingSession$Callback;

    move-result-object p0

    .line 520
    invoke-virtual {v1, p1, v0, p0}, Landroid/uwb/UwbManager;->openRangingSession(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;)Landroid/os/CancellationSignal;

    return-void
.end method

.method private synthetic lambda$startRanging$1()V
    .registers 2

    .line 536
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    invoke-virtual {p0, v0}, Landroid/uwb/RangingSession;->start(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic lambda$stopRanging$2()V
    .registers 2

    .line 554
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/uwb/RangingSession;

    invoke-virtual {p0}, Landroid/uwb/RangingSession;->stop()V

    return-void
.end method

.method private synthetic lambda$stopRanging$3()V
    .registers 2

    .line 561
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroid/uwb/RangingSession;

    invoke-virtual {p0}, Landroid/uwb/RangingSession;->close()V

    return-void
.end method

.method private declared-synchronized onRangingDataReceived(Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 6

    monitor-enter p0

    .line 241
    :try_start_1
    invoke-virtual {p1}, Landroid/uwb/RangingReport;->getMeasurements()Ljava/util/List;

    move-result-object p1

    .line 242
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/uwb/RangingMeasurement;

    .line 243
    invoke-virtual {v0}, Landroid/uwb/RangingMeasurement;->getRemoteDeviceAddress()Landroid/uwb/UwbAddress;

    move-result-object v1

    invoke-virtual {v1}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v1

    .line 244
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->isReversedByteOrderFiraParams()Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 245
    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/Conversions;->getReverseBytes([B)[B

    move-result-object v1

    goto :goto_2c

    :catchall_2a
    move-exception p1

    goto :goto_80

    .line 249
    :cond_2c
    :goto_2c
    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->fromBytes([B)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v1

    .line 250
    invoke-virtual {p0, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isKnownPeer(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Z

    move-result v2

    if-nez v2, :cond_4c

    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->isDlTdoaMeasurement(Landroid/uwb/RangingMeasurement;)Z

    move-result v2

    if-nez v2, :cond_4c

    .line 251
    const-string v0, "UwbBackend"

    const-string v2, "Received ranging data from unknown peer %s."

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 252
    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 251
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 256
    :cond_4c
    invoke-virtual {v0}, Landroid/uwb/RangingMeasurement;->getStatus()I

    .line 261
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->isDlTdoaMeasurement(Landroid/uwb/RangingMeasurement;)Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 263
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->convertToPosition(Landroid/uwb/RangingMeasurement;)Lcom/android/ranging/uwb/backend/internal/RangingPosition;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingPosition;->getDlTdoaMeasurement()Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 265
    invoke-virtual {v1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object v1

    .line 266
    invoke-interface {p2, v1, v0}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onDlTdoaRangingResult(Lcom/android/ranging/uwb/backend/internal/UwbDevice;Lcom/android/ranging/uwb/backend/internal/DlTdoaMeasurement;)V

    goto :goto_9

    .line 269
    :cond_6b
    invoke-static {v0}, Lcom/android/ranging/uwb/backend/internal/Conversions;->convertToPosition(Landroid/uwb/RangingMeasurement;)Lcom/android/ranging/uwb/backend/internal/RangingPosition;

    move-result-object v0

    if-nez v0, :cond_72

    goto :goto_9

    .line 273
    :cond_72
    invoke-virtual {v1}, Lcom/android/ranging/uwb/backend/internal/UwbAddress;->toBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/android/ranging/uwb/backend/internal/UwbDevice;->createForAddress([B)Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    move-result-object v1

    .line 274
    invoke-interface {p2, v1, v0}, Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;->onRangingResult(Lcom/android/ranging/uwb/backend/internal/UwbDevice;Lcom/android/ranging/uwb/backend/internal/RangingPosition;)V
    :try_end_7d
    .catchall {:try_start_1 .. :try_end_7d} :catchall_2a

    goto :goto_9

    .line 277
    :cond_7e
    monitor-exit p0

    return-void

    :goto_80
    :try_start_80
    monitor-exit p0
    :try_end_81
    .catchall {:try_start_80 .. :try_end_81} :catchall_2a

    throw p1
.end method


# virtual methods
.method protected declared-synchronized addControlee(Landroid/os/PersistableBundle;)Z
    .registers 4

    monitor-enter p0

    .line 592
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda6;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V

    const-string p1, "Add controlee"

    .line 593
    invoke-virtual {v0, v1, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    .line 595
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz p1, :cond_24

    if-eqz v0, :cond_24

    .line 596
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_22

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :catchall_22
    move-exception p1

    goto :goto_27

    :cond_24
    const/4 p1, 0x0

    :goto_25
    monitor-exit p0

    return p1

    :goto_27
    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_22

    throw p1
.end method

.method protected convertCallback(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)Landroid/uwb/RangingSession$Callback;
    .registers 3

    .line 306
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

    invoke-direct {v0, p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-object v0
.end method

.method public getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 2

    .line 146
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isLocalAddressSet()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 147
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLocalAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    return-object p0

    .line 153
    :cond_9
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbManager:Landroid/uwb/UwbManager;

    invoke-virtual {v0}, Landroid/uwb/UwbManager;->getDefaultChipId()Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {p0, v0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress(Ljava/lang/String;)Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p0

    return-object p0
.end method

.method public getLocalAddress(Ljava/lang/String;)Lcom/android/ranging/uwb/backend/internal/UwbAddress;
    .registers 4

    .line 159
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mMultiChipMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_11

    .line 160
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mMultiChipMap:Ljava/util/HashMap;

    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getRandomizedLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    :cond_11
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mMultiChipMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLocalAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    return-object p1
.end method

.method protected abstract getOpenSessionParams()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;
.end method

.method protected declared-synchronized handlePeerDisconnected(Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
    .registers 2

    monitor-enter p0

    .line 618
    monitor-exit p0

    return-void
.end method

.method protected abstract hashSessionId(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)I
.end method

.method public isAlive()Z
    .registers 1

    .line 218
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isForTesting()Ljava/lang/Boolean;
    .registers 1

    .line 137
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mForTesting:Ljava/lang/Boolean;

    return-object p0
.end method

.method public isHwTurnOffEnabled()Z
    .registers 1

    .line 128
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mIsHwTurnOffEnabled:Z

    return p0
.end method

.method protected isKnownPeer(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)Z
    .registers 3

    .line 230
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isLocalAddressSet()Z
    .registers 1

    .line 168
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLocalAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method protected printStartRangingParameters(Landroid/os/PersistableBundle;)V
    .registers 3

    .line 489
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Opens UWB session with bundle parameters: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UwbBackend"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public declared-synchronized reconfigureRangeDataNtfConfig(Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;)I
    .registers 4

    monitor-enter p0

    .line 628
    :try_start_1
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v0

    if-nez v0, :cond_13

    .line 629
    const-string p1, "UwbBackend"

    const-string v0, "Attempt to set range data notification while session is not active."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_11

    .line 630
    monitor-exit p0

    const/4 p0, 0x2

    return p0

    :catchall_11
    move-exception p1

    goto :goto_3a

    .line 633
    :cond_13
    :try_start_13
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLastNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    invoke-virtual {v0, p1}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_19
    .catchall {:try_start_13 .. :try_end_19} :catchall_11

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    .line 634
    monitor-exit p0

    return v1

    .line 639
    :cond_1e
    :try_start_1e
    invoke-static {p1}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createReconfigureParamsRangeDataNtf(Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object v0

    .line 640
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraRangingReconfigureParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 638
    invoke-virtual {p0, v0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->reconfigureRanging(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-nez v0, :cond_36

    .line 643
    const-string p1, "UwbBackend"

    const-string v0, "Reconfiguring range data notification config failed."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_33
    .catchall {:try_start_1e .. :try_end_33} :catchall_11

    .line 644
    monitor-exit p0

    const/4 p0, 0x6

    return p0

    .line 646
    :cond_36
    :try_start_36
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLastNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;
    :try_end_38
    .catchall {:try_start_36 .. :try_end_38} :catchall_11

    .line 647
    monitor-exit p0

    return v1

    :goto_3a
    :try_start_3a
    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_11

    throw p1
.end method

.method protected declared-synchronized reconfigureRanging(Landroid/os/PersistableBundle;)Z
    .registers 4

    monitor-enter p0

    .line 579
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda0;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V

    const-string p1, "Reconfigure Ranging"

    .line 580
    invoke-virtual {v0, v1, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    .line 582
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz p1, :cond_24

    if-eqz v0, :cond_24

    .line 583
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_22

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :catchall_22
    move-exception p1

    goto :goto_27

    :cond_24
    const/4 p1, 0x0

    :goto_25
    monitor-exit p0

    return p1

    :goto_27
    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_22

    throw p1
.end method

.method protected declared-synchronized removeControlee(Landroid/os/PersistableBundle;)Z
    .registers 4

    monitor-enter p0

    .line 605
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda5;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V

    const-string p1, "Remove controlee"

    .line 606
    invoke-virtual {v0, v1, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    .line 608
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz p1, :cond_24

    if-eqz v0, :cond_24

    .line 609
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_22

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :catchall_22
    move-exception p1

    goto :goto_27

    :cond_24
    const/4 p1, 0x0

    :goto_25
    monitor-exit p0

    return p1

    :goto_27
    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_22

    throw p1
.end method

.method protected runOnBackendCallbackThread(Ljava/lang/Runnable;)V
    .registers 3

    .line 284
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mBackendCallbackExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mBackendCallbackExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setLocalAddress(Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V
    .registers 2

    .line 173
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLocalAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    return-void
.end method

.method public declared-synchronized setRangingParameters(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)V
    .registers 16

    monitor-enter p0

    .line 195
    :try_start_1
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionId()I

    move-result v0

    if-nez v0, :cond_42

    .line 196
    invoke-virtual {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->hashSessionId(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)I

    move-result v3

    .line 197
    new-instance v1, Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    .line 199
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbConfigId()I

    move-result v2

    .line 201
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSubSessionId()I

    move-result v4

    .line 202
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSessionKeyInfo()[B

    move-result-object v5

    .line 203
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSubSessionKeyInfo()[B

    move-result-object v6

    .line 204
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getComplexChannel()Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    move-result-object v7

    .line 205
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getPeerAddresses()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object v8

    .line 206
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getRangingUpdateRate()I

    move-result v9

    .line 207
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object v10

    .line 208
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getSlotDuration()I

    move-result v11

    .line 209
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->isAoaDisabled()Z

    move-result v12

    .line 210
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeLimitsConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;

    move-result-object v13

    invoke-direct/range {v1 .. v13}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;-><init>(III[B[BLcom/android/ranging/uwb/backend/internal/UwbComplexChannel;Ljava/util/List;ILcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;IZLcom/android/ranging/uwb/backend/internal/UwbRangeLimitsConfig;)V

    iput-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    goto :goto_44

    :catchall_3f
    move-exception v0

    move-object p1, v0

    goto :goto_46

    .line 212
    :cond_42
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;
    :try_end_44
    .catchall {:try_start_1 .. :try_end_44} :catchall_3f

    .line 214
    :goto_44
    monitor-exit p0

    return-void

    :goto_46
    :try_start_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_3f

    throw p1
.end method

.method public declared-synchronized startRanging(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)I
    .registers 5

    monitor-enter p0

    .line 498
    :try_start_1
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6a

    if-eqz v0, :cond_a

    .line 499
    monitor-exit p0

    const/4 p0, 0x3

    return p0

    .line 502
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_6a

    if-nez v0, :cond_13

    .line 503
    monitor-exit p0

    const/4 p0, 0x2

    return p0

    .line 506
    :cond_13
    :try_start_13
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLastNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    .line 507
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getOpenSessionParams()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    .line 508
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->printStartRangingParameters(Landroid/os/PersistableBundle;)V

    .line 510
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda1;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    const-string p1, "Open session"

    .line 511
    invoke-virtual {v1, v2, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    .line 528
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    const/4 v1, 0x0

    if-eqz p1, :cond_6e

    if-eqz v0, :cond_6e

    .line 529
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_47

    goto :goto_6e

    .line 534
    :cond_47
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda2;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V

    const-string v2, "Start ranging"

    .line 535
    invoke-virtual {p1, v0, v2}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    .line 538
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz p1, :cond_6c

    if-eqz v0, :cond_6c

    .line 539
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_6c

    const/4 p1, 0x1

    .line 540
    iput-boolean p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingReportedAllowed:Z
    :try_end_69
    .catchall {:try_start_13 .. :try_end_69} :catchall_6a

    goto :goto_6c

    :catchall_6a
    move-exception p1

    goto :goto_70

    .line 542
    :cond_6c
    :goto_6c
    monitor-exit p0

    return v1

    .line 531
    :cond_6e
    :goto_6e
    monitor-exit p0

    return v1

    :goto_70
    :try_start_70
    monitor-exit p0
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_6a

    throw p1
.end method

.method public declared-synchronized stopRanging()I
    .registers 5

    monitor-enter p0

    .line 547
    :try_start_1
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v0

    if-nez v0, :cond_13

    .line 548
    const-string v0, "UwbBackend"

    const-string v1, "UWB stopRanging called without an active session."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_11

    .line 549
    monitor-exit p0

    const/4 p0, 0x2

    return p0

    :catchall_11
    move-exception v0

    goto :goto_5c

    :cond_13
    const/4 v0, 0x0

    .line 551
    :try_start_14
    iput-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingReportedAllowed:Z

    .line 552
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mIsRanging:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 553
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda3;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V

    const-string v3, "Stop Ranging"

    invoke-virtual {v1, v2, v3}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    goto :goto_32

    .line 556
    :cond_2b
    const-string v1, "UwbBackend"

    const-string v2, "UWB stopRanging called but isRanging is false."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    :goto_32
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda4;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;)V

    const-string v3, "Close Session"

    .line 560
    invoke-virtual {v1, v2, v3}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    .line 563
    iput-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLocalAddress:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    .line 564
    iput-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    .line 565
    iget-object v2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v2}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    if-eqz v1, :cond_59

    if-eqz v2, :cond_59

    .line 566
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_54
    .catchall {:try_start_14 .. :try_end_54} :catchall_11

    if-nez v1, :cond_57

    goto :goto_59

    .line 569
    :cond_57
    monitor-exit p0

    return v0

    .line 567
    :cond_59
    :goto_59
    monitor-exit p0

    const/4 p0, 0x5

    return p0

    :goto_5c
    :try_start_5c
    monitor-exit p0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_11

    throw v0
.end method
