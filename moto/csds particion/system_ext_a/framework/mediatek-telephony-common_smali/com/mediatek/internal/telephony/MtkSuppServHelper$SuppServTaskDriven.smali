.class Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;
.super Landroid/os/Handler;
.source "MtkSuppServHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkSuppServHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SuppServTaskDriven"
.end annotation


# static fields
.field private static final blacklist EVENT_DONE:I = 0x0

.field private static final blacklist EVENT_EXEC_NEXT:I = 0x1

.field private static final blacklist STATE_DOING:I = 0x1

.field private static final blacklist STATE_DONE:I = 0x2

.field private static final blacklist STATE_NO_PENDING:I


# instance fields
.field private blacklist mPendingTask:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mState:I

.field private blacklist mStateLock:Ljava/lang/Object;

.field private blacklist mTaskLock:Ljava/lang/Object;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 263
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 249
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    .line 251
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mTaskLock:Ljava/lang/Object;

    .line 252
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mStateLock:Ljava/lang/Object;

    .line 261
    const/4 p1, 0x0

    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mState:I

    .line 264
    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 266
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    .line 267
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 249
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    .line 251
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mTaskLock:Ljava/lang/Object;

    .line 252
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mStateLock:Ljava/lang/Object;

    .line 261
    const/4 p1, 0x0

    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mState:I

    .line 268
    return-void
.end method

.method private blacklist eventToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "event"    # I

    .line 376
    packed-switch p1, :pswitch_data_c

    .line 382
    const-string v0, "UNKNOWN_EVENT"

    return-object v0

    .line 380
    :pswitch_6
    const-string v0, "EVENT_EXEC_NEXT"

    return-object v0

    .line 378
    :pswitch_9
    const-string v0, "EVENT_DONE"

    return-object v0

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private blacklist getCurrentPendingTask()Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;
    .registers 4

    .line 295
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mTaskLock:Ljava/lang/Object;

    monitor-enter v0

    .line 297
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_e

    .line 298
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 301
    :cond_e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;

    monitor-exit v0

    return-object v1

    .line 302
    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw v1
.end method

.method private blacklist getState()I
    .registers 3

    .line 281
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 283
    :try_start_3
    iget v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mState:I

    monitor-exit v0

    return v1

    .line 284
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private blacklist removePendingTask(I)V
    .registers 6
    .param p1, "index"    # I

    .line 306
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mTaskLock:Ljava/lang/Object;

    monitor-enter v0

    .line 307
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_2e

    .line 308
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 309
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "removePendingTask remain mPendingTask: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mlogd(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Ljava/lang/String;)V

    .line 311
    :cond_2e
    monitor-exit v0

    .line 312
    return-void

    .line 311
    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_30

    throw v1
.end method

.method private blacklist setState(I)V
    .registers 4
    .param p1, "state"    # I

    .line 288
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 290
    :try_start_3
    iput p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mState:I

    .line 291
    monitor-exit v0

    .line 292
    return-void

    .line 291
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private blacklist stateToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "state"    # I

    .line 364
    packed-switch p1, :pswitch_data_10

    .line 372
    const-string v0, "UNKNOWN_STATE"

    return-object v0

    .line 370
    :pswitch_6
    const-string v0, "STATE_DONE"

    return-object v0

    .line 368
    :pswitch_9
    const-string v0, "STATE_DOING"

    return-object v0

    .line 366
    :pswitch_c
    const-string v0, "STATE_NO_PENDING"

    return-object v0

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public blacklist appendTask(Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;)V
    .registers 4
    .param p1, "task"    # Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;

    .line 271
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mTaskLock:Ljava/lang/Object;

    monitor-enter v0

    .line 273
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 274
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_12

    .line 276
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 277
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 278
    return-void

    .line 274
    .end local v0    # "msg":Landroid/os/Message;
    :catchall_12
    move-exception v1

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public blacklist clearPendingTask()V
    .registers 3

    .line 315
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mTaskLock:Ljava/lang/Object;

    monitor-enter v0

    .line 316
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->mPendingTask:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 317
    monitor-exit v0

    .line 318
    return-void

    .line 317
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public blacklist exec()V
    .registers 5

    .line 321
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->getCurrentPendingTask()Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;

    move-result-object v0

    .line 322
    .local v0, "task":Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;
    if-nez v0, :cond_b

    .line 323
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->setState(I)V

    .line 325
    return-void

    .line 328
    :cond_b
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->getState()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_13

    .line 329
    return-void

    .line 332
    :cond_13
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->setState(I)V

    .line 333
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->getTaskId()I

    move-result v1

    .line 334
    .local v1, "taskId":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$Task;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mlogd(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Ljava/lang/String;)V

    .line 336
    packed-switch v1, :pswitch_data_34

    .line 342
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mtaskDone(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V

    goto :goto_32

    .line 338
    :pswitch_2c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mtaskDone(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V

    .line 339
    nop

    .line 346
    :goto_32
    return-void

    nop

    :pswitch_data_34
    .packed-switch 0x5
        :pswitch_2c
    .end packed-switch
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 352
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_12

    goto :goto_11

    .line 354
    :pswitch_6
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->removePendingTask(I)V

    .line 355
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->setState(I)V

    .line 358
    :pswitch_e
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper$SuppServTaskDriven;->exec()V

    .line 361
    :goto_11
    return-void

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_6
        :pswitch_e
    .end packed-switch
.end method
