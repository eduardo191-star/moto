.class final Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;
.super Ljava/lang/Object;
.source "MtkRIL.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkRIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MtkBinderServiceDeathRecipient"
.end annotation


# instance fields
.field private blacklist mBinder:Landroid/os/IBinder;

.field private final blacklist mService:I

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;I)V
    .registers 3
    .param p2, "service"    # I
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

    .line 423
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 424
    iput p2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mService:I

    .line 425
    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 7

    .line 443
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Service "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mService:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$smmtkServiceToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " has died."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->mtkRiljLogi(Ljava/lang/String;)V

    .line 444
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$1600(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->access$1500(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mService:I

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v3

    iget v4, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mService:I

    .line 445
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 444
    const/16 v4, 0x3ef

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v2, v5, v3}, Lcom/android/internal/telephony/RIL$RilHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RIL$RilHandler;->sendMessage(Landroid/os/Message;)Z

    .line 446
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->unlinkToDeath()V

    .line 447
    return-void
.end method

.method public blacklist linkToDeath(Landroid/os/IBinder;)V
    .registers 5
    .param p1, "service"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 428
    if-eqz p1, :cond_1c

    .line 429
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    .line 430
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mService:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 432
    :cond_1c
    return-void
.end method

.method public declared-synchronized blacklist unlinkToDeath()V
    .registers 3

    monitor-enter p0

    .line 435
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_e

    .line 436
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 437
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 439
    .end local p0    # "this":Lcom/mediatek/internal/telephony/MtkRIL$MtkBinderServiceDeathRecipient;
    :cond_e
    monitor-exit p0

    return-void

    .line 434
    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method
