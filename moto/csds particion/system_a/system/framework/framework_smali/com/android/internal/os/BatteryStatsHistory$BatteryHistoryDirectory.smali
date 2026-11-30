.class Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;
.super Ljava/lang/Object;
.source "BatteryStatsHistory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/os/BatteryStatsHistory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BatteryHistoryDirectory"
.end annotation


# instance fields
.field private blacklist mCleanupNeeded:Z

.field private final blacklist mDirectory:Ljava/io/File;

.field private final blacklist mHistoryFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private blacklist mMaxHistoryFiles:I

.field private final blacklist mMonotonicClock:Lcom/android/internal/os/MonotonicClock;


# direct methods
.method public static synthetic blacklist $r8$lambda$2R3ojLSCCa_mY4vye6O-KrTI--w(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;Ljava/util/List;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;)Z
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lambda$load$0(Ljava/util/List;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$x1pWXfGVhmnOGSbQUzkU5npCWFI(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lambda$load$1(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcleanup(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->cleanup()V

    return-void
.end method

.method constructor blacklist <init>(Ljava/io/File;Lcom/android/internal/os/MonotonicClock;I)V
    .registers 6
    .param p1, "directory"    # Ljava/io/File;
    .param p2, "monotonicClock"    # Lcom/android/internal/os/MonotonicClock;
    .param p3, "maxHistoryFiles"    # I

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 251
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    .line 252
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 257
    iput-object p1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    .line 258
    iput-object p2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mMonotonicClock:Lcom/android/internal/os/MonotonicClock;

    .line 259
    iput p3, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mMaxHistoryFiles:I

    .line 260
    iget v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mMaxHistoryFiles:I

    if-nez v0, :cond_22

    .line 261
    const-string v0, "BatteryStatsHistory"

    const-string v1, "mMaxHistoryFiles should not be zero when writing history"

    invoke-static {v0, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    :cond_22
    return-void
.end method

.method private blacklist cleanup()V
    .registers 4

    .line 483
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    if-nez v0, :cond_5

    .line 484
    return-void

    .line 487
    :cond_5
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->tryLock()Z

    move-result v0

    if-nez v0, :cond_f

    .line 488
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mCleanupNeeded:Z

    .line 489
    return-void

    .line 492
    :cond_f
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mCleanupNeeded:Z

    .line 495
    :try_start_12
    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    invoke-static {v1}, Lcom/android/internal/os/BatteryStatsHistory;->-$$Nest$smhasFreeDiskSpace(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_27

    .line 496
    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    .line 497
    .local v1, "oldest":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    iget-object v2, v1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v2}, Landroid/util/AtomicFile;->delete()V

    .line 503
    .end local v1    # "oldest":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    :cond_27
    :goto_27
    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mMaxHistoryFiles:I

    if-le v1, v2, :cond_45

    .line 504
    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    .line 505
    .restart local v1    # "oldest":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    iget-object v2, v1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v2}, Landroid/util/AtomicFile;->delete()V

    .line 506
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_43
    .catchall {:try_start_12 .. :try_end_43} :catchall_4a

    .line 507
    nop

    .end local v1    # "oldest":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    goto :goto_27

    .line 509
    :cond_45
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 510
    nop

    .line 511
    return-void

    .line 509
    :catchall_4a
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 510
    throw v0
.end method

.method private synthetic blacklist lambda$load$0(Ljava/util/List;Ljava/util/Set;Ljava/io/File;Ljava/lang/String;)Z
    .registers 12
    .param p1, "toRemove"    # Ljava/util/List;
    .param p2, "dedup"    # Ljava/util/Set;
    .param p3, "dir"    # Ljava/io/File;
    .param p4, "name"    # Ljava/lang/String;

    .line 298
    const-string v0, ".bh"

    invoke-virtual {p4, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 299
    .local v0, "b":I
    const/4 v1, 0x0

    if-gtz v0, :cond_12

    .line 300
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p3, p4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 301
    return v1

    .line 304
    :cond_12
    :try_start_12
    invoke-virtual {p4, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 305
    .local v2, "monotonicTime":J
    new-instance v4, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    iget-object v5, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v2, v3, v6}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;-><init>(Ljava/io/File;JLcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile-IA;)V

    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_25
    .catch Ljava/lang/NumberFormatException; {:try_start_12 .. :try_end_25} :catch_28

    .line 309
    nop

    .line 310
    .end local v2    # "monotonicTime":J
    const/4 v1, 0x1

    return v1

    .line 306
    :catch_28
    move-exception v2

    .line 307
    .local v2, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p3, p4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    return v1
.end method

.method private synthetic blacklist lambda$load$1(Ljava/util/List;)V
    .registers 4
    .param p1, "toRemove"    # Ljava/util/List;

    .line 319
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 321
    :try_start_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 322
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_1d

    .line 323
    nop

    .end local v1    # "file":Ljava/io/File;
    goto :goto_7

    .line 325
    :cond_18
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 326
    nop

    .line 327
    return-void

    .line 325
    :catchall_1d
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 326
    throw v0
.end method


# virtual methods
.method blacklist getFileCount()I
    .registers 2

    .line 448
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 450
    :try_start_3
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_d

    .line 452
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 450
    return v0

    .line 452
    :catchall_d
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 453
    throw v0
.end method

.method blacklist getFileNames()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 332
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 334
    :try_start_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 335
    .local v0, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    .line 336
    .local v2, "historyFile":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    iget-object v3, v2, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v3}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_2e

    .line 337
    nop

    .end local v2    # "historyFile":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    goto :goto_e

    .line 338
    :cond_29
    nop

    .line 340
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 338
    return-object v0

    .line 340
    .end local v0    # "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_2e
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 341
    throw v0
.end method

.method blacklist getFirstFile()Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    .registers 3

    .line 346
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 348
    :try_start_3
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    .line 349
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_1e

    .line 353
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 349
    return-object v0

    .line 351
    :cond_18
    nop

    .line 353
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 351
    const/4 v0, 0x0

    return-object v0

    .line 353
    :catchall_1e
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 354
    throw v0
.end method

.method blacklist getLastFile()Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    .registers 3

    .line 359
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 361
    :try_start_3
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 362
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_25

    .line 366
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 362
    return-object v0

    .line 364
    :cond_1f
    nop

    .line 366
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 364
    const/4 v0, 0x0

    return-object v0

    .line 366
    :catchall_25
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 367
    throw v0
.end method

.method blacklist getNextFile(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;JJ)Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    .registers 15
    .param p1, "current"    # Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    .param p2, "startTimeMs"    # J
    .param p4, "endTimeMs"    # J

    .line 373
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->isHeldByCurrentThread()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 377
    const/4 v0, 0x0

    .line 378
    .local v0, "nextFileIndex":I
    const/4 v1, 0x0

    .line 380
    .local v1, "firstFileIndex":I
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    .line 381
    .local v2, "lastFileIndex":I
    move v3, v2

    .local v3, "i":I
    :goto_13
    if-ltz v3, :cond_3c

    .line 382
    iget-object v4, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    .line 383
    .local v4, "file":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    if-eqz p1, :cond_29

    iget-wide v5, v4, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    iget-wide v7, p1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    cmp-long v5, v5, v7

    if-nez v5, :cond_29

    .line 384
    add-int/lit8 v0, v3, 0x1

    .line 386
    :cond_29
    iget-wide v5, v4, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    cmp-long v5, v5, p4

    if-lez v5, :cond_31

    .line 387
    add-int/lit8 v2, v3, -0x1

    .line 389
    :cond_31
    iget-wide v5, v4, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->monotonicTimeMs:J

    cmp-long v5, v5, p2

    if-gtz v5, :cond_39

    .line 390
    move v1, v3

    .line 391
    goto :goto_3c

    .line 381
    .end local v4    # "file":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    :cond_39
    add-int/lit8 v3, v3, -0x1

    goto :goto_13

    .line 395
    .end local v3    # "i":I
    :cond_3c
    :goto_3c
    if-ge v0, v1, :cond_3f

    .line 396
    move v0, v1

    .line 399
    :cond_3f
    if-gt v0, v2, :cond_4a

    .line 400
    iget-object v3, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    return-object v3

    .line 403
    :cond_4a
    const/4 v3, 0x0

    return-object v3

    .line 374
    .end local v0    # "nextFileIndex":I
    .end local v1    # "firstFileIndex":I
    .end local v2    # "lastFileIndex":I
    :cond_4c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Iterating battery history without a lock"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist getSize()I
    .registers 5

    .line 457
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 459
    const/4 v0, 0x0

    .line 460
    .local v0, "ret":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    :try_start_5
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_26

    .line 461
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    iget-object v2, v2, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v2}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_2b

    long-to-int v2, v2

    add-int/2addr v0, v2

    .line 460
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 463
    .end local v1    # "i":I
    :cond_26
    nop

    .line 465
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 463
    return v0

    .line 465
    .end local v0    # "ret":I
    :catchall_2b
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 466
    throw v0
.end method

.method blacklist isLocked()Z
    .registers 2

    .line 286
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->isLocked()Z

    move-result v0

    return v0
.end method

.method blacklist load()V
    .registers 5

    .line 290
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 291
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HistoryDir does not exist:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BatteryStatsHistory"

    invoke-static {v1, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    :cond_2b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 296
    .local v0, "toRemove":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 297
    .local v1, "dedup":Ljava/util/Set;, "Ljava/util/Set<Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;>;"
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    new-instance v3, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0, v1}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;Ljava/util/List;Ljava/util/Set;)V

    invoke-virtual {v2, v3}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    .line 312
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4f

    .line 313
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 314
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 316
    :cond_4f
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_61

    .line 318
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 329
    :cond_61
    return-void
.end method

.method blacklist lock()V
    .registers 2

    .line 271
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 272
    return-void
.end method

.method blacklist makeBatteryHistoryFile()Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    .registers 6

    .line 407
    new-instance v0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mDirectory:Ljava/io/File;

    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mMonotonicClock:Lcom/android/internal/os/MonotonicClock;

    .line 408
    invoke-virtual {v2}, Lcom/android/internal/os/MonotonicClock;->monotonicTime()J

    move-result-wide v2

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;-><init>(Ljava/io/File;JLcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile-IA;)V

    .line 409
    .local v0, "file":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 411
    :try_start_11
    iget-object v1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_1b

    .line 413
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 414
    nop

    .line 415
    return-object v0

    .line 413
    :catchall_1b
    move-exception v1

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 414
    throw v1
.end method

.method blacklist reset()V
    .registers 4

    .line 470
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 473
    :try_start_3
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    .line 474
    .local v1, "file":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    iget-object v2, v1, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    invoke-virtual {v2}, Landroid/util/AtomicFile;->delete()V

    .line 475
    .end local v1    # "file":Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;
    goto :goto_9

    .line 476
    :cond_1b
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_25

    .line 478
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 479
    nop

    .line 480
    return-void

    .line 478
    :catchall_25
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 479
    throw v0
.end method

.method blacklist setMaxHistoryFiles(I)V
    .registers 2
    .param p1, "maxHistoryFiles"    # I

    .line 266
    iput p1, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mMaxHistoryFiles:I

    .line 267
    invoke-direct {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->cleanup()V

    .line 268
    return-void
.end method

.method blacklist tryLock()Z
    .registers 2

    .line 275
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v0

    return v0
.end method

.method blacklist unlock()V
    .registers 2

    .line 279
    iget-object v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 280
    iget-boolean v0, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mCleanupNeeded:Z

    if-eqz v0, :cond_c

    .line 281
    invoke-direct {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->cleanup()V

    .line 283
    :cond_c
    return-void
.end method

.method blacklist writeToParcel(Landroid/os/Parcel;Z)V
    .registers 12
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "useBlobs"    # Z

    .line 419
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->lock()V

    .line 421
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 422
    .local v0, "start":J
    iget-object v2, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 423
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_13
    iget-object v3, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_5d

    .line 424
    iget-object v3, p0, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->mHistoryFiles:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;

    iget-object v3, v3, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryFile;->atomicFile:Landroid/util/AtomicFile;

    .line 425
    .local v3, "file":Landroid/util/AtomicFile;
    const/4 v4, 0x0

    new-array v4, v4, [B
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_62

    .line 427
    .local v4, "raw":[B
    :try_start_2a
    invoke-virtual {v3}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object v5
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2e} :catch_30
    .catchall {:try_start_2a .. :try_end_2e} :catchall_62

    move-object v4, v5

    .line 430
    goto :goto_51

    .line 428
    :catch_30
    move-exception v5

    .line 429
    .local v5, "e":Ljava/lang/Exception;
    :try_start_31
    const-string v6, "BatteryStatsHistory"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Error reading file "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 431
    .end local v5    # "e":Ljava/lang/Exception;
    :goto_51
    if-eqz p2, :cond_57

    .line 432
    invoke-virtual {p1, v4}, Landroid/os/Parcel;->writeBlob([B)V

    goto :goto_5a

    .line 435
    :cond_57
    invoke-virtual {p1, v4}, Landroid/os/Parcel;->writeByteArray([B)V
    :try_end_5a
    .catchall {:try_start_31 .. :try_end_5a} :catchall_62

    .line 423
    .end local v3    # "file":Landroid/util/AtomicFile;
    .end local v4    # "raw":[B
    :goto_5a
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 443
    .end local v0    # "start":J
    .end local v2    # "i":I
    :cond_5d
    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 444
    nop

    .line 445
    return-void

    .line 443
    :catchall_62
    move-exception v0

    invoke-virtual {p0}, Lcom/android/internal/os/BatteryStatsHistory$BatteryHistoryDirectory;->unlock()V

    .line 444
    throw v0
.end method
