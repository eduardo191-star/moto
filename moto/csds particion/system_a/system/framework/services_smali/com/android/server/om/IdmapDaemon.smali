.class Lcom/android/server/om/IdmapDaemon;
.super Ljava/lang/Object;
.source "IdmapDaemon.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/om/IdmapDaemon$Connection;
    }
.end annotation


# static fields
.field private static final IDMAP_DAEMON:Ljava/lang/String; = "idmap2d"

.field private static final SERVICE_CONNECT_INTERVAL_SLEEP_MS:I = 0x5

.field private static final SERVICE_CONNECT_UPTIME_TIMEOUT_MS:I = 0x1388

.field private static final SERVICE_CONNECT_WALLTIME_TIMEOUT_MS:I = 0x7530

.field private static final SERVICE_TIMEOUT_MS:I = 0x2710

.field private static sInstance:Lcom/android/server/om/IdmapDaemon;


# instance fields
.field private final mIdmapToken:Ljava/lang/Object;

.field private final mOpenedCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private volatile mService:Landroid/os/IIdmap2;


# direct methods
.method public static synthetic $r8$lambda$pEh2sDZUhfJliWY8-qy5fFqPH_A()V
    .registers 0

    .line 0
    invoke-static {}, Lcom/android/server/om/IdmapDaemon;->lambda$getIdmapService$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmIdmapToken(Lcom/android/server/om/IdmapDaemon;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/om/IdmapDaemon;->mIdmapToken:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOpenedCount(Lcom/android/server/om/IdmapDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/om/IdmapDaemon;->mOpenedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmService(Lcom/android/server/om/IdmapDaemon;)Landroid/os/IIdmap2;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/om/IdmapDaemon;->mService:Landroid/os/IIdmap2;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmService(Lcom/android/server/om/IdmapDaemon;Landroid/os/IIdmap2;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/om/IdmapDaemon;->mService:Landroid/os/IIdmap2;

    return-void
.end method

.method static bridge synthetic -$$Nest$smstopIdmapService()V
    .registers 0

    .line 0
    invoke-static {}, Lcom/android/server/om/IdmapDaemon;->stopIdmapService()V

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/android/server/om/IdmapDaemon;->mOpenedCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 70
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/om/IdmapDaemon;->mIdmapToken:Ljava/lang/Object;

    return-void
.end method

.method private connect()Lcom/android/server/om/IdmapDaemon$Connection;
    .registers 6
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/android/server/om/IdmapDaemon;->mIdmapToken:Ljava/lang/Object;

    monitor-enter v0

    .line 322
    :try_start_3
    invoke-static {}, Lcom/android/server/FgThread;->getHandler()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/om/IdmapDaemon;->mIdmapToken:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 323
    iget-object v1, p0, Lcom/android/server/om/IdmapDaemon;->mService:Landroid/os/IIdmap2;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    .line 326
    new-instance v1, Lcom/android/server/om/IdmapDaemon$Connection;

    iget-object v3, p0, Lcom/android/server/om/IdmapDaemon;->mService:Landroid/os/IIdmap2;

    invoke-direct {v1, p0, v3, v2}, Lcom/android/server/om/IdmapDaemon$Connection;-><init>(Lcom/android/server/om/IdmapDaemon;Landroid/os/IIdmap2;Lcom/android/server/om/IdmapDaemon$Connection-IA;)V

    monitor-exit v0

    return-object v1

    .line 336
    :catchall_1a
    move-exception v1

    goto :goto_38

    .line 329
    :cond_1c
    invoke-direct {p0}, Lcom/android/server/om/IdmapDaemon;->getIdmapService()Landroid/os/IBinder;

    move-result-object v1

    .line 330
    .local v1, "binder":Landroid/os/IBinder;
    if-nez v1, :cond_29

    .line 331
    new-instance v3, Lcom/android/server/om/IdmapDaemon$Connection;

    invoke-direct {v3, p0, v2, v2}, Lcom/android/server/om/IdmapDaemon$Connection;-><init>(Lcom/android/server/om/IdmapDaemon;Landroid/os/IIdmap2;Lcom/android/server/om/IdmapDaemon$Connection-IA;)V

    monitor-exit v0

    return-object v3

    .line 334
    :cond_29
    invoke-static {v1}, Landroid/os/IIdmap2$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IIdmap2;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/om/IdmapDaemon;->mService:Landroid/os/IIdmap2;

    .line 335
    new-instance v3, Lcom/android/server/om/IdmapDaemon$Connection;

    iget-object v4, p0, Lcom/android/server/om/IdmapDaemon;->mService:Landroid/os/IIdmap2;

    invoke-direct {v3, p0, v4, v2}, Lcom/android/server/om/IdmapDaemon$Connection;-><init>(Lcom/android/server/om/IdmapDaemon;Landroid/os/IIdmap2;Lcom/android/server/om/IdmapDaemon$Connection-IA;)V

    monitor-exit v0

    return-object v3

    .line 336
    .end local v1    # "binder":Landroid/os/IBinder;
    :goto_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_1a

    throw v1
.end method

.method private getIdmapService()Landroid/os/IBinder;
    .registers 19
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 276
    :try_start_0
    const-string/jumbo v0, "idmap2d"

    invoke-static {v0}, Landroid/os/SystemService;->start(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6} :catch_7

    .line 282
    goto :goto_1d

    .line 277
    :catch_7
    move-exception v0

    .line 278
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "OverlayManager"

    const-string v2, "Failed to enable idmap2 daemon"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 279
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "failed to set system property"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 280
    const/4 v1, 0x0

    return-object v1

    .line 284
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :cond_1d
    :goto_1d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 285
    .local v0, "uptimeMillis":J
    const-wide/16 v2, 0x1388

    add-long v4, v0, v2

    .line 286
    .local v4, "endUptimeMillis":J
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 287
    .local v6, "walltimeMillis":J
    const-wide/16 v8, 0x7530

    add-long v10, v6, v8

    .line 290
    .local v10, "endWalltimeMillis":J
    :goto_2d
    const-string/jumbo v12, "idmap"

    invoke-static {v12}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v13

    .line 291
    .local v13, "binder":Landroid/os/IBinder;
    if-eqz v13, :cond_40

    .line 292
    new-instance v2, Lcom/android/server/om/IdmapDaemon$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/om/IdmapDaemon$$ExternalSyntheticLambda0;-><init>()V

    const/4 v3, 0x0

    invoke-interface {v13, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 295
    return-object v13

    .line 297
    :cond_40
    const-wide/16 v14, 0x5

    invoke-static {v14, v15}, Landroid/os/SystemClock;->sleep(J)V

    .line 298
    .end local v13    # "binder":Landroid/os/IBinder;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    move-wide v0, v13

    cmp-long v13, v13, v4

    if-gtz v13, :cond_58

    .line 299
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    move-wide v6, v13

    cmp-long v13, v13, v10

    if-gtz v13, :cond_58

    goto :goto_2d

    .line 301
    :cond_58
    new-instance v13, Ljava/util/concurrent/TimeoutException;

    .line 303
    const/16 v14, 0x1388

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 304
    const/16 v15, 0x7530

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    sub-long v16, v0, v4

    add-long v16, v16, v2

    .line 305
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sub-long v16, v6, v10

    add-long v16, v16, v8

    .line 306
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v12, v14, v15, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 302
    const-string v3, "Failed to connect to \'%s\' in %d/%d ms (spent %d/%d ms)"

    invoke-static {v3, v2}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v2}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw v13
.end method

.method static getInstance()Lcom/android/server/om/IdmapDaemon;
    .registers 1

    .line 124
    sget-object v0, Lcom/android/server/om/IdmapDaemon;->sInstance:Lcom/android/server/om/IdmapDaemon;

    if-nez v0, :cond_b

    .line 125
    new-instance v0, Lcom/android/server/om/IdmapDaemon;

    invoke-direct {v0}, Lcom/android/server/om/IdmapDaemon;-><init>()V

    sput-object v0, Lcom/android/server/om/IdmapDaemon;->sInstance:Lcom/android/server/om/IdmapDaemon;

    .line 127
    :cond_b
    sget-object v0, Lcom/android/server/om/IdmapDaemon;->sInstance:Lcom/android/server/om/IdmapDaemon;

    return-object v0
.end method

.method private static synthetic lambda$getIdmapService$0()V
    .registers 2

    .line 293
    const-string/jumbo v0, "idmap"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 294
    const-string/jumbo v1, "service \'%s\' died"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 293
    const-string v1, "OverlayManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static stopIdmapService()V
    .registers 3

    .line 311
    :try_start_0
    const-string/jumbo v0, "idmap2d"

    invoke-static {v0}, Landroid/os/SystemService;->stop(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6} :catch_7

    .line 316
    goto :goto_f

    .line 312
    :catch_7
    move-exception v0

    .line 315
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "OverlayManager"

    const-string v2, "Failed to disable idmap2 daemon"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 317
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_f
    return-void
.end method


# virtual methods
.method createFabricatedOverlay(Landroid/os/FabricatedOverlayInternal;)Landroid/os/FabricatedOverlayInfo;
    .registers 7
    .param p1, "overlay"    # Landroid/os/FabricatedOverlayInternal;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 194
    const-string v0, "OverlayManager"

    const/4 v1, 0x0

    :try_start_3
    invoke-direct {p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_18

    .line 195
    .local v2, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :try_start_7
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    .line 196
    .local v3, "idmap2":Landroid/os/IIdmap2;
    if-nez v3, :cond_1c

    .line 197
    const-string/jumbo v4, "idmap2d service is not ready for createFabricatedOverlay()"

    invoke-static {v0, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_1a

    .line 198
    nop

    .line 202
    :try_start_14
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_17} :catch_18

    .line 198
    return-object v1

    .line 202
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :catch_18
    move-exception v2

    goto :goto_30

    .line 194
    .restart local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :catchall_1a
    move-exception v3

    goto :goto_24

    .line 201
    .restart local v3    # "idmap2":Landroid/os/IIdmap2;
    :cond_1c
    :try_start_1c
    invoke-interface {v3, p1}, Landroid/os/IIdmap2;->createFabricatedOverlay(Landroid/os/FabricatedOverlayInternal;)Landroid/os/FabricatedOverlayInfo;

    move-result-object v4
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_1a

    .line 202
    :try_start_20
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_23} :catch_18

    .line 201
    return-object v4

    .line 194
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :goto_24
    if-eqz v2, :cond_2e

    :try_start_26
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2e

    :catchall_2a
    move-exception v4

    :try_start_2b
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2e
    :goto_2e
    nop

    .end local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .end local p1    # "overlay":Landroid/os/FabricatedOverlayInternal;
    throw v3
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_30} :catch_18

    .line 202
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .restart local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .restart local p1    # "overlay":Landroid/os/FabricatedOverlayInternal;
    :goto_30
    nop

    .line 203
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "failed to fabricate overlay "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 204
    return-object v1
.end method

.method createIdmap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZI)Ljava/lang/String;
    .registers 23
    .param p1, "targetPath"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "overlayPath"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "overlayName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "policies"    # I
    .param p5, "enforce"    # Z
    .param p6, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 133
    const-string v0, ", "

    const-string v1, "\", \""

    invoke-direct/range {p0 .. p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v2

    .line 134
    .local v2, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :try_start_8
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    .line 135
    .local v3, "idmap2":Landroid/os/IIdmap2;
    if-nez v3, :cond_77

    .line 136
    const-string v4, "OverlayManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "idmap2d service is not ready for createIdmap(\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_73

    move-object/from16 v11, p1

    :try_start_1d
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_23
    .catchall {:try_start_1d .. :try_end_23} :catchall_6f

    move-object/from16 v12, p2

    :try_start_25
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_6b

    move-object/from16 v1, p3

    :try_start_2d
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_67

    move/from16 v13, p4

    :try_start_37
    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3d
    .catchall {:try_start_37 .. :try_end_3d} :catchall_63

    move/from16 v14, p5

    :try_start_3f
    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_45
    .catchall {:try_start_3f .. :try_end_45} :catchall_5f

    move/from16 v15, p6

    :try_start_47
    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catchall {:try_start_47 .. :try_end_56} :catchall_5c

    .line 139
    nop

    .line 144
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V

    .line 139
    const/4 v0, 0x0

    return-object v0

    .line 133
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :catchall_5c
    move-exception v0

    :goto_5d
    move-object v3, v0

    goto :goto_9a

    :catchall_5f
    move-exception v0

    :goto_60
    move/from16 v15, p6

    goto :goto_5d

    :catchall_63
    move-exception v0

    :goto_64
    move/from16 v14, p5

    goto :goto_60

    :catchall_67
    move-exception v0

    :goto_68
    move/from16 v13, p4

    goto :goto_64

    :catchall_6b
    move-exception v0

    :goto_6c
    move-object/from16 v1, p3

    goto :goto_68

    :catchall_6f
    move-exception v0

    :goto_70
    move-object/from16 v12, p2

    goto :goto_6c

    :catchall_73
    move-exception v0

    move-object/from16 v11, p1

    goto :goto_70

    .line 142
    .restart local v3    # "idmap2":Landroid/os/IIdmap2;
    :cond_77
    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v1, p3

    move/from16 v13, p4

    move/from16 v14, p5

    move/from16 v15, p6

    :try_start_83
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v4, v3

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-interface/range {v4 .. v10}, Landroid/os/IIdmap2;->createIdmap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZI)Ljava/lang/String;

    move-result-object v0
    :try_end_96
    .catchall {:try_start_83 .. :try_end_96} :catchall_5c

    .line 144
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V

    .line 142
    return-object v0

    .line 133
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :goto_9a
    if-eqz v2, :cond_a5

    :try_start_9c
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_9f
    .catchall {:try_start_9c .. :try_end_9f} :catchall_a0

    goto :goto_a5

    :catchall_a0
    move-exception v0

    move-object v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a5
    :goto_a5
    throw v3
.end method

.method deleteFabricatedOverlay(Ljava/lang/String;)Z
    .registers 8
    .param p1, "path"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 209
    const-string v0, "OverlayManager"

    const/4 v1, 0x0

    :try_start_3
    invoke-direct {p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_2c

    .line 210
    .local v2, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :try_start_7
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    .line 211
    .local v3, "idmap2":Landroid/os/IIdmap2;
    if-nez v3, :cond_30

    .line 212
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "idmap2d service is not ready for deleteFabricatedOverlay(\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_7 .. :try_end_27} :catchall_2e

    .line 214
    nop

    .line 218
    :try_start_28
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2b} :catch_2c

    .line 214
    return v1

    .line 218
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :catch_2c
    move-exception v2

    goto :goto_44

    .line 209
    .restart local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :catchall_2e
    move-exception v3

    goto :goto_38

    .line 217
    .restart local v3    # "idmap2":Landroid/os/IIdmap2;
    :cond_30
    :try_start_30
    invoke-interface {v3, p1}, Landroid/os/IIdmap2;->deleteFabricatedOverlay(Ljava/lang/String;)Z

    move-result v4
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_2e

    .line 218
    :try_start_34
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_37} :catch_2c

    .line 217
    return v4

    .line 209
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :goto_38
    if-eqz v2, :cond_42

    :try_start_3a
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    goto :goto_42

    :catchall_3e
    move-exception v4

    :try_start_3f
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_42
    :goto_42
    nop

    .end local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .end local p1    # "path":Ljava/lang/String;
    throw v3
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_44} :catch_2c

    .line 218
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .restart local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .restart local p1    # "path":Ljava/lang/String;
    :goto_44
    nop

    .line 219
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "failed to delete fabricated overlay \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 220
    return v1
