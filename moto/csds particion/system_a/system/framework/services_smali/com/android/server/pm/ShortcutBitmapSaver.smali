.class public Lcom/android/server/pm/ShortcutBitmapSaver;
.super Ljava/lang/Object;
.source "ShortcutBitmapSaver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    }
.end annotation


# static fields
.field private static final ADD_DELAY_BEFORE_SAVE_FOR_TEST:Z = false

.field private static final DEBUG:Z = false

.field private static final SAVE_DELAY_MS_FOR_TEST:J = 0x3e8L

.field private static final TAG:Ljava/lang/String; = "ShortcutService"


# instance fields
.field private final SAVE_WAIT_TIMEOUT_MS:J

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mPendingItems:Ljava/util/Deque;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mPendingItems"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;",
            ">;"
        }
    .end annotation
.end field

.field private final mRunnable:Ljava/lang/Runnable;

.field private final mService:Lcom/android/server/pm/ShortcutService;


# direct methods
.method public static synthetic $r8$lambda$0cDwbUuQexB0Dry-KJy6ApKQ1Ic(Ljava/util/concurrent/CountDownLatch;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/pm/ShortcutBitmapSaver;->lambda$waitForAllSavesLocked$0(Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wKssjE-q5ILUoVR6U1K1OFvMExk(Lcom/android/server/pm/ShortcutBitmapSaver;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/ShortcutBitmapSaver;->lambda$new$1()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/pm/ShortcutService;)V
    .registers 11
    .param p1, "service"    # Lcom/android/server/pm/ShortcutService;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    const-wide/16 v0, 0x1388

    iput-wide v0, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->SAVE_WAIT_TIMEOUT_MS:J

    .line 80
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide/16 v5, 0x3c

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mExecutor:Ljava/util/concurrent/Executor;

    .line 109
    new-instance v0, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    .line 225
    new-instance v0, Lcom/android/server/pm/ShortcutBitmapSaver$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/pm/ShortcutBitmapSaver$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/ShortcutBitmapSaver;)V

    iput-object v0, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mRunnable:Ljava/lang/Runnable;

    .line 113
    iput-object p1, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mService:Lcom/android/server/pm/ShortcutService;

    .line 115
    return-void
.end method

.method private synthetic lambda$new$1()V
    .registers 2

    .line 227
    :goto_0
    invoke-direct {p0}, Lcom/android/server/pm/ShortcutBitmapSaver;->processPendingItems()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_0

    .line 229
    :cond_7
    return-void
.end method

.method private static synthetic lambda$waitForAllSavesLocked$0(Ljava/util/concurrent/CountDownLatch;)V
    .registers 1
    .param p0, "latch"    # Ljava/util/concurrent/CountDownLatch;

    .line 120
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private processPendingItems()Z
    .registers 9

    .line 254
    const/4 v0, 0x0

    .line 258
    .local v0, "shortcut":Landroid/content/pm/ShortcutInfo;
    const/16 v1, 0x800

    :try_start_3
    iget-object v2, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    monitor-enter v2
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_73

    .line 259
    :try_start_6
    iget-object v3, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->size()I

    move-result v3

    if-nez v3, :cond_22

    .line 260
    monitor-exit v2
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_1f

    .line 303
    if-eqz v0, :cond_1d

    .line 304
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getBitmapPath()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1a

    .line 305
    invoke-virtual {p0, v0}, Lcom/android/server/pm/ShortcutBitmapSaver;->removeIcon(Landroid/content/pm/ShortcutInfo;)V

    .line 309
    :cond_1a
    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo;->clearFlags(I)V

    .line 260
    :cond_1d
    const/4 v1, 0x0

    return v1

    .line 263
    :catchall_1f
    move-exception v3

    goto/16 :goto_9f

    .line 262
    :cond_22
    :try_start_22
    iget-object v3, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;

    .line 263
    .local v3, "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    monitor-exit v2
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_1f

    .line 265
    :try_start_2b
    iget-object v2, v3, Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;->shortcut:Landroid/content/pm/ShortcutInfo;

    move-object v0, v2

    .line 268
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->isIconPendingSave()Z

    move-result v2
    :try_end_32
    .catchall {:try_start_2b .. :try_end_32} :catchall_73

    const/4 v4, 0x1

    if-nez v2, :cond_44

    .line 269
    nop

    .line 303
    nop

    .line 304
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getBitmapPath()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_40

    .line 305
    invoke-virtual {p0, v0}, Lcom/android/server/pm/ShortcutBitmapSaver;->removeIcon(Landroid/content/pm/ShortcutInfo;)V

    .line 309
    :cond_40
    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo;->clearFlags(I)V

    .line 269
    return v4

    .line 276
    :cond_44
    const/4 v2, 0x0

    .line 278
    .local v2, "file":Ljava/io/File;
    :try_start_45
    iget-object v5, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mService:Lcom/android/server/pm/ShortcutService;

    .line 279
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getUserId()I

    move-result v6

    .line 278
    invoke-virtual {v5, v6, v0}, Lcom/android/server/pm/ShortcutService;->openIconFileForWrite(ILandroid/content/pm/ShortcutInfo;)Lcom/android/server/pm/ShortcutService$FileOutputStreamWithPath;

    move-result-object v5

    .line 280
    .local v5, "out":Lcom/android/server/pm/ShortcutService$FileOutputStreamWithPath;
    invoke-virtual {v5}, Lcom/android/server/pm/ShortcutService$FileOutputStreamWithPath;->getFile()Ljava/io/File;

    move-result-object v6
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_53} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_53} :catch_75
    .catchall {:try_start_45 .. :try_end_53} :catchall_73

    move-object v2, v6

    .line 283
    :try_start_54
    iget-object v6, v3, Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;->bytes:[B

    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_59
    .catchall {:try_start_54 .. :try_end_59} :catchall_77

    .line 285
    :try_start_59
    invoke-static {v5}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 286
    nop

    .line 288
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 289
    .local v6, "path":Ljava/lang/String;
    invoke-virtual {v0, v6}, Landroid/content/pm/ShortcutInfo;->setBitmapPath(Ljava/lang/String;)V
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_64} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_64} :catch_75
    .catchall {:try_start_59 .. :try_end_64} :catchall_73

    .line 298
    .end local v5    # "out":Lcom/android/server/pm/ShortcutService$FileOutputStreamWithPath;
    .end local v6    # "path":Ljava/lang/String;
    nop

    .line 303
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    nop

    .line 304
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getBitmapPath()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6f

    .line 305
    invoke-virtual {p0, v0}, Lcom/android/server/pm/ShortcutBitmapSaver;->removeIcon(Landroid/content/pm/ShortcutInfo;)V

    .line 309
    :cond_6f
    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo;->clearFlags(I)V

    .line 312
    return v4

    .line 300
    :catchall_73
    move-exception v2

    goto :goto_a1

    .line 291
    .restart local v2    # "file":Ljava/io/File;
    .restart local v3    # "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    :catch_75
    move-exception v5

    goto :goto_7d

    .line 285
    .restart local v5    # "out":Lcom/android/server/pm/ShortcutService$FileOutputStreamWithPath;
    :catchall_77
    move-exception v6

    :try_start_78
    invoke-static {v5}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 286
    nop

    .end local v0    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    .end local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    throw v6
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_7d} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_7d} :catch_75
    .catchall {:try_start_78 .. :try_end_7d} :catchall_73

    .line 291
    .end local v5    # "out":Lcom/android/server/pm/ShortcutService$FileOutputStreamWithPath;
    .restart local v0    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .restart local v2    # "file":Ljava/io/File;
    .restart local v3    # "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    .restart local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    :goto_7d
    nop

    .line 292
    .local v5, "e":Ljava/lang/Exception;
    :try_start_7e
    const-string v6, "ShortcutService"

    const-string v7, "Unable to write bitmap to file"

    invoke-static {v6, v7, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 294
    if-eqz v2, :cond_90

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_90

    .line 295
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_90
    .catchall {:try_start_7e .. :try_end_90} :catchall_73

    .line 297
    :cond_90
    nop

    .line 303
    nop

    .line 304
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getBitmapPath()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_9b

    .line 305
    invoke-virtual {p0, v0}, Lcom/android/server/pm/ShortcutBitmapSaver;->removeIcon(Landroid/content/pm/ShortcutInfo;)V

    .line 309
    :cond_9b
    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo;->clearFlags(I)V

    .line 297
    return v4

    .line 263
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    .end local v5    # "e":Ljava/lang/Exception;
    :goto_9f
    :try_start_9f
    monitor-exit v2
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_1f

    .end local v0    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .end local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    :try_start_a0
    throw v3
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_73

    .line 300
    .restart local v0    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .restart local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    :goto_a1
    nop

    .line 303
    if-eqz v0, :cond_b0

    .line 304
    invoke-virtual {v0}, Landroid/content/pm/ShortcutInfo;->getBitmapPath()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_ad

    .line 305
    invoke-virtual {p0, v0}, Lcom/android/server/pm/ShortcutBitmapSaver;->removeIcon(Landroid/content/pm/ShortcutInfo;)V

    .line 309
    :cond_ad
    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutInfo;->clearFlags(I)V

    .line 311
    :cond_b0
    throw v2
.end method


# virtual methods
.method public dumpLocked(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 8
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "prefix"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 316
    iget-object v0, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    monitor-enter v0

    .line 317
    :try_start_3
    iget-object v1, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    .line 318
    .local v1, "N":I
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 319
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pending saves: Num="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " Executor="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 321
    iget-object v2, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    invoke-interface {v2}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_30
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    nop

    if-eqz v3, :cond_4b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;

    .line 322
    .local v3, "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 323
    const-string v4, "  "

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 324
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 325
    .end local v3    # "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    goto :goto_30

    .line 326
    .end local v1    # "N":I
    :catchall_49
    move-exception v1

    goto :goto_4d

    :cond_4b
    monitor-exit v0

    .line 327
    return-void

    .line 326
    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_3 .. :try_end_4e} :catchall_49

    throw v1
.end method

.method public getBitmapPathMayWaitLocked(Landroid/content/pm/ShortcutInfo;)Ljava/lang/String;
    .registers 5
    .param p1, "shortcut"    # Landroid/content/pm/ShortcutInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 139
    invoke-virtual {p0}, Lcom/android/server/pm/ShortcutBitmapSaver;->waitForAllSavesLocked()Z

    move-result v0

    .line 141
    .local v0, "success":Z
    if-nez v0, :cond_d

    .line 142
    iget-object v1, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mService:Lcom/android/server/pm/ShortcutService;

    const-string v2, "Timed out waiting on saving bitmaps."

    invoke-virtual {v1, v2}, Lcom/android/server/pm/ShortcutService;->wtf(Ljava/lang/String;)V

    .line 144
    :cond_d
    if-eqz v0, :cond_1a

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->hasIconFile()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 145
    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getBitmapPath()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 147
    :cond_1a
    const/4 v1, 0x0

    return-object v1
.end method

.method public removeIcon(Landroid/content/pm/ShortcutInfo;)V
    .registers 3
    .param p1, "shortcut"    # Landroid/content/pm/ShortcutInfo;

    .line 154
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/pm/ShortcutInfo;->setIconResourceId(I)V

    .line 155
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/content/pm/ShortcutInfo;->setIconResName(Ljava/lang/String;)V

    .line 156
    invoke-virtual {p1, v0}, Landroid/content/pm/ShortcutInfo;->setBitmapPath(Ljava/lang/String;)V

    .line 157
    invoke-virtual {p1, v0}, Landroid/content/pm/ShortcutInfo;->setIconUri(Ljava/lang/String;)V

    .line 158
    const v0, 0x8a0c

    invoke-virtual {p1, v0}, Landroid/content/pm/ShortcutInfo;->clearFlags(I)V

    .line 161
    return-void
.end method

.method public saveBitmapLocked(Landroid/content/pm/ShortcutInfo;ILandroid/graphics/Bitmap$CompressFormat;I)V
    .registers 12
    .param p1, "shortcut"    # Landroid/content/pm/ShortcutInfo;
    .param p2, "maxDimension"    # I
    .param p3, "format"    # Landroid/graphics/Bitmap$CompressFormat;
    .param p4, "quality"    # I

    .line 165
    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v0

    .line 166
    .local v0, "icon":Landroid/graphics/drawable/Icon;
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 169
    .local v1, "original":Landroid/graphics/Bitmap;
    if-nez v1, :cond_24

    .line 170
    const-string v2, "ShortcutService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing icon: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    return-void

    .line 176
    :cond_24
    invoke-static {}, Landroid/os/StrictMode;->getThreadPolicy()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v2

    .line 180
    .local v2, "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    :try_start_28
    new-instance v3, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {v3, v2}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 181
    invoke-virtual {v3}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitCustomSlowCalls()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object v3

    .line 182
    invoke-virtual {v3}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v3

    .line 180
    invoke-static {v3}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 183
    invoke-static {v1, p2}, Lcom/android/server/pm/ShortcutService;->shrinkBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_3c} :catch_68
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_3c} :catch_68
    .catch Ljava/lang/OutOfMemoryError; {:try_start_28 .. :try_end_3c} :catch_68
    .catchall {:try_start_28 .. :try_end_3c} :catchall_66

    .line 185
    .local v3, "shrunk":Landroid/graphics/Bitmap;
    :try_start_3c
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    const/high16 v5, 0x10000

    invoke-direct {v4, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_9a

    .line 186
    .local v4, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_43
    invoke-virtual {v3, p3, p4, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v5

    if-nez v5, :cond_53

    .line 187
    const-string v5, "ShortcutService"

    const-string v6, "Unable to compress bitmap"

    invoke-static {v5, v6}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_53

    .line 185
    :catchall_51
    move-exception v5

    goto :goto_9c

    .line 189
    :cond_53
    :goto_53
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 190
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    .line 191
    .local v5, "bytes":[B
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5d
    .catchall {:try_start_43 .. :try_end_5d} :catchall_51

    .line 192
    :try_start_5d
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_9a

    .line 194
    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    if-eq v3, v1, :cond_6a

    .line 195
    :try_start_62
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_65} :catch_68
    .catch Ljava/lang/RuntimeException; {:try_start_62 .. :try_end_65} :catch_68
    .catch Ljava/lang/OutOfMemoryError; {:try_start_62 .. :try_end_65} :catch_68
    .catchall {:try_start_62 .. :try_end_65} :catchall_66

    goto :goto_6a

    .line 202
    .end local v3    # "shrunk":Landroid/graphics/Bitmap;
    .end local v5    # "bytes":[B
    :catchall_66
    move-exception v3

    goto :goto_b8

    .line 198
    :catch_68
    move-exception v3

    goto :goto_ac

    .line 202
    .restart local v5    # "bytes":[B
    :cond_6a
    :goto_6a
    invoke-static {v2}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 203
    nop

    .line 205
    const/16 v3, 0x808

    invoke-virtual {p1, v3}, Landroid/content/pm/ShortcutInfo;->addFlags(I)V

    .line 208
    invoke-virtual {v0}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v3

    const/4 v4, 0x5

    if-ne v3, v4, :cond_7f

    .line 209
    const/16 v3, 0x200

    invoke-virtual {p1, v3}, Landroid/content/pm/ShortcutInfo;->addFlags(I)V

    .line 213
    :cond_7f
    new-instance v3, Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;

    const/4 v4, 0x0

    invoke-direct {v3, p1, v5, v4}, Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;-><init>(Landroid/content/pm/ShortcutInfo;[BLcom/android/server/pm/ShortcutBitmapSaver$PendingItem-IA;)V

    move-object v4, v3

    .line 214
    .local v4, "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    iget-object v6, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    monitor-enter v6

    .line 215
    :try_start_89
    iget-object v3, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mPendingItems:Ljava/util/Deque;

    invoke-interface {v3, v4}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    .line 216
    monitor-exit v6
    :try_end_8f
    .catchall {:try_start_89 .. :try_end_8f} :catchall_97

    .line 222
    iget-object v3, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mExecutor:Ljava/util/concurrent/Executor;

    iget-object v6, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mRunnable:Ljava/lang/Runnable;

    invoke-interface {v3, v6}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 223
    return-void

    .line 216
    :catchall_97
    move-exception v3

    :try_start_98
    monitor-exit v6
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_97

    throw v3

    .line 194
    .end local v4    # "item":Lcom/android/server/pm/ShortcutBitmapSaver$PendingItem;
    .end local v5    # "bytes":[B
    .restart local v3    # "shrunk":Landroid/graphics/Bitmap;
    :catchall_9a
    move-exception v4

    goto :goto_a5

    .line 185
    .local v4, "out":Ljava/io/ByteArrayOutputStream;
    :goto_9c
    :try_start_9c
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9f
    .catchall {:try_start_9c .. :try_end_9f} :catchall_a0

    goto :goto_a4

    :catchall_a0
    move-exception v6

    :try_start_a1
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "icon":Landroid/graphics/drawable/Icon;
    .end local v1    # "original":Landroid/graphics/Bitmap;
    .end local v2    # "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    .end local v3    # "shrunk":Landroid/graphics/Bitmap;
    .end local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    .end local p1    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .end local p2    # "maxDimension":I
    .end local p3    # "format":Landroid/graphics/Bitmap$CompressFormat;
    .end local p4    # "quality":I
    :goto_a4
    throw v5
    :try_end_a5
    .catchall {:try_start_a1 .. :try_end_a5} :catchall_9a

    .line 194
    .end local v4    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v0    # "icon":Landroid/graphics/drawable/Icon;
    .restart local v1    # "original":Landroid/graphics/Bitmap;
    .restart local v2    # "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    .restart local v3    # "shrunk":Landroid/graphics/Bitmap;
    .restart local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    .restart local p1    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .restart local p2    # "maxDimension":I
    .restart local p3    # "format":Landroid/graphics/Bitmap$CompressFormat;
    .restart local p4    # "quality":I
    :goto_a5
    if-eq v3, v1, :cond_aa

    .line 195
    :try_start_a7
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 197
    :cond_aa
    nop

    .end local v0    # "icon":Landroid/graphics/drawable/Icon;
    .end local v1    # "original":Landroid/graphics/Bitmap;
    .end local v2    # "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    .end local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    .end local p1    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .end local p2    # "maxDimension":I
    .end local p3    # "format":Landroid/graphics/Bitmap$CompressFormat;
    .end local p4    # "quality":I
    throw v4
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_a7 .. :try_end_ac} :catch_68
    .catch Ljava/lang/RuntimeException; {:try_start_a7 .. :try_end_ac} :catch_68
    .catch Ljava/lang/OutOfMemoryError; {:try_start_a7 .. :try_end_ac} :catch_68
    .catchall {:try_start_a7 .. :try_end_ac} :catchall_66

    .line 198
    .end local v3    # "shrunk":Landroid/graphics/Bitmap;
    .restart local v0    # "icon":Landroid/graphics/drawable/Icon;
    .restart local v1    # "original":Landroid/graphics/Bitmap;
    .restart local v2    # "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    .restart local p0    # "this":Lcom/android/server/pm/ShortcutBitmapSaver;
    .restart local p1    # "shortcut":Landroid/content/pm/ShortcutInfo;
    .restart local p2    # "maxDimension":I
    .restart local p3    # "format":Landroid/graphics/Bitmap$CompressFormat;
    .restart local p4    # "quality":I
    :goto_ac
    nop

    .line 199
    .local v3, "e":Ljava/lang/Throwable;
    :try_start_ad
    const-string v4, "ShortcutService"

    const-string v5, "Unable to write bitmap to file"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b4
    .catchall {:try_start_ad .. :try_end_b4} :catchall_66

    .line 202
    invoke-static {v2}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 200
    return-void

    .line 202
    .end local v3    # "e":Ljava/lang/Throwable;
    :goto_b8
    invoke-static {v2}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 203
    throw v3
.end method

.method public waitForAllSavesLocked()Z
    .registers 6

    .line 118
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 120
    .local v0, "latch":Ljava/util/concurrent/CountDownLatch;
    iget-object v2, p0, Lcom/android/server/pm/ShortcutBitmapSaver;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/android/server/pm/ShortcutBitmapSaver$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Lcom/android/server/pm/ShortcutBitmapSaver$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 123
    :try_start_10
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1388

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_18} :catch_1c

    if-eqz v2, :cond_1b

    .line 124
    return v1

    .line 130
    :cond_1b
    goto :goto_25

    .line 128
    :catch_1c
    move-exception v1

    .line 129
    .local v1, "e":Ljava/lang/InterruptedException;
    const-string v2, "ShortcutService"

    const-string/jumbo v3, "interrupted"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_25
    const/4 v1, 0x0

    return v1
.end method
