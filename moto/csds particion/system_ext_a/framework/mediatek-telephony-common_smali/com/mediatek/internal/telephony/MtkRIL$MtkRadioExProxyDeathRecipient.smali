.class final Lcom/mediatek/internal/telephony/MtkRIL$MtkRadioExProxyDeathRecipient;
.super Ljava/lang/Object;
.source "MtkRIL.java"

# interfaces
.implements Landroid/os/IHwBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkRIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "MtkRadioExProxyDeathRecipient"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkRIL;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 406
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRadioExProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist serviceDied(J)V
    .registers 8
    .param p1, "cookie"    # J

    .line 410
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRadioExProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "IMtkRadioEx serviceDied"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 411
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRadioExProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$1200(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    const/16 v1, 0x3ee

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RIL$RilHandler;->removeMessages(I)V

    .line 412
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRadioExProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkRIL;->access$1400(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRadioExProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 413
    # getter for: Lcom/mediatek/internal/telephony/MtkRIL;->mRilHandler:Lcom/android/internal/telephony/RIL$RilHandler;
    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkRIL;->access$1300(Lcom/mediatek/internal/telephony/MtkRIL;)Lcom/android/internal/telephony/RIL$RilHandler;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRIL$MtkRadioExProxyDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkRIL;->-$$Nest$fgetmMtkServiceCookies(Lcom/mediatek/internal/telephony/MtkRIL;)Landroid/util/SparseArray;

    move-result-object v3

    .line 414
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 413
    invoke-virtual {v2, v1, v3}, Lcom/android/internal/telephony/RIL$RilHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 412
    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/RIL$RilHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 416
    return-void
.end method