.end method

.method dumpIdmap(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "overlayPath"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 258
    const-string v0, "OverlayManager"

    const-string/jumbo v1, "idmap2d service is not ready for dumpIdmap()"

    :try_start_5
    invoke-direct {p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_9} :catch_18

    .line 259
    .local v2, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :try_start_9
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    .line 260
    .local v3, "service":Landroid/os/IIdmap2;
    if-nez v3, :cond_1c

    .line 261
    move-object v4, v1

    .line 262
    .local v4, "dumpText":Ljava/lang/String;
    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_1a

    .line 263
    nop

    .line 267
    :try_start_14
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_17} :catch_18

    .line 263
    return-object v1

    .line 267
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .end local v3    # "service":Landroid/os/IIdmap2;
    .end local v4    # "dumpText":Ljava/lang/String;
    :catch_18
    move-exception v1

    goto :goto_34

    .line 258
    .restart local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :catchall_1a
    move-exception v1

    goto :goto_28

    .line 265
    .restart local v3    # "service":Landroid/os/IIdmap2;
    :cond_1c
    :try_start_1c
    invoke-interface {v3, p1}, Landroid/os/IIdmap2;->dumpIdmap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 266
    .local v1, "dump":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->nullIfEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_24
    .catchall {:try_start_1c .. :try_end_24} :catchall_1a

    .line 267
    :try_start_24
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_27} :catch_18

    .line 266
    return-object v4

    .line 258
    .end local v1    # "dump":Ljava/lang/String;
    .end local v3    # "service":Landroid/os/IIdmap2;
    :goto_28
    if-eqz v2, :cond_32

    :try_start_2a
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception v3

    :try_start_2f
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    nop

    .end local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .end local p1    # "overlayPath":Ljava/lang/String;
    throw v1
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_34} :catch_18

    .line 267
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .restart local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .restart local p1    # "overlayPath":Ljava/lang/String;
    :goto_34
    nop

    .line 268
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "failed to dump idmap"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 269
    const/4 v0, 0x0

    return-object v0
