.class Lcom/mediatek/internal/telephony/MtkProxyController$1;
.super Landroid/os/Handler;
.source "MtkProxyController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkProxyController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkProxyController;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkProxyController;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkProxyController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 141
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkProxyController$1;->this$0:Lcom/mediatek/internal/telephony/MtkProxyController;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 144
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController$1;->this$0:Lcom/mediatek/internal/telephony/MtkProxyController;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mtkHandleMessage msg.what="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkProxyController;->mtkLogd(Ljava/lang/String;)V

    .line 145
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_2c

    goto :goto_2a

    .line 147
    :pswitch_20
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkProxyController$1;->this$0:Lcom/mediatek/internal/telephony/MtkProxyController;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkProxyController$1;->this$0:Lcom/mediatek/internal/telephony/MtkProxyController;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkProxyController;->mCurrRafs:[Landroid/telephony/RadioAccessFamily;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkProxyController;->onSetRadioCapabilityRequest([Landroid/telephony/RadioAccessFamily;)Z

    .line 148
    nop

    .line 153
    :goto_2a
    return-void

    nop

    :pswitch_data_2c
    .packed-switch 0x6
        :pswitch_20
    .end packed-switch
.end method
