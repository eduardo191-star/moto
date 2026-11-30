.class Lcom/mediatek/internal/telephony/SmsRIL$1;
.super Landroid/os/Handler;
.source "SmsRIL.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/SmsRIL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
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

    .line 320
    iput-object p1, p0, Lcom/mediatek/internal/telephony/SmsRIL$1;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 323
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_3c

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unhandled message with number: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SmsRIL"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3b

    .line 325
    :pswitch_20
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/SmsRIL$1;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$fgetmRadioProxyCookie(Lcom/mediatek/internal/telephony/SmsRIL;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_3b

    .line 326
    iget-object v0, p0, Lcom/mediatek/internal/telephony/SmsRIL$1;->this$0:Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/SmsRIL;->-$$Nest$mresetProxyAndRequestList(Lcom/mediatek/internal/telephony/SmsRIL;)V

    .line 334
    :cond_3b
    :goto_3b
    return-void

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_20
    .end packed-switch
.end method
