.class public abstract Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;
.super Ljava/lang/Object;
.source "RealtimeScheduler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;,
        Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$RunnableTask;,
        Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RealtimeScheduler"


# instance fields
.field private final mFdInt:I

.field private final mGuard:Landroid/util/CloseGuard;

.field private final mHandler:Landroid/os/Handler;

.field private final mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

.field private final mQueue:Landroid/os/MessageQueue;

.field private final mTaskQueue:Ljava/util/PriorityQueue;


# direct methods
.method public static synthetic $r8$lambda$MGGn_uzzx_uylMkIoRdzDyl6Teg(ILandroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;)Z
    .registers 2

    .line 249
    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->isMessageTask(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$jzAkNHMq4NOVFBfCytKPIC-pTLc(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;Ljava/io/FileDescriptor;I)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->lambda$registerFdEventListener$2(Ljava/io/FileDescriptor;I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .registers 4

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mGuard:Landroid/util/CloseGuard;

    .line 167
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/TimerFdUtils;->createTimerFileDescriptor()I

    move-result v1

    iput v1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mFdInt:I

    .line 168
    invoke-static {v1}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 169
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mHandler:Landroid/os/Handler;

    .line 170
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mQueue:Landroid/os/MessageQueue;

    .line 171
    new-instance p1, Ljava/util/PriorityQueue;

    invoke-direct {p1}, Ljava/util/PriorityQueue;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    .line 172
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->registerFdEventListener()V

    .line 174
    const-string p0, "close"

    invoke-virtual {v0, p0}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    return-void
.end method

.method private enqueueTask(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;J)Z
    .registers 6

    .line 178
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->ensureRunningOnCorrectThread()V

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x1

    if-gtz v0, :cond_10

    .line 180
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->post(Landroid/os/Handler;)V

    return v1

    .line 183
    :cond_10
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->compareTo(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;)I

    move-result v0

    if-gez v0, :cond_30

    .line 184
    :cond_26
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mFdInt:I

    invoke-static {v0, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/TimerFdUtils;->setExpirationTime(IJ)Z

    move-result p2

    if-nez p2, :cond_30

    const/4 p0, 0x0

    return p0

    .line 188
    :cond_30
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {p0, p1}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    return v1
.end method

.method private ensureRunningOnCorrectThread()V
    .registers 2

    .line 359
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne p0, v0, :cond_d

    return-void

    .line 361
    :cond_d
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Not running on Handler thread: "

    invoke-static {v0, p0}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private handleExpiration()V
    .registers 6

    const/16 v0, 0x8

    .line 315
    new-array v1, v0, [B

    .line 317
    :try_start_4
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v1, v3, v0}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;[BII)I
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_e} :catch_f
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_e} :catch_f

    goto :goto_17

    :catch_f
    move-exception v0

    .line 319
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->TAG:Ljava/lang/String;

    const-string v2, "Read FileDescriptor failed. "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 322
    :goto_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 323
    :goto_1b
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v2}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_45

    .line 324
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;

    .line 325
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 326
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->getRunTimeMs()J

    move-result-wide v3

    cmp-long v3, v1, v3

    if-gez v3, :cond_39

    move-wide v0, v1

    goto :goto_45

    .line 329
    :cond_39
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->post(Landroid/os/Handler;)V

    .line 330
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-wide v0, v1

    goto :goto_1b

    .line 333
    :cond_45
    :goto_45
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {v2}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6e

    .line 336
    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mFdInt:I

    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    .line 337
    invoke-virtual {v3}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;->getRunTimeMs()J

    move-result-wide v3

    sub-long/2addr v3, v0

    .line 336
    invoke-static {v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/TimerFdUtils;->setExpirationTime(IJ)Z

    move-result v0

    if-nez v0, :cond_6e

    .line 339
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Failed to set expiration time"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {p0}, Ljava/util/PriorityQueue;->clear()V

    :cond_6e
    return-void
.end method

.method private static isMessageTask(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;I)Z
    .registers 3

    .line 236
    instance-of v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;

    if-eqz v0, :cond_10

    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;->-$$Nest$fgetmMessage(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;)Landroid/os/Message;

    move-result-object p0

    iget p0, p0, Landroid/os/Message;->what:I

    if-ne p0, p1, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private isRunning()Z
    .registers 1

    .line 298
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->valid()Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$registerFdEventListener$2(Ljava/io/FileDescriptor;I)I
    .registers 4

    .line 283
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->isRunning()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    and-int/lit8 p1, p2, 0x4

    if-eqz p1, :cond_14

    .line 287
    sget-object p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->TAG:Ljava/lang/String;

    const-string p1, "Got EVENT_ERROR from FileDescriptorEventListener."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_14
    and-int/lit8 p1, p2, 0x1

    if-eqz p1, :cond_1b

    .line 291
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->handleExpiration()V

    :cond_1b
    const/4 p0, 0x5

    return p0
.end method

.method private registerFdEventListener()V
    .registers 4

    .line 279
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mQueue:Landroid/os/MessageQueue;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 280
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;)V

    const/4 p0, 0x5

    .line 279
    invoke-virtual {v0, v1, p0, v2}, Landroid/os/MessageQueue;->addOnFileDescriptorEventListener(Ljava/io/FileDescriptor;ILandroid/os/MessageQueue$OnFileDescriptorEventListener;)V

    return-void
.end method

.method private unregisterAndDestroyFd()V
    .registers 3

    .line 346
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_7

    .line 347
    invoke-virtual {v0}, Landroid/util/CloseGuard;->close()V

    .line 350
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mQueue:Landroid/os/MessageQueue;

    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->removeOnFileDescriptorEventListener(Ljava/io/FileDescriptor;)V

    .line 352
    :try_start_12
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mParcelFileDescriptor:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_17} :catch_18

    return-void

    :catch_18
    move-exception p0

    .line 354
    sget-object v0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->TAG:Ljava/lang/String;

    const-string v1, "close ParcelFileDescriptor failed. "

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 274
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->ensureRunningOnCorrectThread()V

    .line 275
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->unregisterAndDestroyFd()V

    return-void
.end method

.method protected finalize()V
    .registers 2

    .line 368
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_7

    .line 369
    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 371
    :cond_7
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public hasDelayedMessage(I)Z
    .registers 3

    .line 259
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->ensureRunningOnCorrectThread()V

    .line 261
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    invoke-virtual {p0}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;

    .line 262
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->isMessageTask(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;I)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method public postDelayed(Ljava/lang/Runnable;J)Z
    .registers 7

    .line 202
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$RunnableTask;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    add-long/2addr v1, p2

    invoke-direct {v0, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$RunnableTask;-><init>(Ljava/lang/Runnable;J)V

    invoke-direct {p0, v0, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->enqueueTask(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;J)Z

    move-result p0

    return p0
.end method

.method public removeDelayedMessage(I)V
    .registers 3

    .line 248
    invoke-direct {p0}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->ensureRunningOnCorrectThread()V

    .line 249
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mTaskQueue:Ljava/util/PriorityQueue;

    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/PriorityQueue;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method public sendDelayedMessage(IIILjava/lang/Object;J)Z
    .registers 8

    .line 231
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 232
    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p3

    add-long/2addr p3, p5

    invoke-direct {p2, p1, p3, p4}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$MessageTask;-><init>(Landroid/os/Message;J)V

    invoke-direct {p0, p2, p5, p6}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;->enqueueTask(Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;J)Z

    move-result p0

    return p0
.end method
