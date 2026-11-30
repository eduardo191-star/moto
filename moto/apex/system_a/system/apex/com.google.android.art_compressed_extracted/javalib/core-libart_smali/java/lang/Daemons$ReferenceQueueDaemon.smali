.class Ljava/lang/Daemons$ReferenceQueueDaemon;
.super Ljava/lang/Daemons$Daemon;
.source "Daemons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/Daemons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReferenceQueueDaemon"
.end annotation


# static fields
.field private static final greylist INSTANCE:Ljava/lang/Daemons$ReferenceQueueDaemon;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation
.end field


# instance fields
.field private final blacklist progressCounter:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetprogressCounter(Ljava/lang/Daemons$ReferenceQueueDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/lang/Daemons$ReferenceQueueDaemon;->progressCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$ReferenceQueueDaemon;
    .registers 1

    .line 0
    sget-object v0, Ljava/lang/Daemons$ReferenceQueueDaemon;->INSTANCE:Ljava/lang/Daemons$ReferenceQueueDaemon;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 228
    new-instance v0, Ljava/lang/Daemons$ReferenceQueueDaemon;

    invoke-direct {v0}, Ljava/lang/Daemons$ReferenceQueueDaemon;-><init>()V

    sput-object v0, Ljava/lang/Daemons$ReferenceQueueDaemon;->INSTANCE:Ljava/lang/Daemons$ReferenceQueueDaemon;

    return-void
.end method

.method constructor greylist-max-o <init>()V
    .registers 3

    .line 234
    const-string v0, "ReferenceQueueDaemon"

    invoke-direct {p0, v0}, Ljava/lang/Daemons$Daemon;-><init>(Ljava/lang/String;)V

    .line 231
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Ljava/lang/Daemons$ReferenceQueueDaemon;->progressCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 235
    return-void
.end method


# virtual methods
.method blacklist currentlyProcessing()Ljava/lang/Object;
    .registers 2

    .line 293
    invoke-static {}, Ljava/lang/ref/ReferenceQueue;->getCurrentTarget()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public greylist-max-o runInternal()V
    .registers 10

    .line 238
    invoke-static {}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$mmonitoringNeeded(Ljava/lang/Daemons$FinalizerWatchdogDaemon;I)V

    .line 241
    invoke-static {}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->resetTimeouts()V

    .line 243
    invoke-static {}, Ldalvik/system/VMRuntime;->getFullGcCount()J

    move-result-wide v2

    .line 245
    .local v2, "lastGcCount":J
    :goto_13
    invoke-virtual {p0}, Ljava/lang/Daemons$Daemon;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 246
    const/4 v0, 0x0

    .line 247
    .local v0, "list":Ljava/lang/ref/Reference;, "Ljava/lang/ref/Reference<*>;"
    const/4 v4, 0x0

    .line 249
    .local v4, "runPostCleanupCallbacks":Z
    :try_start_1b
    const-class v5, Ljava/lang/ref/ReferenceQueue;

    monitor-enter v5
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1e} :catch_62
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1b .. :try_end_1e} :catch_60

    .line 250
    :try_start_1e
    sget-object v6, Ljava/lang/ref/ReferenceQueue;->unenqueued:Ljava/lang/ref/Reference;

    if-nez v6, :cond_51

    .line 251
    invoke-static {}, Ldalvik/system/VMRuntime;->getFullGcCount()J

    move-result-wide v6

    .line 252
    .local v6, "gcCount":J
    cmp-long v8, v6, v2

    if-lez v8, :cond_2d

    .line 253
    move-wide v2, v6

    .line 254
    const/4 v4, 0x1

    goto :goto_51

    .line 256
    :cond_2d
    invoke-static {}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    move-result-object v8

    invoke-static {v8, v1}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$mmonitoringNotNeeded(Ljava/lang/Daemons$FinalizerWatchdogDaemon;I)V

    .line 260
    iget-object v8, p0, Ljava/lang/Daemons$ReferenceQueueDaemon;->progressCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 262
    :cond_39
    const-class v8, Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v8}, Ljava/lang/Object;->wait()V

    .line 263
    sget-object v8, Ljava/lang/ref/ReferenceQueue;->unenqueued:Ljava/lang/ref/Reference;

    if-eqz v8, :cond_39

    .line 264
    iget-object v8, p0, Ljava/lang/Daemons$ReferenceQueueDaemon;->progressCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 265
    invoke-static {}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    move-result-object v8

    invoke-static {v8, v1}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$mmonitoringNeeded(Ljava/lang/Daemons$FinalizerWatchdogDaemon;I)V

    goto :goto_51

    .line 273
    .end local v6    # "gcCount":J
    :catchall_4f
    move-exception v6

    goto :goto_73

    .line 269
    :cond_51
    :goto_51
    if-nez v4, :cond_59

    .line 270
    sget-object v6, Ljava/lang/ref/ReferenceQueue;->unenqueued:Ljava/lang/ref/Reference;

    move-object v0, v6

    .line 271
    const/4 v6, 0x0

    sput-object v6, Ljava/lang/ref/ReferenceQueue;->unenqueued:Ljava/lang/ref/Reference;

    .line 273
    :cond_59
    monitor-exit v5
    :try_end_5a
    .catchall {:try_start_1e .. :try_end_5a} :catchall_4f

    .line 274
    if-eqz v4, :cond_64

    .line 275
    :try_start_5c
    invoke-static {}, Ldalvik/system/VMRuntime;->onPostCleanup()V

    goto :goto_64

    .line 283
    :catch_60
    move-exception v5

    goto :goto_75

    .line 281
    :catch_62
    move-exception v5

    goto :goto_72

    .line 277
    :cond_64
    :goto_64
    if-eqz v0, :cond_72

    .line 278
    iget-object v5, p0, Ljava/lang/Daemons$ReferenceQueueDaemon;->progressCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v0, v5}, Ljava/lang/ref/ReferenceQueue;->enqueuePending(Ljava/lang/ref/Reference;Ljava/util/concurrent/atomic/AtomicInteger;)V

    .line 279
    invoke-static {}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->resetTimeouts()V
    :try_end_72
    .catch Ljava/lang/InterruptedException; {:try_start_5c .. :try_end_72} :catch_62
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5c .. :try_end_72} :catch_60

    .line 288
    :cond_72
    :goto_72
    goto :goto_7b

    .line 273
    :goto_73
    :try_start_73
    monitor-exit v5
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_4f

    .end local v0    # "list":Ljava/lang/ref/Reference;, "Ljava/lang/ref/Reference<*>;"
    .end local v2    # "lastGcCount":J
    .end local v4    # "runPostCleanupCallbacks":Z
    .end local p0    # "this":Ljava/lang/Daemons$ReferenceQueueDaemon;
    :try_start_74
    throw v6
    :try_end_75
    .catch Ljava/lang/InterruptedException; {:try_start_74 .. :try_end_75} :catch_62
    .catch Ljava/lang/OutOfMemoryError; {:try_start_74 .. :try_end_75} :catch_60

    .line 283
    .restart local v0    # "list":Ljava/lang/ref/Reference;, "Ljava/lang/ref/Reference<*>;"
    .restart local v2    # "lastGcCount":J
    .restart local v4    # "runPostCleanupCallbacks":Z
    .restart local p0    # "this":Ljava/lang/Daemons$ReferenceQueueDaemon;
    :goto_75
    nop

    .line 287
    .local v5, "ignored":Ljava/lang/OutOfMemoryError;
    const-string v6, "Ignoring unexpected OOME in ReferenceQueueDaemon"

    invoke-static {v6}, Ljava/lang/System;->logW(Ljava/lang/String;)V

    .line 289
    .end local v0    # "list":Ljava/lang/ref/Reference;, "Ljava/lang/ref/Reference<*>;"
    .end local v4    # "runPostCleanupCallbacks":Z
    .end local v5    # "ignored":Ljava/lang/OutOfMemoryError;
    :goto_7b
    goto :goto_13

    .line 290
    :cond_7c
    return-void
.end method