.end method

.method declared-synchronized getFabricatedOverlayInfos()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/FabricatedOverlayInfo;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 225
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_30

    .line 226
    .local v0, "allInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/FabricatedOverlayInfo;>;"
    const/4 v1, 0x0

    .line 227
    .local v1, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    const/4 v2, -0x1

    .line 229
    .local v2, "iteratorId":I
    const/4 v3, -0x1

    :try_start_9
    invoke-direct {p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v4

    move-object v1, v4

    .line 230
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v4

    .line 231
    .local v4, "service":Landroid/os/IIdmap2;
    if-nez v4, :cond_3f

    .line 232
    const-string v5, "OverlayManager"

    const-string/jumbo v6, "idmap2d service is not ready for getFabricatedOverlayInfos()"

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_20} :catch_3d
    .catchall {:try_start_9 .. :try_end_20} :catchall_3b

    .line 246
    :try_start_20
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v6

    if-eqz v6, :cond_35

    if-eq v2, v3, :cond_35

    .line 247
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/os/IIdmap2;->releaseFabricatedOverlayIterator(I)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_2f} :catch_33
    .catchall {:try_start_20 .. :try_end_2f} :catchall_30

    goto :goto_35

    .line 224
    .end local v0    # "allInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/FabricatedOverlayInfo;>;"
    .end local v1    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .end local v2    # "iteratorId":I
    .end local v4    # "service":Landroid/os/IIdmap2;
    .end local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    :catchall_30
    move-exception v0

    goto/16 :goto_a4

    .line 249
    .restart local v0    # "allInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/FabricatedOverlayInfo;>;"
    .restart local v1    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .restart local v2    # "iteratorId":I
    .restart local v4    # "service":Landroid/os/IIdmap2;
    :catch_33
    move-exception v3

    goto :goto_36

    .line 251
    :cond_35
    :goto_35
    nop

    .line 252
    :goto_36
    :try_start_36
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_30

    .line 233
    monitor-exit p0

    return-object v5

    .line 245
    .end local v4    # "service":Landroid/os/IIdmap2;
    :catchall_3b
    move-exception v4

    goto :goto_8d

    .line 242
    :catch_3d
    move-exception v4

    goto :goto_6c

    .line 236
    .restart local v4    # "service":Landroid/os/IIdmap2;
    :cond_3f
    :try_start_3f
    invoke-interface {v4}, Landroid/os/IIdmap2;->acquireFabricatedOverlayIterator()I

    move-result v5

    move v2, v5

    .line 238
    :goto_44
    invoke-interface {v4, v2}, Landroid/os/IIdmap2;->nextFabricatedOverlayInfos(I)Ljava/util/List;

    move-result-object v5

    move-object v6, v5

    .local v6, "infos":Ljava/util/List;, "Ljava/util/List<Landroid/os/FabricatedOverlayInfo;>;"
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_53

    .line 239
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_52} :catch_3d
    .catchall {:try_start_3f .. :try_end_52} :catchall_3b

    goto :goto_44

    .line 241
    :cond_53
    nop

    .line 246
    :try_start_54
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v5

    if-eqz v5, :cond_66

    if-eq v2, v3, :cond_66

    .line 247
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/os/IIdmap2;->releaseFabricatedOverlayIterator(I)V
    :try_end_63
    .catch Landroid/os/RemoteException; {:try_start_54 .. :try_end_63} :catch_64
    .catchall {:try_start_54 .. :try_end_63} :catchall_30

    goto :goto_66

    .line 249
    :catch_64
    move-exception v3

    goto :goto_67

    .line 251
    :cond_66
    :goto_66
    nop

    .line 252
    :goto_67
    :try_start_67
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_30

    .line 241
    monitor-exit p0

    return-object v0

    .line 242
    .end local v4    # "service":Landroid/os/IIdmap2;
    .end local v6    # "infos":Ljava/util/List;, "Ljava/util/List<Landroid/os/FabricatedOverlayInfo;>;"
    :goto_6c
    nop

    .line 243
    .local v4, "e":Ljava/lang/Exception;
    :try_start_6d
    const-string v5, "OverlayManager"

    const-string v6, "failed to get all fabricated overlays"

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_74
    .catchall {:try_start_6d .. :try_end_74} :catchall_3b

    .line 246
    .end local v4    # "e":Ljava/lang/Exception;
    :try_start_74
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v4

    if-eqz v4, :cond_86

    if-eq v2, v3, :cond_86

    .line 247
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/os/IIdmap2;->releaseFabricatedOverlayIterator(I)V
    :try_end_83
    .catch Landroid/os/RemoteException; {:try_start_74 .. :try_end_83} :catch_84
    .catchall {:try_start_74 .. :try_end_83} :catchall_30

    goto :goto_86

    .line 249
    :catch_84
    move-exception v3

    goto :goto_87

    .line 251
    :cond_86
    :goto_86
    nop

    .line 252
    :goto_87
    :try_start_87
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_30

    .line 253
    nop

    .line 254
    monitor-exit p0

    return-object v0

    .line 246
    :goto_8d
    :try_start_8d
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v5

    if-eqz v5, :cond_9f

    if-eq v2, v3, :cond_9f

    .line 247
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/os/IIdmap2;->releaseFabricatedOverlayIterator(I)V
    :try_end_9c
    .catch Landroid/os/RemoteException; {:try_start_8d .. :try_end_9c} :catch_9d
    .catchall {:try_start_8d .. :try_end_9c} :catchall_30

    goto :goto_9f

    .line 249
    :catch_9d
    move-exception v3

    goto :goto_a0

    .line 251
    :cond_9f
    :goto_9f
    nop

    .line 252
    :goto_a0
    :try_start_a0
    invoke-virtual {v1}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V

    .line 253
    throw v4
    :try_end_a4
    .catchall {:try_start_a0 .. :try_end_a4} :catchall_30

    .line 224
    .end local v0    # "allInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/FabricatedOverlayInfo;>;"
    .end local v1    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .end local v2    # "iteratorId":I
    :goto_a4
    monitor-exit p0

    throw v0
