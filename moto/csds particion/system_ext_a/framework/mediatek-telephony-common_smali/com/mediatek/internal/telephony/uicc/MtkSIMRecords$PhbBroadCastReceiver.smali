.class Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MtkSIMRecords.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PhbBroadCastReceiver"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1479
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 15
    .param p1, "content"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1481
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1482
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$fgetmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2f

    .line 1483
    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 1484
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    const-string v3, "SubBroadCastReceiver receive ACTION_SUBINFO_RECORD_UPDATED"

    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mmtkLog(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Ljava/lang/String;)V

    .line 1485
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$fputmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Z)V

    .line 1486
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Z

    move-result v3

    invoke-static {v1, v3, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;ZZ)V

    goto/16 :goto_124

    .line 1487
    :cond_2f
    const-string v1, "android.intent.action.RADIO_TECHNOLOGY"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e0

    .line 1495
    const-string v1, "phone"

    const/4 v4, -0x1

    invoke-virtual {p2, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1496
    .local v1, "phoneid":I
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[ACTION_RADIO_TECHNOLOGY_CHANGED] phoneid : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mmtkLog(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Ljava/lang/String;)V

    .line 1497
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;
    invoke-static {v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->access$300(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v5

    if-eqz v5, :cond_123

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;
    invoke-static {v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->access$400(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v5

    if-ne v5, v1, :cond_123

    .line 1498
    const-string v5, "CDMA"

    .line 1499
    .local v5, "cdmaPhoneName":Ljava/lang/String;
    const/16 v6, 0x1f4

    .line 1500
    .local v6, "delayedTime":I
    const-string v7, "phoneName"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1501
    .local v7, "activePhoneName":Ljava/lang/String;
    const-string v8, "subscription"

    invoke-virtual {p2, v8, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 1502
    .local v4, "subid":I
    iget-object v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;
    invoke-static {v8}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->access$500(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;

    move-result-object v8

    check-cast v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    .line 1503
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUpbDone()I

    move-result v8

    if-ne v8, v3, :cond_8e

    move v8, v3

    goto :goto_8f

    :cond_8e
    move v8, v2

    .line 1504
    .local v8, "isUpbDone":Z
    :goto_8f
    iget-object v9, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[ACTION_RADIO_TECHNOLOGY_CHANGED] activePhoneName : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " | subid : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", isUpbDone: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mmtkLog(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Ljava/lang/String;)V

    .line 1507
    if-nez v8, :cond_123

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_123

    .line 1508
    iget-object v9, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v9, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;ZZ)V

    .line 1509
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    const/16 v9, 0x402

    invoke-virtual {v3, v9}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    int-to-long v9, v6

    invoke-virtual {v2, v3, v9, v10}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1511
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    # getter for: Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;
    invoke-static {v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->access$600(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->reset()V

    goto :goto_123

    .line 1514
    .end local v1    # "phoneid":I
    .end local v4    # "subid":I
    .end local v5    # "cdmaPhoneName":Ljava/lang/String;
    .end local v6    # "delayedTime":I
    .end local v7    # "activePhoneName":Ljava/lang/String;
    .end local v8    # "isUpbDone":Z
    :cond_e0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_123

    .line 1515
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[onReceive] ACTION_BOOT_COMPLETED mPendingPhbNotify : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$fgetmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mmtkLog(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Ljava/lang/String;)V

    .line 1517
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$fgetmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Z

    move-result v1

    if-eqz v1, :cond_124

    .line 1518
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isPhbReady()Z

    move-result v3

    invoke-static {v1, v3, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;ZZ)V

    .line 1519
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;->this$0:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->-$$Nest$fputmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Z)V

    goto :goto_124

    .line 1514
    :cond_123
    :goto_123
    nop

    .line 1522
    :cond_124
    :goto_124
    return-void
.end method
