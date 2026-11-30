.class Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;
.super Landroid/content/BroadcastReceiver;
.source "MtkRuimRecords.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 137
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 138
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.RADIO_TECHNOLOGY"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "phone"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_c1

    .line 142
    const/4 v1, -0x1

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 143
    .local v2, "phoneId":I
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[onReceive] ACTION_RADIO_TECHNOLOGY_CHANGED phoneId : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mmtkLogd(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Ljava/lang/String;)V

    .line 144
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;
    invoke-static {v5}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->access$000(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v5

    if-eqz v5, :cond_bf

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;
    invoke-static {v5}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->access$100(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v5

    if-ne v5, v2, :cond_bf

    .line 145
    const-string v5, "phoneName"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 146
    .local v5, "activePhoneName":Ljava/lang/String;
    const-string v6, "subscription"

    invoke-virtual {p2, v6, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 147
    .local v1, "subId":I
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;
    invoke-static {v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->access$200(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;

    move-result-object v6

    check-cast v6, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    .line 148
    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUpbDone()I

    move-result v6

    if-ne v6, v3, :cond_61

    move v6, v3

    goto :goto_62

    :cond_61
    move v6, v4

    .line 149
    .local v6, "isUpbDone":Z
    :goto_62
    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[onReceive] ACTION_RADIO_TECHNOLOGY_CHANGED activePhoneName: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",subId:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",phoneId:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",isUpbDOne:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mmtkLogd(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Ljava/lang/String;)V

    .line 153
    if-nez v6, :cond_bf

    const-string v7, "CDMA"

    invoke-virtual {v7, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_bf

    .line 154
    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v7, v4, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;ZZ)V

    .line 155
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    const/16 v7, 0x1f7

    invoke-virtual {v4, v7}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    const-wide/16 v7, 0x1f4

    invoke-virtual {v3, v4, v7, v8}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 157
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->access$300(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->reset()V

    .line 160
    .end local v1    # "subId":I
    .end local v2    # "phoneId":I
    .end local v5    # "activePhoneName":Ljava/lang/String;
    .end local v6    # "isUpbDone":Z
    :cond_bf
    goto/16 :goto_220

    :cond_c1
    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_108

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 161
    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;
    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->access$400(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v1

    if-eqz v1, :cond_108

    .line 164
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[onReceive] onReceive ACTION_SUBINFO_RECORD_UPDATED mPhbWaitSub: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mmtkLogd(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Ljava/lang/String;)V

    .line 166
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v1

    if-ne v1, v3, :cond_220

    .line 167
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v1, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fputmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Z)V

    .line 168
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v2

    invoke-static {v1, v2, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;ZZ)V

    .line 169
    return-void

    .line 171
    :cond_108
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1dc

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 172
    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;
    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->access$500(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v1

    if-eqz v1, :cond_1dc

    .line 173
    invoke-virtual {p2, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 174
    .local v1, "id":I
    const-string v2, "ss"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 175
    .local v2, "simState":Ljava/lang/String;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhoneId(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)I

    move-result v5

    if-ne v1, v5, :cond_21f

    .line 176
    const/4 v5, 0x0

    .line 177
    .local v5, "strPhbReady":Ljava/lang/String;
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhoneId(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)I

    move-result v6

    const-string v7, "vendor.gsm.sim.ril.phbready"

    const-string v8, "false"

    invoke-static {v6, v7, v8}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 180
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "sim state: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", mPhbReady: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v8}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",strPhbReady: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 181
    const-string v8, "true"

    invoke-virtual {v5, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 180
    invoke-static {v6, v7}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mmtkLogd(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Ljava/lang/String;)V

    .line 182
    const-string v6, "READY"

    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_21f

    .line 183
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v6

    if-nez v6, :cond_199

    invoke-virtual {v5, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_199

    .line 184
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v6, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fputmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Z)V

    .line 185
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v6

    invoke-static {v3, v6, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;ZZ)V

    goto/16 :goto_21f

    .line 186
    :cond_199
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v6

    if-ne v3, v6, :cond_21f

    invoke-virtual {v5, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21f

    .line 187
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mPhbWaitSub is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", broadcast if need"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mmtkLogd(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Ljava/lang/String;)V

    .line 188
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fputmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Z)V

    .line 189
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v6

    invoke-static {v3, v6, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;ZZ)V

    goto :goto_21f

    .line 193
    .end local v1    # "id":I
    .end local v2    # "simState":Ljava/lang/String;
    .end local v5    # "strPhbReady":Ljava/lang/String;
    :cond_1dc
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21f

    .line 194
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[onReceive] ACTION_BOOT_COMPLETED mPendingPhbNotify : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mmtkLogd(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Ljava/lang/String;)V

    .line 196
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fgetmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z

    move-result v1

    if-eqz v1, :cond_220

    .line 197
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->isPhbReady()Z

    move-result v2

    invoke-static {v1, v2, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;ZZ)V

    .line 198
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-static {v1, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->-$$Nest$fputmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Z)V

    goto :goto_220

    .line 193
    :cond_21f
    :goto_21f
    nop

    .line 201
    :cond_220
    :goto_220
    return-void
.end method