.end method

.method idmapExists(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "overlayPath"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 178
    const-string v0, "OverlayManager"

    const/4 v1, 0x0

    :try_start_3
    invoke-direct {p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_34

    .line 179
    .local v2, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :try_start_7
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    .line 180
    .local v3, "idmap2":Landroid/os/IIdmap2;
    if-nez v3, :cond_38

    .line 181
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "idmap2d service is not ready for idmapExists(\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catchall {:try_start_7 .. :try_end_2f} :catchall_36

    .line 183
    nop

    .line 187
    :try_start_30
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_33} :catch_34

    .line 183
    return v1

    .line 187
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :catch_34
    move-exception v2

    goto :goto_55

    .line 178
    .restart local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :catchall_36
    move-exception v3

    goto :goto_49

    .line 186
    .restart local v3    # "idmap2":Landroid/os/IIdmap2;
    :cond_38
    :try_start_38
    new-instance v4, Ljava/io/File;

    invoke-interface {v3, p1, p2}, Landroid/os/IIdmap2;->getIdmapPath(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4
    :try_end_45
    .catchall {:try_start_38 .. :try_end_45} :catchall_36

    .line 187
    :try_start_45
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_48} :catch_34

    .line 186
    return v4

    .line 178
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :goto_49
    if-eqz v2, :cond_53

    :try_start_4b
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_53

    :catchall_4f
    move-exception v4

    :try_start_50
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_53
    :goto_53
    nop

    .end local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .end local p1    # "overlayPath":Ljava/lang/String;
    .end local p2    # "userId":I
    throw v3
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_55} :catch_34

    .line 187
    .end local v2    # "c":Lcom/android/server/om/IdmapDaemon$Connection;
    .restart local p0    # "this":Lcom/android/server/om/IdmapDaemon;
    .restart local p1    # "overlayPath":Ljava/lang/String;
    .restart local p2    # "userId":I
    :goto_55
    nop

    .line 188
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "failed to check if idmap exists for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    return v1
.end method

