.class public final Landroid/os/ProfilingManager;
.super Ljava/lang/Object;
.source "ProfilingManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;,
        Landroid/os/ProfilingManager$ProfilingType;
    }
.end annotation


# static fields
.field private static final blacklist DEBUG:Z = false

.field public static final blacklist KEY_BUFFER_FILL_POLICY:Ljava/lang/String; = "KEY_BUFFER_FILL_POLICY"

.field public static final blacklist KEY_DURATION_MS:Ljava/lang/String; = "KEY_DURATION_MS"

.field public static final blacklist KEY_FREQUENCY_HZ:Ljava/lang/String; = "KEY_FREQUENCY_HZ"

.field public static final blacklist KEY_SAMPLING_INTERVAL_BYTES:Ljava/lang/String; = "KEY_SAMPLING_INTERVAL_BYTES"

.field public static final blacklist KEY_SIZE_KB:Ljava/lang/String; = "KEY_SIZE_KB"

.field public static final blacklist KEY_TRACK_JAVA_ALLOCATIONS:Ljava/lang/String; = "KEY_TRACK_JAVA_ALLOCATIONS"

.field public static final whitelist PROFILING_TYPE_HEAP_PROFILE:I = 0x2

.field public static final whitelist PROFILING_TYPE_JAVA_HEAP_DUMP:I = 0x1

.field public static final whitelist PROFILING_TYPE_STACK_SAMPLING:I = 0x3

.field public static final whitelist PROFILING_TYPE_SYSTEM_TRACE:I = 0x4

.field private static final blacklist TAG:Ljava/lang/String;

.field public static final blacklist VALUE_BUFFER_FILL_POLICY_DISCARD:I = 0x1

.field public static final blacklist VALUE_BUFFER_FILL_POLICY_RING_BUFFER:I = 0x2


# instance fields
.field public final blacklist mCallbacks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mLock:Ljava/lang/Object;

.field public blacklist mProfilingService:Landroid/os/IProfilingService;


