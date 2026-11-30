.class Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;
.super Landroid/system/composd/ICompilationTaskCallback$Stub;
.source "IsolatedCompilationJobService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/compos/IsolatedCompilationJobService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CompilationJob"
.end annotation


# instance fields
.field private final mCallback:Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;

.field private final mMetrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

.field private final mParams:Landroid/app/job/JobParameters;

.field private volatile mStopRequested:Z

.field private final mTask:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Landroid/system/composd/ICompilationTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;Landroid/app/job/JobParameters;Lcom/android/server/compos/IsolatedCompilationMetrics;)V
    .registers 5
    .param p1, "callback"    # Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;
    .param p2, "params"    # Landroid/app/job/JobParameters;
    .param p3, "metrics"    # Lcom/android/server/compos/IsolatedCompilationMetrics;

    .line 156
    invoke-direct {p0}, Landroid/system/composd/ICompilationTaskCallback$Stub;-><init>()V

    .line 150
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mTask:Ljava/util/concurrent/atomic/AtomicReference;

    .line 153
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mStopRequested:Z

    .line 157
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;

    iput-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mCallback:Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;

    .line 158
    iput-object p2, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mParams:Landroid/app/job/JobParameters;

    .line 159
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/compos/IsolatedCompilationMetrics;

    iput-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mMetrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

    .line 160
    return-void
.end method

.method private cancelTask()V
    .registers 5

    .line 193
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mTask:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/system/composd/ICompilationTask;

    .line 194
    .local v0, "task":Landroid/system/composd/ICompilationTask;
    if-nez v0, :cond_c

    .line 195
    return-void

    .line 198
    :cond_c
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationJobService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Cancelling task"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    :try_start_15
    invoke-interface {v0}, Landroid/system/composd/ICompilationTask;->cancel()V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_18} :catch_19
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_19

    .line 205
    goto :goto_23

    .line 201
    :catch_19
    move-exception v1

    .line 204
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationJobService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Failed to cancel CompilationTask"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 207
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_23
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mMetrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

    iget-object v2, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mParams:Landroid/app/job/JobParameters;

    invoke-virtual {v2}, Landroid/app/job/JobParameters;->getStopReason()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/compos/IsolatedCompilationMetrics;->onCompilationJobCanceled(I)V

    .line 209
    :try_start_2e
    invoke-interface {v0}, Landroid/system/composd/ICompilationTask;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_36
    .catch Ljava/util/NoSuchElementException; {:try_start_2e .. :try_end_36} :catch_37

    .line 212
    goto :goto_38

    .line 210
    :catch_37
    move-exception v1

    .line 213
    :goto_38
    return-void
.end method

.method private onCompletion(ZI)V
    .registers 6
    .param p1, "succeeded"    # Z
    .param p2, "result"    # I

    .line 250
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mTask:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/system/composd/ICompilationTask;

    .line 251
    .local v0, "task":Landroid/system/composd/ICompilationTask;
    if-eqz v0, :cond_21

    .line 252
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mMetrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

    invoke-virtual {v1, p2}, Lcom/android/server/compos/IsolatedCompilationMetrics;->onCompilationEnded(I)V

    .line 253
    iget-object v1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mCallback:Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;

    iget-object v2, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mParams:Landroid/app/job/JobParameters;

    invoke-interface {v1, v2, p1}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;->onCompletion(Landroid/app/job/JobParameters;Z)V

    .line 255
    :try_start_17
    invoke-interface {v0}, Landroid/system/composd/ICompilationTask;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, p0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_1f
    .catch Ljava/util/NoSuchElementException; {:try_start_17 .. :try_end_1f} :catch_20

    .line 258
    goto :goto_21

    .line 256
    :catch_20
    move-exception v1

    .line 260
    :cond_21
    :goto_21
    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 217
    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-direct {p0, v0, v1}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->onCompletion(ZI)V

    .line 218
    return-void
.end method

.method public onFailure(BLjava/lang/String;)V
    .registers 7
    .param p1, "reason"    # B
    .param p2, "message"    # Ljava/lang/String;

    .line 228
    packed-switch p1, :pswitch_data_2c

    .line 242
    const/4 v0, 0x2

    .local v0, "result":I
    goto :goto_c

    .line 238
    .end local v0    # "result":I
    :pswitch_5
    const/16 v0, 0x8

    .line 239
    .restart local v0    # "result":I
    goto :goto_c

    .line 234
    .end local v0    # "result":I
    :pswitch_8
    const/4 v0, 0x6

    .line 235
    .restart local v0    # "result":I
    goto :goto_c

    .line 230
    .end local v0    # "result":I
    :pswitch_a
    const/4 v0, 0x5

    .line 231
    .restart local v0    # "result":I
    nop

    .line 245
    :goto_c
    invoke-static {}, Lcom/android/server/compos/IsolatedCompilationJobService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Compilation failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->onCompletion(ZI)V

    .line 247
    return-void

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_a
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public onSuccess()V
    .registers 2

    .line 222
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->onCompletion(ZI)V

    .line 223
    return-void
.end method

.method start()V
    .registers 6

    .line 163
    const-string v0, "android.system.composd"

    invoke-static {v0}, Landroid/os/ServiceManager;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 164
    .local v0, "binder":Landroid/os/IBinder;
    nop

    .line 165
    invoke-static {v0}, Landroid/system/composd/IIsolatedCompilationService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/composd/IIsolatedCompilationService;

    move-result-object v1

    .line 167
    .local v1, "composd":Landroid/system/composd/IIsolatedCompilationService;
    if-eqz v1, :cond_32

    .line 172
    :try_start_d
    invoke-interface {v1, p0}, Landroid/system/composd/IIsolatedCompilationService;->startStagedApexCompile(Landroid/system/composd/ICompilationTaskCallback;)Landroid/system/composd/ICompilationTask;

    move-result-object v2

    .line 173
    .local v2, "composTask":Landroid/system/composd/ICompilationTask;
    iget-object v3, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mMetrics:Lcom/android/server/compos/IsolatedCompilationMetrics;

    invoke-virtual {v3}, Lcom/android/server/compos/IsolatedCompilationMetrics;->onCompilationStarted()V

    .line 174
    iget-object v3, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mTask:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 175
    invoke-interface {v2}, Landroid/system/composd/ICompilationTask;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v3, p0, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_23} :catch_2c

    .line 178
    .end local v2    # "composTask":Landroid/system/composd/ICompilationTask;
    nop

    .line 180
    iget-boolean v2, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mStopRequested:Z

    if-eqz v2, :cond_2b

    .line 183
    invoke-direct {p0}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->cancelTask()V

    .line 185
    :cond_2b
    return-void

    .line 176
    :catch_2c
    move-exception v2

    .line 177
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 168
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_32
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Unable to find composd service"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method stop()V
    .registers 2

    .line 188
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->mStopRequested:Z

    .line 189
    invoke-direct {p0}, Lcom/android/server/compos/IsolatedCompilationJobService$CompilationJob;->cancelTask()V

    .line 190
    return-void
.end method