.method removeIdmap(Ljava/lang/String;I)Z
    .registers 8
    .param p1, "overlayPath"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 148
    invoke-direct {p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v0

    .line 149
    .local v0, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :try_start_4
    invoke-virtual {v0}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v1

    .line 150
    .local v1, "idmap2":Landroid/os/IIdmap2;
    if-nez v1, :cond_36

    .line 151
    const-string v2, "OverlayManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "idmap2d service is not ready for removeIdmap(\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catchall {:try_start_4 .. :try_end_2e} :catchall_34

    .line 153
    nop

    .line 157
    invoke-virtual {v0}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V

    .line 153
    const/4 v2, 0x0

    return v2

    .line 148
    .end local v1    # "idmap2":Landroid/os/IIdmap2;
    :catchall_34
    move-exception v1

    goto :goto_3e

    .line 156
    .restart local v1    # "idmap2":Landroid/os/IIdmap2;
    :cond_36
    :try_start_36
    invoke-interface {v1, p1, p2}, Landroid/os/IIdmap2;->removeIdmap(Ljava/lang/String;I)Z

    move-result v2
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_34

    .line 157
    invoke-virtual {v0}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V

    .line 156
    return v2

    .line 148
    .end local v1    # "idmap2":Landroid/os/IIdmap2;
    :goto_3e
    if-eqz v0, :cond_48

    :try_start_40
    invoke-virtual {v0}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_48
    :goto_48
    throw v1
.end method

.method verifyIdmap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZI)Z
    .registers 23
    .param p1, "targetPath"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "overlayPath"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "overlayName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "policies"    # I
    .param p5, "enforce"    # Z
    .param p6, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 163
    const-string v0, ", "

    const-string v1, "\", \""

    invoke-direct/range {p0 .. p0}, Lcom/android/server/om/IdmapDaemon;->connect()Lcom/android/server/om/IdmapDaemon$Connection;

    move-result-object v2

    .line 164
    .local v2, "c":Lcom/android/server/om/IdmapDaemon$Connection;
    :try_start_8
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->getIdmap2()Landroid/os/IIdmap2;

    move-result-object v3

    .line 165
    .local v3, "idmap2":Landroid/os/IIdmap2;
    if-nez v3, :cond_77

    .line 166
    const-string v4, "OverlayManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "idmap2d service is not ready for verifyIdmap(\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_73

    move-object/from16 v11, p1

    :try_start_1d
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_23
    .catchall {:try_start_1d .. :try_end_23} :catchall_6f

    move-object/from16 v12, p2

    :try_start_25
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_6b

    move-object/from16 v1, p3

    :try_start_2d
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_67

    move/from16 v13, p4

    :try_start_37
    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3d
    .catchall {:try_start_37 .. :try_end_3d} :catchall_63

    move/from16 v14, p5

    :try_start_3f
    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_45
    .catchall {:try_start_3f .. :try_end_45} :catchall_5f

    move/from16 v15, p6

    :try_start_47
    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catchall {:try_start_47 .. :try_end_56} :catchall_5c

    .line 169
    nop

    .line 174
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V

    .line 169
    const/4 v0, 0x0

    return v0

    .line 163
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :catchall_5c
    move-exception v0

    :goto_5d
    move-object v3, v0

    goto :goto_9a

    :catchall_5f
    move-exception v0

    :goto_60
    move/from16 v15, p6

    goto :goto_5d

    :catchall_63
    move-exception v0

    :goto_64
    move/from16 v14, p5

    goto :goto_60

    :catchall_67
    move-exception v0

    :goto_68
    move/from16 v13, p4

    goto :goto_64

    :catchall_6b
    move-exception v0

    :goto_6c
    move-object/from16 v1, p3

    goto :goto_68

    :catchall_6f
    move-exception v0

    :goto_70
    move-object/from16 v12, p2

    goto :goto_6c

    :catchall_73
    move-exception v0

    move-object/from16 v11, p1

    goto :goto_70

    .line 172
    .restart local v3    # "idmap2":Landroid/os/IIdmap2;
    :cond_77
    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v1, p3

    move/from16 v13, p4

    move/from16 v14, p5

    move/from16 v15, p6

    :try_start_83
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v4, v3

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-interface/range {v4 .. v10}, Landroid/os/IIdmap2;->verifyIdmap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZI)Z

    move-result v0
    :try_end_96
    .catchall {:try_start_83 .. :try_end_96} :catchall_5c

    .line 174
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V

    .line 172
    return v0

    .line 163
    .end local v3    # "idmap2":Landroid/os/IIdmap2;
    :goto_9a
    if-eqz v2, :cond_a5

    :try_start_9c
    invoke-virtual {v2}, Lcom/android/server/om/IdmapDaemon$Connection;->close()V
    :try_end_9f
    .catchall {:try_start_9c .. :try_end_9f} :catchall_a0

    goto :goto_a5

    :catchall_a0
    move-exception v0

    move-object v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a5
    :goto_a5
    throw v3
.end method