# direct methods
.method public static synthetic blacklist $r8$lambda$pBKPoNznrCqOVDGCuJtfgD762VI(Landroid/os/ProfilingManager;Landroid/os/IProfilingService;Ljava/util/UUID;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/os/ProfilingManager;->lambda$requestProfiling$2(Landroid/os/IProfilingService;Ljava/util/UUID;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Landroid/os/ProfilingManager;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/os/ProfilingManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 45
    const-class v0, Landroid/os/ProfilingManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/os/ProfilingManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/os/ProfilingManager;->mLock:Ljava/lang/Object;

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    .line 144
    iput-object p1, p0, Landroid/os/ProfilingManager;->mContext:Landroid/content/Context;

    .line 145
    return-void
.end method

.method static synthetic blacklist lambda$registerForAllProfilingResults$4(Ljava/util/function/Consumer;)V
    .registers 5
    .param p0, "listener"    # Ljava/util/function/Consumer;

    .line 293
    new-instance v0, Landroid/os/ProfilingResult;

    const/4 v1, 0x0

    const-string v2, "Binder exception processing request"

    const/16 v3, 0x8

    invoke-direct {v0, v3, v1, v1, v2}, Landroid/os/ProfilingResult;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic blacklist lambda$requestProfiling$0(Ljava/util/function/Consumer;Ljava/lang/String;)V
    .registers 6
    .param p0, "listener"    # Ljava/util/function/Consumer;
    .param p1, "tag"    # Ljava/lang/String;

    .line 225
    new-instance v0, Landroid/os/ProfilingResult;

    const/4 v1, 0x0

    const-string v2, "ProfilingService is not available"

    const/16 v3, 0x8

    invoke-direct {v0, v3, v1, p1, v2}, Landroid/os/ProfilingResult;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic blacklist lambda$requestProfiling$1(Ljava/util/function/Consumer;Ljava/lang/String;)V
    .registers 6
    .param p0, "listener"    # Ljava/util/function/Consumer;
    .param p1, "tag"    # Ljava/lang/String;

    .line 234
    new-instance v0, Landroid/os/ProfilingResult;

    const/4 v1, 0x0

    const-string v2, "Failed to resolve package name"

    const/16 v3, 0x8

    invoke-direct {v0, v3, v1, p1, v2}, Landroid/os/ProfilingResult;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic blacklist lambda$requestProfiling$2(Landroid/os/IProfilingService;Ljava/util/UUID;)V
    .registers 8
    .param p1, "service"    # Landroid/os/IProfilingService;
    .param p2, "key"    # Ljava/util/UUID;

    .line 250
    iget-object v0, p0, Landroid/os/ProfilingManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 252
    :try_start_3
    invoke-virtual {p2}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v1

    .line 253
    invoke-virtual {p2}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v3

    .line 252
    invoke-interface {p1, v1, v2, v3, v4}, Landroid/os/IProfilingService;->requestCancel(JJ)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_e} :catch_11
    .catchall {:try_start_3 .. :try_end_e} :catchall_f

    .line 256
    goto :goto_12

    .line 257
    :catchall_f
    move-exception v1

    goto :goto_14

    .line 254
    :catch_11
    move-exception v1

    .line 257
    :goto_12
    :try_start_12
    monitor-exit v0

    .line 258
    return-void

    .line 257
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_f

    throw v1
.end method

.method static synthetic blacklist lambda$requestProfiling$3(Ljava/util/function/Consumer;Ljava/lang/String;)V
    .registers 6
    .param p0, "listener"    # Ljava/util/function/Consumer;
    .param p1, "tag"    # Ljava/lang/String;

    .line 263
    new-instance v0, Landroid/os/ProfilingResult;

    const/4 v1, 0x0

    const-string v2, "Binder exception processing request"

    const/16 v3, 0x8

    invoke-direct {v0, v3, v1, p1, v2}, Landroid/os/ProfilingResult;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public blacklist getOrCreateIProfilingServiceLocked(Z)Landroid/os/IProfilingService;
    .registers 5
    .param p1, "isGeneralListener"    # Z

    .line 365
    iget-object v0, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    if-eqz v0, :cond_7

    .line 366
    iget-object v0, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    return-object v0

    .line 369
    :cond_7
    nop

    .line 370
    invoke-static {}, Landroid/os/ProfilingFrameworkInitializer;->getProfilingServiceManager()Landroid/os/ProfilingServiceManager;

    move-result-object v0

    .line 371
    invoke-virtual {v0}, Landroid/os/ProfilingServiceManager;->getProfilingServiceRegisterer()Landroid/os/ProfilingServiceManager$ServiceRegisterer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/ProfilingServiceManager$ServiceRegisterer;->get()Landroid/os/IBinder;

    move-result-object v0

    .line 369
    invoke-static {v0}, Landroid/os/IProfilingService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IProfilingService;

    move-result-object v0

    iput-object v0, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    .line 372
    iget-object v0, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    if-nez v0, :cond_21

    .line 374
    iget-object v0, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    return-object v0

    .line 377
    :cond_21
    :try_start_21
    iget-object v0, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    new-instance v1, Landroid/os/ProfilingManager$1;

    invoke-direct {v1, p0}, Landroid/os/ProfilingManager$1;-><init>(Landroid/os/ProfilingManager;)V

    invoke-interface {v0, p1, v1}, Landroid/os/IProfilingService;->registerResultsCallback(ZLandroid/os/IProfilingResultCallback;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_2b} :catch_2f

    .line 557
    nop

    .line 558
    iget-object v0, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    return-object v0

    .line 553
    :catch_2f
    move-exception v0

    .line 555
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Unable to register profiling result callback. All Profiling requests will fail."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public whitelist registerForAllProfilingResults(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 8
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/os/ProfilingResult;",
            ">;)V"
        }
    .end annotation

    .line 285
    .local p2, "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;"
    iget-object v0, p0, Landroid/os/ProfilingManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 288
    :try_start_3
    iget-object v1, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    move v1, v2

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    .line 290
    .local v1, "shouldNotifyService":Z
    :goto_b
    invoke-virtual {p0, v2}, Landroid/os/ProfilingManager;->getOrCreateIProfilingServiceLocked(Z)Landroid/os/IProfilingService;

    move-result-object v2

    if-nez v2, :cond_1b

    .line 293
    new-instance v2, Landroid/os/ProfilingManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, p2}, Landroid/os/ProfilingManager$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Consumer;)V

    invoke-interface {p1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 296
    monitor-exit v0

    return-void

    .line 298
    :cond_1b
    iget-object v2, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    new-instance v3, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

    const/4 v4, 0x0

    invoke-direct {v3, p1, p2, v4}, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;-><init>(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;Ljava/util/UUID;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_38

    .line 300
    if-eqz v1, :cond_36

    .line 304
    :try_start_28
    iget-object v2, p0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    invoke-interface {v2}, Landroid/os/IProfilingService;->generalListenerAdded()V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2d} :catch_2e
    .catchall {:try_start_28 .. :try_end_2d} :catchall_38

    .line 310
    goto :goto_36

    .line 305
    :catch_2e
    move-exception v2

    .line 308
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_2f
    sget-object v3, Landroid/os/ProfilingManager;->TAG:Ljava/lang/String;

    const-string v4, "Exception notifying service of general callback, queued callbacks will not occur."

    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 312
    .end local v1    # "shouldNotifyService":Z
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_36
    :goto_36
    monitor-exit v0

    .line 313
    return-void

    .line 312
    :catchall_38
    move-exception v1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_38

    throw v1
.end method

.method public whitelist requestProfiling(ILandroid/os/Bundle;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 26
    .param p1, "profilingType"    # I
    .param p2, "parameters"    # Landroid/os/Bundle;
    .param p3, "tag"    # Ljava/lang/String;
    .param p4, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p5, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            "Ljava/lang/String;",
            "Landroid/os/CancellationSignal;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/os/ProfilingResult;",
            ">;)V"
        }
    .end annotation

    .line 209
    .local p6, "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;"
    move-object/from16 v1, p0

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move-object/from16 v14, p5

    move-object/from16 v15, p6

    iget-object v11, v1, Landroid/os/ProfilingManager;->mLock:Ljava/lang/Object;

    monitor-enter v11

    .line 211
    :try_start_d
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_11} :catch_96
    .catchall {:try_start_d .. :try_end_11} :catchall_90

    .line 213
    .local v0, "key":Ljava/util/UUID;
    if-eqz v14, :cond_26

    if-eqz v15, :cond_26

    .line 215
    :try_start_15
    iget-object v2, v1, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    new-instance v3, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

    invoke-direct {v3, v14, v15, v0}, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;-><init>(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;Ljava/util/UUID;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1f} :catch_96
    .catchall {:try_start_15 .. :try_end_1f} :catchall_20

    goto :goto_2e

    .line 268
    .end local v0    # "key":Ljava/util/UUID;
    :catchall_20
    move-exception v0

    move-object/from16 v17, v11

    move-object v3, v14

    goto/16 :goto_ad

    .line 216
    .restart local v0    # "key":Ljava/util/UUID;
    :cond_26
    :try_start_26
    iget-object v2, v1, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_84

    .line 223
    :goto_2e
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/ProfilingManager;->getOrCreateIProfilingServiceLocked(Z)Landroid/os/IProfilingService;

    move-result-object v2
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_33} :catch_96
    .catchall {:try_start_26 .. :try_end_33} :catchall_90

    move-object v9, v2

    .line 224
    .local v9, "service":Landroid/os/IProfilingService;
    if-nez v9, :cond_40

    .line 225
    :try_start_36
    new-instance v2, Landroid/os/ProfilingManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, v15, v12}, Landroid/os/ProfilingManager$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;Ljava/lang/String;)V

    invoke-interface {v14, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3e} :catch_96
    .catchall {:try_start_36 .. :try_end_3e} :catchall_20

    .line 229
    :try_start_3e
    monitor-exit v11
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_20

    return-void

    .line 232
    :cond_40
    :try_start_40
    iget-object v2, v1, Landroid/os/ProfilingManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_46} :catch_96
    .catchall {:try_start_40 .. :try_end_46} :catchall_90

    move-object/from16 v16, v2

    .line 233
    .local v16, "packageName":Ljava/lang/String;
    if-nez v16, :cond_54

    .line 234
    :try_start_4a
    new-instance v2, Landroid/os/ProfilingManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, v15, v12}, Landroid/os/ProfilingManager$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Consumer;Ljava/lang/String;)V

    invoke-interface {v14, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_52} :catch_96
    .catchall {:try_start_4a .. :try_end_52} :catchall_20

    .line 238
    :try_start_52
    monitor-exit v11
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_20

    return-void

    .line 243
    :cond_54
    :try_start_54
    iget-object v2, v1, Landroid/os/ProfilingManager;->mContext:Landroid/content/Context;

    .line 244
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    .line 245
    invoke-virtual {v0}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v7

    invoke-virtual {v0}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v17
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_54 .. :try_end_66} :catch_96
    .catchall {:try_start_54 .. :try_end_66} :catchall_90

    .line 243
    move-object v2, v9

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    move-object v14, v9

    .end local v9    # "service":Landroid/os/IProfilingService;
    .local v14, "service":Landroid/os/IProfilingService;
    move-wide/from16 v9, v17

    move-object/from16 v17, v11

    move-object/from16 v11, v16

    :try_start_74
    invoke-interface/range {v2 .. v11}, Landroid/os/IProfilingService;->requestProfiling(ILandroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V

    .line 247
    if-eqz v13, :cond_81

    .line 248
    new-instance v2, Landroid/os/ProfilingManager$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1, v14, v0}, Landroid/os/ProfilingManager$$ExternalSyntheticLambda2;-><init>(Landroid/os/ProfilingManager;Landroid/os/IProfilingService;Ljava/util/UUID;)V

    invoke-virtual {v13, v2}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V
    :try_end_81
    .catch Landroid/os/RemoteException; {:try_start_74 .. :try_end_81} :catch_8e
    .catchall {:try_start_74 .. :try_end_81} :catchall_ab

    .line 267
    .end local v0    # "key":Ljava/util/UUID;
    .end local v14    # "service":Landroid/os/IProfilingService;
    .end local v16    # "packageName":Ljava/lang/String;
    :cond_81
    nop

    .line 268
    :try_start_82
    monitor-exit v17
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_ab

    .line 269
    return-void

    .line 218
    .restart local v0    # "key":Ljava/util/UUID;
    :cond_84
    move-object/from16 v17, v11

    :try_start_86
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "No listeners have been registered. Request has been discarded."

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/os/ProfilingManager;
    .end local p1    # "profilingType":I
    .end local p2    # "parameters":Landroid/os/Bundle;
    .end local p3    # "tag":Ljava/lang/String;
    .end local p4    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local p5    # "executor":Ljava/util/concurrent/Executor;
    .end local p6    # "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;"
    throw v2
    :try_end_8e
    .catch Landroid/os/RemoteException; {:try_start_86 .. :try_end_8e} :catch_8e
    .catchall {:try_start_86 .. :try_end_8e} :catchall_ab

    .line 261
    .end local v0    # "key":Ljava/util/UUID;
    .restart local p0    # "this":Landroid/os/ProfilingManager;
    .restart local p1    # "profilingType":I
    .restart local p2    # "parameters":Landroid/os/Bundle;
    .restart local p3    # "tag":Ljava/lang/String;
    .restart local p4    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local p5    # "executor":Ljava/util/concurrent/Executor;
    .restart local p6    # "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;"
    :catch_8e
    move-exception v0

    goto :goto_99

    .line 268
    :catchall_90
    move-exception v0

    move-object/from16 v17, v11

    :goto_93
    move-object/from16 v3, p5

    goto :goto_ad

    .line 261
    :catch_96
    move-exception v0

    move-object/from16 v17, v11

    .line 263
    .local v0, "e":Landroid/os/RemoteException;
    :goto_99
    :try_start_99
    new-instance v2, Landroid/os/ProfilingManager$$ExternalSyntheticLambda3;

    invoke-direct {v2, v15, v12}, Landroid/os/ProfilingManager$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;Ljava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_99 .. :try_end_9e} :catchall_ab

    move-object/from16 v3, p5

    :try_start_a0
    invoke-interface {v3, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 266
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v4, "Unable to request profiling."

    invoke-direct {v2, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/os/ProfilingManager;
    .end local p1    # "profilingType":I
    .end local p2    # "parameters":Landroid/os/Bundle;
    .end local p3    # "tag":Ljava/lang/String;
    .end local p4    # "cancellationSignal":Landroid/os/CancellationSignal;
    .end local p5    # "executor":Ljava/util/concurrent/Executor;
    .end local p6    # "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;"
    throw v2

    .line 268
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/os/ProfilingManager;
    .restart local p1    # "profilingType":I
    .restart local p2    # "parameters":Landroid/os/Bundle;
    .restart local p3    # "tag":Ljava/lang/String;
    .restart local p4    # "cancellationSignal":Landroid/os/CancellationSignal;
    .restart local p5    # "executor":Ljava/util/concurrent/Executor;
    .restart local p6    # "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;"
    :catchall_ab
    move-exception v0

    goto :goto_93

    :goto_ad
    monitor-exit v17
    :try_end_ae
    .catchall {:try_start_a0 .. :try_end_ae} :catchall_af

    throw v0

    :catchall_af
    move-exception v0

    goto :goto_ad
.end method

.method public whitelist unregisterForAllProfilingResults(Ljava/util/function/Consumer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/os/ProfilingResult;",
            ">;)V"
        }
    .end annotation

    .line 325
    .local p1, "listener":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroid/os/ProfilingResult;>;"
    iget-object v0, p0, Landroid/os/ProfilingManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 326
    :try_start_3
    iget-object v1, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 328
    monitor-exit v0

    return-void

    .line 331
    :cond_d
    if-nez p1, :cond_36

    .line 333
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 334
    .local v1, "listenersToRemove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_15
    iget-object v3, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2f

    .line 335
    iget-object v3, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

    .line 338
    .local v3, "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    iget-object v4, v3, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;->mKey:Ljava/util/UUID;

    if-nez v4, :cond_2c

    .line 339
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 334
    .end local v3    # "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 342
    .end local v2    # "i":I
    :cond_2f
    iget-object v2, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 343
    nop

    .end local v1    # "listenersToRemove":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;>;"
    goto :goto_59

    .line 345
    :cond_36
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_37
    iget-object v2, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_59

    .line 346
    iget-object v2, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

    .line 347
    .local v2, "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    iget-object v3, v2, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;->mListener:Ljava/util/function/Consumer;

    invoke-interface {p1, v3}, Ljava/util/function/Consumer;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 348
    iget-object v3, p0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 349
    monitor-exit v0

    return-void

    .line 345
    .end local v2    # "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    :cond_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    .line 353
    .end local v1    # "i":I
    :cond_59
    :goto_59
    monitor-exit v0

    .line 354
    return-void

    .line 353
    :catchall_5b
    move-exception v1

    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_3 .. :try_end_5d} :catchall_5b

    throw v1
.end method
