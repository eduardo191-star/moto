.class final Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;
.super Ljava/lang/Object;
.source "SmsRIL.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/SmsRIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "BinderServiceDeathRecipient"
.end annotation


# instance fields
.field private blacklist mBinder:Landroid/os/IBinder;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/SmsRIL;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/SmsRIL;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/SmsRIL;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 225
    iput-object p1, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 5

    .line 243
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$fgetmHandler(Lcom/mediatek/internal/telephony/SmsRIL;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$fgetmHandler(Lcom/mediatek/internal/telephony/SmsRIL;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$fgetmRadioProxyCookie(Lcom/mediatek/internal/telephony/SmsRIL;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    .line 244
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 243
    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 245
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->unlinkToDeath()V

    .line 246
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

    .line 228
    if-eqz p1, :cond_14

    .line 229
    iput-object p1, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    .line 230
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$fgetmRadioProxyCookie(Lcom/mediatek/internal/telephony/SmsRIL;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 232
    :cond_14
    return-void
.end method

.method public declared-synchronized blacklist unlinkToDeath()V
    .registers 3

    monitor-enter p0

    .line 235
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_e

    .line 236
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 237
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;->mBinder:Landroid/os/IBinder;
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 239
    .end local p0    # "this":Lcom/mediatek/internal/telephony/SmsRIL$BinderServiceDeathRecipient;
    :cond_e
    monitor-exit p0

    return-void

    .line 234
    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method
