.class public final Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
.super Landroid/net/http/internal/org/chromium/net/UploadDataSink;
.source "CronetUploadDataStream.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$UserCallback;,
        Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private blacklist mByteBuffer:Ljava/nio/ByteBuffer;

.field private blacklist mByteBufferLimit:J

.field private final blacklist mDataProvider:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;

.field private blacklist mDestroyAdapterPostponed:Z

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private blacklist mInWhichUserCallback:I

.field private blacklist mLength:J

.field private final blacklist mLock:Ljava/lang/Object;

.field private blacklist mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

.field private final blacklist mReadCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final blacklist mReadTask:Ljava/lang/Runnable;

.field private blacklist mRemainingLength:J

.field private final blacklist mRequest:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

.field private blacklist mUploadDataStreamAdapter:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmByteBuffer(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)Ljava/nio/ByteBuffer;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDataProvider(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mDataProvider:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmReadCount(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mReadCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUploadDataStreamAdapter(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmInWhichUserCallback(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;I)V
    .registers 2

    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckCallingThread(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->checkCallingThread()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckState(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->checkState(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monError(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;Ljava/lang/Throwable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/UploadDataProvider;Ljava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V
    .registers 5
    .param p1, "dataProvider"    # Landroid/net/http/internal/org/chromium/net/UploadDataProvider;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "request"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    .line 128
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/UploadDataSink;-><init>()V

    .line 54
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mReadCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 57
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$1;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mReadTask:Ljava/lang/Runnable;

    .line 91
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    .line 113
    const/4 v0, 0x3

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    .line 129
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mExecutor:Ljava/util/concurrent/Executor;

    .line 130
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;

    invoke-direct {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/UploadDataProvider;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mDataProvider:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;

    .line 131
    iput-object p3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRequest:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    .line 132
    return-void
.end method

.method private blacklist checkCallingThread()V
    .registers 2

    .line 173
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRequest:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->checkCallingThread()V

    .line 174
    return-void
.end method

.method private blacklist checkState(I)V
    .registers 5
    .param p1, "mode"    # I

    .line 178
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    if-ne v0, p1, :cond_5

    .line 182
    return-void

    .line 179
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", but was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist destroyAdapter()V
    .registers 8

    .line 357
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 358
    :try_start_3
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    if-nez v1, :cond_c

    .line 360
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mDestroyAdapterPostponed:Z

    .line 361
    monitor-exit v0

    return-void

    .line 363
    :cond_c
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_16

    .line 364
    monitor-exit v0

    return-void

    .line 366
    :cond_16
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    move-result-object v1

    iget-wide v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    invoke-interface {v1, v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;->destroy(J)V

    .line 367
    iput-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    .line 368
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    if-eqz v1, :cond_2a

    .line 369
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 371
    :cond_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_36

    .line 372
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$3;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$3;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)V

    const-string v1, "destroyAdapter"

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 385
    return-void

    .line 371
    :catchall_36
    move-exception v1

    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v1
.end method

.method private blacklist destroyAdapterIfPostponed()V
    .registers 4

    .line 392
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 393
    :try_start_3
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    if-eqz v1, :cond_10

    .line 397
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mDestroyAdapterPostponed:Z

    if-eqz v1, :cond_e

    .line 398
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->destroyAdapter()V

    .line 400
    :cond_e
    monitor-exit v0

    .line 401
    return-void

    .line 394
    :cond_10
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Method should not be called when read has not completed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    throw v1

    .line 400
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method static synthetic blacklist lambda$postTaskToExecutor$0(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetUploadDataStream#postTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running callback"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 336
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 340
    .local v0, "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_1d
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_26

    .line 341
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 342
    .end local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_25
    return-void

    .line 335
    .restart local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_26
    move-exception v1

    if-eqz v0, :cond_31

    :try_start_29
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    :goto_31
    throw v1
.end method

.method private blacklist onError(Ljava/lang/Throwable;)V
    .registers 6
    .param p1, "exception"    # Ljava/lang/Throwable;

    .line 201
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 202
    :try_start_3
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2f

    .line 206
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    .line 207
    .local v1, "sendClose":Z
    :goto_10
    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    .line 208
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 209
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->destroyAdapterIfPostponed()V

    .line 210
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_37

    .line 214
    if-eqz v1, :cond_29

    .line 216
    :try_start_1b
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mDataProvider:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;->close()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_20} :catch_21

    .line 219
    goto :goto_29

    .line 217
    :catch_21
    move-exception v0

    .line 218
    .local v0, "e":Ljava/lang/Exception;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->TAG:Ljava/lang/String;

    const-string v3, "Failure closing data provider"

    invoke-static {v2, v3, v0}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 226
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_29
    :goto_29
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRequest:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->onUploadException(Ljava/lang/Throwable;)V

    .line 227
    return-void

    .line 203
    .end local v1    # "sendClose":Z
    :cond_2f
    :try_start_2f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "There is no read or rewind or length check in progress."

    invoke-direct {v1, v2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .end local p1    # "exception":Ljava/lang/Throwable;
    throw v1

    .line 210
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .restart local p1    # "exception":Ljava/lang/Throwable;
    :catchall_37
    move-exception v1

    monitor-exit v0
    :try_end_39
    .catchall {:try_start_2f .. :try_end_39} :catchall_37

    throw v1
.end method


# virtual methods
.method blacklist attachNativeAdapterToRequest(J)V
    .registers 12
    .param p1, "requestAdapter"    # J

    .line 433
    const-string v0, "CronetUploadDataStream#attachNativeAdapterToRequest"

    .line 434
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v1

    .line 435
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_2a

    .line 436
    nop

    .line 437
    :try_start_a
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    move-result-object v3

    iget-wide v7, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_1f

    .line 438
    move-object v4, p0

    move-wide v5, p1

    .end local p1    # "requestAdapter":J
    .local v5, "requestAdapter":J
    :try_start_12
    invoke-interface/range {v3 .. v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;->attachUploadDataToRequest(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;JJ)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    .line 440
    monitor-exit v2
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_27

    .line 441
    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 442
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_1e
    return-void

    .line 440
    .end local v5    # "requestAdapter":J
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p1    # "requestAdapter":J
    :catchall_1f
    move-exception v0

    move-wide v5, p1

    move-object p1, v0

    .end local p1    # "requestAdapter":J
    .restart local v5    # "requestAdapter":J
    :goto_22
    :try_start_22
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_27

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v5    # "requestAdapter":J
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :try_start_23
    throw p1
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_24

    .line 433
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v5    # "requestAdapter":J
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :catchall_24
    move-exception v0

    move-object p1, v0

    goto :goto_2d

    .line 440
    :catchall_27
    move-exception v0

    move-object p1, v0

    goto :goto_22

    .line 433
    .end local v5    # "requestAdapter":J
    .restart local p1    # "requestAdapter":J
    :catchall_2a
    move-exception v0

    move-wide v5, p1

    move-object p1, v0

    .end local p1    # "requestAdapter":J
    .restart local v5    # "requestAdapter":J
    :goto_2d
    if-eqz v1, :cond_38

    :try_start_2f
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_38

    :catchall_33
    move-exception v0

    move-object p2, v0

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_38
    :goto_38
    throw p1
.end method

.method public blacklist createUploadDataStreamForTesting()J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 450
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 451
    nop

    .line 452
    :try_start_4
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    move-result-object v0

    .line 453
    invoke-interface {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;->createAdapterForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)J

    move-result-wide v2

    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    .line 454
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mDataProvider:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;->getLength()J

    move-result-wide v2

    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    .line 455
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRemainingLength:J

    .line 456
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    move-result-object v4

    iget-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    iget-wide v8, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    .line 457
    move-object v5, p0

    invoke-interface/range {v4 .. v9}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;->createUploadDataStreamForTesting(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;JJ)J

    move-result-wide v2

    monitor-exit v1

    .line 456
    return-wide v2

    .line 459
    :catchall_29
    move-exception v0

    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_4 .. :try_end_2b} :catchall_29

    throw v0
.end method

.method blacklist getReadCount()I
    .registers 2

    .line 467
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mReadCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method blacklist initializeWithRequest()V
    .registers 4

    .line 410
    const-string v0, "CronetUploadDataStream#initializeWithRequest"

    .line 411
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 412
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_36

    .line 413
    const/4 v2, 0x2

    :try_start_a
    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    .line 414
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_33

    .line 416
    :try_start_d
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRequest:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->checkCallingThread()V

    .line 417
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mDataProvider:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UploadDataProviderWrapper;->getLength()J

    move-result-wide v1

    iput-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    .line 418
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    iput-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRemainingLength:J
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_1f

    .line 421
    goto :goto_23

    .line 419
    :catchall_1f
    move-exception v1

    .line 420
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_20
    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->onError(Ljava/lang/Throwable;)V

    .line 422
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_23
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_36

    .line 423
    const/4 v2, 0x3

    :try_start_27
    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    .line 424
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_30

    .line 425
    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 426
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_2f
    return-void

    .line 424
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_30
    move-exception v2

    :try_start_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :try_start_32
    throw v2
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_36

    .line 414
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :catchall_33
    move-exception v2

    :try_start_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :try_start_35
    throw v2
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_36

    .line 410
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :catchall_36
    move-exception v1

    if-eqz v0, :cond_41

    :try_start_39
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    :goto_41
    throw v1
.end method

.method public blacklist onReadError(Ljava/lang/Exception;)V
    .registers 5
    .param p1, "exception"    # Ljava/lang/Exception;

    .line 293
    const-string v0, "CronetUploadDataStream#onReadError"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 294
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_1a

    .line 295
    const/4 v2, 0x0

    :try_start_a
    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->checkState(I)V

    .line 296
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->onError(Ljava/lang/Throwable;)V

    .line 297
    monitor-exit v1
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_17

    .line 298
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 299
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_16
    return-void

    .line 297
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_17
    move-exception v2

    :try_start_18
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .end local p1    # "exception":Ljava/lang/Exception;
    :try_start_19
    throw v2
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_1a

    .line 293
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .restart local p1    # "exception":Ljava/lang/Exception;
    :catchall_1a
    move-exception v1

    if-eqz v0, :cond_25

    :try_start_1d
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    goto :goto_25

    :catchall_21
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_25
    :goto_25
    throw v1
.end method

.method public blacklist onReadSucceeded(Z)V
    .registers 12
    .param p1, "lastChunk"    # Z

    .line 232
    const-string v0, "CronetUploadDataStream#onReadSucceeded"

    .line 233
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 234
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_b0

    .line 235
    const/4 v2, 0x0

    :try_start_a
    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->checkState(I)V

    .line 236
    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBufferLimit:J

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_a5

    .line 239
    const-wide/16 v3, 0x0

    if-eqz p1, :cond_2d

    iget-wide v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    cmp-long v5, v5, v3

    if-gez v5, :cond_25

    goto :goto_2d

    .line 240
    :cond_25
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Non-chunked upload can\'t have last chunk"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .end local p1    # "lastChunk":Z
    throw v2

    .line 242
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .restart local p1    # "lastChunk":Z
    :cond_2d
    :goto_2d
    iget-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    .line 243
    .local v5, "bytesRead":I
    if-nez v5, :cond_48

    if-nez p1, :cond_48

    .line 264
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Bytes read can\'t be zero except for last chunk!"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->onError(Ljava/lang/Throwable;)V

    .line 267
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_a .. :try_end_42} :catchall_ad

    .line 288
    if-eqz v0, :cond_47

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 267
    :cond_47
    return-void

    .line 269
    :cond_48
    :try_start_48
    iget-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRemainingLength:J

    int-to-long v8, v5

    sub-long/2addr v6, v8

    iput-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRemainingLength:J

    .line 270
    iget-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRemainingLength:J

    cmp-long v6, v6, v3

    if-gez v6, :cond_7a

    iget-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    cmp-long v6, v6, v3

    if-gez v6, :cond_5b

    goto :goto_7a

    .line 271
    :cond_5b
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Read upload data length %d exceeds expected length %d"

    iget-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    iget-wide v8, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRemainingLength:J

    sub-long/2addr v6, v8

    .line 274
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/Object;

    move-result-object v4

    .line 272
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .end local p1    # "lastChunk":Z
    throw v2

    .line 276
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .restart local p1    # "lastChunk":Z
    :cond_7a
    :goto_7a
    iget-object v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 277
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 278
    const/4 v2, 0x3

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    .line 280
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->destroyAdapterIfPostponed()V

    .line 282
    iget-wide v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    cmp-long v2, v6, v3

    if-nez v2, :cond_95

    .line 283
    monitor-exit v1
    :try_end_8f
    .catchall {:try_start_48 .. :try_end_8f} :catchall_ad

    .line 288
    if-eqz v0, :cond_94

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 283
    :cond_94
    return-void

    .line 285
    :cond_95
    :try_start_95
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    .line 286
    invoke-interface {v2, v3, v4, v5, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;->onReadSucceeded(JIZ)V

    .line 287
    .end local v5    # "bytesRead":I
    monitor-exit v1
    :try_end_9f
    .catchall {:try_start_95 .. :try_end_9f} :catchall_ad

    .line 288
    if-eqz v0, :cond_a4

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 289
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_a4
    return-void

    .line 237
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_a5
    :try_start_a5
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "ByteBuffer limit changed"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .end local p1    # "lastChunk":Z
    throw v2

    .line 287
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .restart local p1    # "lastChunk":Z
    :catchall_ad
    move-exception v2

    monitor-exit v1
    :try_end_af
    .catchall {:try_start_a5 .. :try_end_af} :catchall_ad

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .end local p1    # "lastChunk":Z
    :try_start_af
    throw v2
    :try_end_b0
    .catchall {:try_start_af .. :try_end_b0} :catchall_b0

    .line 232
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .restart local p1    # "lastChunk":Z
    :catchall_b0
    move-exception v1

    if-eqz v0, :cond_bb

    :try_start_b3
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_b6
    .catchall {:try_start_b3 .. :try_end_b6} :catchall_b7

    goto :goto_bb

    :catchall_b7
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_bb
    :goto_bb
    throw v1
.end method

.method public blacklist onRewindError(Ljava/lang/Exception;)V
    .registers 5
    .param p1, "exception"    # Ljava/lang/Exception;

    .line 320
    const-string v0, "CronetUploadDataStream#onRewindError"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 321
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_1a

    .line 322
    const/4 v2, 0x1

    :try_start_a
    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->checkState(I)V

    .line 323
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->onError(Ljava/lang/Throwable;)V

    .line 324
    monitor-exit v1
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_17

    .line 325
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 326
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_16
    return-void

    .line 324
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_17
    move-exception v2

    :try_start_18
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .end local p1    # "exception":Ljava/lang/Exception;
    :try_start_19
    throw v2
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_1a

    .line 320
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .restart local p1    # "exception":Ljava/lang/Exception;
    :catchall_1a
    move-exception v1

    if-eqz v0, :cond_25

    :try_start_1d
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    goto :goto_25

    :catchall_21
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_25
    :goto_25
    throw v1
.end method

.method public blacklist onRewindSucceeded()V
    .registers 7

    .line 303
    const-string v0, "CronetUploadDataStream#onRewindSucceeded"

    .line 304
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 305
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_36

    .line 306
    const/4 v2, 0x1

    :try_start_a
    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->checkState(I)V

    .line 307
    const/4 v2, 0x3

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mInWhichUserCallback:I

    .line 308
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mLength:J

    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRemainingLength:J

    .line 310
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_23

    .line 311
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_33

    .line 315
    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 311
    :cond_22
    return-void

    .line 313
    :cond_23
    :try_start_23
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mUploadDataStreamAdapter:J

    invoke-interface {v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$Natives;->onRewindSucceeded(J)V

    .line 314
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_23 .. :try_end_2d} :catchall_33

    .line 315
    if-eqz v0, :cond_32

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 316
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_32
    return-void

    .line 314
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_33
    move-exception v2

    :try_start_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :try_start_35
    throw v2
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_36

    .line 303
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    :catchall_36
    move-exception v1

    if-eqz v0, :cond_41

    :try_start_39
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    :goto_41
    throw v1
.end method

.method blacklist onUploadDataStreamDestroyed()V
    .registers 1

    .line 192
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->destroyAdapter()V

    .line 193
    return-void
.end method

.method blacklist postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 6
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "name"    # Ljava/lang/String;

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetUploadDataStream#postTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 331
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 333
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_17
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_22

    .line 347
    goto :goto_28

    .line 343
    :catchall_22
    move-exception v1

    .line 346
    .local v1, "e":Ljava/lang/Throwable;
    :try_start_23
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mRequest:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;

    invoke-virtual {v2, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->onUploadException(Ljava/lang/Throwable;)V
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_2e

    .line 348
    .end local v1    # "e":Ljava/lang/Throwable;
    :goto_28
    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 349
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_2d
    return-void

    .line 330
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_2e
    move-exception v1

    if-eqz v0, :cond_39

    :try_start_31
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_39
    :goto_39
    throw v1
.end method

.method blacklist readData(Ljava/nio/ByteBuffer;)V
    .registers 4
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;

    .line 138
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 139
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mByteBufferLimit:J

    .line 140
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mReadTask:Ljava/lang/Runnable;

    const-string v1, "readData"

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 141
    return-void
.end method

.method blacklist rewind()V
    .registers 3

    .line 150
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$2;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream$2;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;)V

    .line 169
    .local v0, "task":Ljava/lang/Runnable;
    const-string v1, "rewind"

    invoke-virtual {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 170
    return-void
.end method

.method blacklist setOnDestroyedCallbackForTesting(Ljava/lang/Runnable;)V
    .registers 2
    .param p1, "onDestroyedCallbackForTesting"    # Ljava/lang/Runnable;

    .line 463
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    .line 464
    return-void
.end method
