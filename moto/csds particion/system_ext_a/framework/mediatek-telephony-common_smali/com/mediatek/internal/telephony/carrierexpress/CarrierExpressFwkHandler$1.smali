.class Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;
.super Landroid/content/BroadcastReceiver;
.source "CarrierExpressFwkHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 105
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 106
    .local v0, "action":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BroadcastReceiver(), action= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CarrierExpress"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmPhone(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    if-eqz v1, :cond_b1

    .line 109
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmPhone(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    iget-object v3, v3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fputmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;Lcom/mediatek/internal/telephony/MtkRIL;)V

    .line 114
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/mediatek/internal/telephony/MtkRIL;

    move-result-object v1

    if-nez v1, :cond_41

    .line 115
    const-string v1, "MtkRIL is null"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    return-void

    .line 119
    :cond_41
    const-string v1, "com.mediatek.common.carrierexpress.cxp_reset_modem"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 120
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$mstartResetModem(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)V

    goto :goto_b0

    .line 121
    :cond_4f
    const-string v1, "com.mediatek.common.carrierexpress.cxp_set_vendor_prop"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b0

    .line 122
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/mediatek/internal/telephony/MtkRIL;

    move-result-object v1

    .line 123
    const-string v2, "OPTR"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 122
    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 124
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/mediatek/internal/telephony/MtkRIL;

    move-result-object v1

    .line 125
    const-string v2, "SPEC"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 124
    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 126
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/mediatek/internal/telephony/MtkRIL;

    move-result-object v1

    .line 127
    const-string v2, "SEG"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 126
    const/4 v5, 0x2

    invoke-virtual {v1, v5, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 128
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$mneedCxpSetSbp(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Z

    move-result v1

    if-ne v1, v3, :cond_b0

    .line 129
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/mediatek/internal/telephony/MtkRIL;

    move-result-object v1

    .line 130
    const-string v2, "SBP"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 129
    const/4 v3, 0x3

    invoke-virtual {v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 131
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;->this$0:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->-$$Nest$fgetmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/mediatek/internal/telephony/MtkRIL;

    move-result-object v1

    .line 132
    const-string v2, "SUBID"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 131
    const/4 v3, 0x4

    invoke-virtual {v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 135
    :cond_b0
    :goto_b0
    return-void

    .line 111
    :cond_b1
    const-string v1, "phone is null, cannot reset modem"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    return-void
.end method
