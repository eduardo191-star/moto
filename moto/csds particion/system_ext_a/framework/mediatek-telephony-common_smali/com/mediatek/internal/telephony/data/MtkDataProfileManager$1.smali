.class Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;
.super Landroid/content/BroadcastReceiver;
.source "MtkDataProfileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 163
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 164
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mIntentReceiverEx onReceive: action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Ljava/lang/String;)V

    .line 165
    const-string v1, "phone"

    const/4 v2, -0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 166
    .local v1, "phoneId":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    # getter for: Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->access$100(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    if-eq v1, v3, :cond_30

    return-void

    .line 167
    :cond_30
    const-string v3, "android.intent.action.RADIO_TECHNOLOGY"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8b

    .line 168
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mmtkGetOperatorNumeric(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Ljava/lang/String;

    move-result-object v2

    .line 169
    .local v2, "operatorNumeric":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACTION_RADIO_TECHNOLOGY_CHANGED: mCurrentOperatorNumeric = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$fgetmCurrentOperatorNumeric(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", curOperatorNumeric = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Ljava/lang/String;)V

    .line 171
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$fgetmCurrentOperatorNumeric(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_89

    .line 172
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_89

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$fgetmCurrentOperatorNumeric(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Ljava/lang/String;

    move-result-object v3

    .line 173
    invoke-static {v3, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_89

    .line 174
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$monSubIdReady(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    .line 176
    .end local v2    # "operatorNumeric":Ljava/lang/String;
    :cond_89
    goto/16 :goto_fd

    :cond_8b
    const-string v3, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    .line 178
    const-string v2, "ss"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 179
    .local v2, "simState":Ljava/lang/String;
    const-string v3, "READY"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b0

    .line 180
    const-string v3, "LOADED"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_aa

    goto :goto_b0

    .line 183
    :cond_aa
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$munregisterForFdnEnableChanged(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    goto :goto_b5

    .line 181
    :cond_b0
    :goto_b0
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mregisterForFdnEnableChanged(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    .line 185
    .end local v2    # "simState":Ljava/lang/String;
    :goto_b5
    goto :goto_fd

    :cond_b6
    const-string v3, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e5

    .line 186
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    # getter for: Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->access$200(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    const-string v4, "android.telephony.extra.SLOT_INDEX"

    invoke-virtual {p2, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-ne v3, v2, :cond_fd

    .line 189
    const-string v2, "android.telephony.extra.REBROADCAST_ON_UNLOCK"

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_da

    .line 193
    return-void

    .line 195
    :cond_da
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mregisterForFdnEnableChanged(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    .line 196
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mregisterFdnContentObserver(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    goto :goto_fd

    .line 200
    :cond_e5
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReceive: Unknown action="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Ljava/lang/String;)V

    .line 202
    :cond_fd
    :goto_fd
    return-void
.end method
